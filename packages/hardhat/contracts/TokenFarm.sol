// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "./DappToken.sol";
import "./LPToken.sol";

/**
 * @title Proportional Token Farm
 * @notice Una granja de staking donde las recompensas se distribuyen proporcionalmente al total stakeado.
 */
contract TokenFarm {
    //
    // Variables de estado
    //
    string public name = "Proportional Token Farm";
    address public owner;
    DappToken public dappToken;
    LPToken public lpToken;

    uint256 public constant REWARD_PER_BLOCK = 1e18; // Recompensa por bloque (total para todos los usuarios)
    uint256 public totalStakingBalance; // Total de tokens en staking

    address[] public stakers;
    mapping(address => uint256) public stakingBalance;
    mapping(address => uint256) public checkpoints;
    mapping(address => uint256) public pendingRewards;
    mapping(address => bool) public hasStaked;
    mapping(address => bool) public isStaking;

    // Eventos
    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    event RewardsClaimed(address indexed user, uint256 amount);
    event RewardsDistributed();

    // Constructor
    constructor(DappToken _dappToken, LPToken _lpToken) {
        dappToken = _dappToken;
        lpToken = _lpToken;
        owner = msg.sender;
    }

    // Modifier para verificar que sea el owner
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    /**
     * @notice Deposita tokens LP para staking.
     * @param _amount Cantidad de tokens LP a depositar.
     */
    function deposit(uint256 _amount) external {
        // Verificar que _amount sea mayor a 0
        require(_amount > 0, "Amount must be greater than 0");

        // Transferir tokens LP del usuario a este contrato
        lpToken.transferFrom(msg.sender, address(this), _amount);

        // Si el usuario nunca ha hecho staking antes
        if (!hasStaked[msg.sender]) {
            stakers.push(msg.sender);
            hasStaked[msg.sender] = true;
            checkpoints[msg.sender] = block.number;
        } else {
            // Distribuir recompensas antes de actualizar el balance
            distributeRewards(msg.sender);
        }

        // Actualizar balances
        stakingBalance[msg.sender] += _amount;
        totalStakingBalance += _amount;
        isStaking[msg.sender] = true;

        // Emitir evento
        emit Deposit(msg.sender, _amount);
    }

    /**
     * @notice Retira todos los tokens LP en staking.
     */
    function withdraw() external {
        // Verificar que el usuario está haciendo staking
        require(isStaking[msg.sender], "User is not staking");

        // Obtener el balance de staking del usuario
        uint256 balance = stakingBalance[msg.sender];
        require(balance > 0, "Staking balance is 0");

        // Distribuir recompensas antes de retirar
        distributeRewards(msg.sender);

        // Actualizar balances
        stakingBalance[msg.sender] = 0;
        totalStakingBalance -= balance;
        isStaking[msg.sender] = false;

        // Transferir tokens LP de vuelta al usuario
        lpToken.transfer(msg.sender, balance);

        // Emitir evento
        emit Withdraw(msg.sender, balance);
    }

    /**
     * @notice Reclama recompensas pendientes.
     */
    function claimRewards() external {
        // Distribuir recompensas actuales
        distributeRewards(msg.sender);

        // Obtener recompensas pendientes
        uint256 pendingAmount = pendingRewards[msg.sender];
        require(pendingAmount > 0, "No rewards to claim");

        // Resetear recompensas pendientes
        pendingRewards[msg.sender] = 0;

        // Mint y transferir recompensas
        dappToken.mint(msg.sender, pendingAmount);

        // Emitir evento
        emit RewardsClaimed(msg.sender, pendingAmount);
    }

    /**
     * @notice Distribuye recompensas a todos los usuarios en staking.
     */
    function distributeRewardsAll() external onlyOwner {
        // Iterar sobre todos los stakers
        for (uint256 i = 0; i < stakers.length; i++) {
            address staker = stakers[i];
            if (isStaking[staker]) {
                distributeRewards(staker);
            }
        }

        // Emitir evento
        emit RewardsDistributed();
    }

    /**
     * @notice Calcula y distribuye las recompensas proporcionalmente al staking total.
     */
    function distributeRewards(address beneficiary) private {
        // Obtener último checkpoint
        uint256 lastCheckpoint = checkpoints[beneficiary];

        // Verificar condiciones
        if (block.number <= lastCheckpoint || totalStakingBalance == 0) {
            return;
        }

        // Calcular bloques transcurridos
        uint256 blocksPassed = block.number - lastCheckpoint;

        // Calcular proporción del usuario
        uint256 userStaking = stakingBalance[beneficiary];
        if (userStaking == 0) {
            checkpoints[beneficiary] = block.number;
            return;
        }

        // Calcular recompensas proporcionales
        uint256 userRewards = (REWARD_PER_BLOCK * blocksPassed * userStaking) / totalStakingBalance;

        // Actualizar recompensas pendientes
        pendingRewards[beneficiary] += userRewards;

        // Actualizar checkpoint
        checkpoints[beneficiary] = block.number;
    }

    // Funciones de vista
    function getStakersCount() external view returns (uint256) {
        return stakers.length;
    }

    function getUserInfo(address user) external view returns (
        uint256 _stakingBalance,
        uint256 _pendingRewards,
        uint256 _checkpoint,
        bool _hasStaked,
        bool _isStaking
    ) {
        return (
            stakingBalance[user],
            pendingRewards[user],
            checkpoints[user],
            hasStaked[user],
            isStaking[user]
        );
    }
}