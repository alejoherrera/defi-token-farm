# 🌾 DeFi Token Farm - Proyecto de Yield Farming

Una plataforma completa de **Yield Farming DeFi** construida con Scaffold-ETH 2 que permite a los usuarios hacer staking de tokens LP y ganar recompensas en tokens DAPP a través de un sistema de distribución proporcional.

## 🎯 **Descripción del Proyecto**

Este proyecto implementa un protocolo de yield farming descentralizado donde los usuarios pueden:
- **Hacer staking de tokens LP** para ganar recompensas
- **Reclamar recompensas en tokens DAPP** basadas en staking proporcional
- **Retirar tokens en staking** en cualquier momento
- **Participar en un sistema justo** de distribución de recompensas

## 📋 **Requisitos Completados**

### ✅ **Requisitos Básicos**
1. **Proyecto Hardhat** - ✅ Usando Scaffold-ETH 2
2. **Implementación de Contratos** - ✅ Los 3 contratos deployados y funcionales
3. **Deploy en Entorno Local** - ✅ Probado y funcionando
4. **Deploy en Testnet Sepolia** - ✅ Deploy en testnet pública

### ✅ **Funcionalidades Principales**
- **`deposit()`** - Depositar tokens LP para staking
- **`withdraw()`** - Retirar todos los tokens LP en staking
- **`claimRewards()`** - Reclamar recompensas DAPP acumuladas
- **`distributeRewardsAll()`** - Función del owner para distribuir recompensas
- **Sistema de Recompensas Proporcional** - Distribución justa basada en participación

## 🏗️ **Arquitectura de Contratos**

### **LPToken.sol**
- Token ERC20 para staking
- Símbolo: **LPT**
- Funcionalidad de mint para el owner
- Implementa funciones estándar de ERC20

### **DappToken.sol**
- Token ERC20 de recompensas
- Símbolo: **DAPP**
- Funcionalidad de mint para distribución de recompensas
- Ownership transferible

### **TokenFarm.sol**
- Contrato principal del farm
- Sistema de recompensas por bloque (1 DAPP por bloque)
- Distribución proporcional basada en total staked
- Gestión de stakers y checkpoints

## 🌐 **Deployments**

### **🏠 Localhost (Hardhat)**
- **DAPP Token**: `0x610178dA211FEF7D417bC0e6FeD39F05609AD788`
- **LP Token**: `0xB7f8BC63BbcaD18155201308C8f3540b07f84F5e`
- **Token Farm**: `0xA51c1fc2f0D1a1b8494Ed1FE312d7C3a78Ed91C0`

### **🔗 Sepolia Testnet**
- **DAPP Token**: `0x91c57fcE1c5F5EE598a68dc78312DDcf66381186`
- **LP Token**: `0x3AfbD9D26B236BEe6E25F2622efeE7b9A99CeE81`
- **Token Farm**: `0xA5922cAb31F878A5b9C699fC33813d6407D9248b`

### **🔍 Verificación en Etherscan**
- [DAPP Token en Sepolia](https://sepolia.etherscan.io/address/0x91c57fcE1c5F5EE598a68dc78312DDcf66381186)
- [LP Token en Sepolia](https://sepolia.etherscan.io/address/0x3AfbD9D26B236BEe6E25F2622efeE7b9A99CeE81)
- [Token Farm en Sepolia](https://sepolia.etherscan.io/address/0xA5922cAb31F878A5b9C699fC33813d6407D9248b)

## 🚀 **Instalación y Uso**

### **Prerrequisitos**
- Node.js >= 16.0.0
- Yarn o NPM
- MetaMask wallet
- Git

### **1. Clonar el Repositorio**
```bash
git clone https://github.com/alejoherrera/defi-token-farm.git
cd defi-token-farm
```

### **2. Instalar Dependencias**
```bash
yarn install
```

### **3. Ejecutar Localmente**
```bash
# Terminal 1: Blockchain local
yarn chain

# Terminal 2: Frontend
yarn start
```

### **4. Usar la Aplicación**
1. Abrir http://localhost:3000
2. Conectar MetaMask con red Hardhat
3. Ir a "Debug Contracts"
4. Interactuar con los contratos

## 🧪 **Testing Completado**

### **Flujo de Testing Exitoso:**
1. ✅ **Mint LP Tokens** - 10,000 tokens minteados
2. ✅ **Approve Tokens** - Aprobación para TokenFarm
3. ✅ **Deposit Staking** - 1000 LP tokens en staking
4. ✅ **Generación de Recompensas** - Sistema proporcional funcionando
5. ✅ **Claim Rewards** - Recompensas DAPP reclamadas exitosamente
6. ✅ **Withdraw** - Retiro de tokens LP funcional

### **Métricas de Prueba:**
- **Gas Usado (Claim)**: ~31,137 gas
- **Recompensas Generadas**: 2 DAPP tokens
- **Tiempo de Generación**: ~16 bloques
- **Transacciones Exitosas**: 5/5

## 📊 **Características Técnicas**

### **Sistema de Recompensas**
- **Recompensa por Bloque**: 1 DAPP token
- **Distribución**: Proporcional al staking total
- **Cálculo**: `userRewards = (REWARD_PER_BLOCK * blocksPassed * userStaking) / totalStaking`

### **Eventos Implementados**
```solidity
event Deposit(address indexed user, uint256 amount);
event Withdraw(address indexed user, uint256 amount);
event RewardsClaimed(address indexed user, uint256 amount);
event RewardsDistributed();
```

### **Funciones de Vista**
- `getStakersCount()` - Número total de stakers
- `getUserInfo()` - Información completa del usuario
- Mappings públicos para consulta directa

## 🔐 **Seguridad**

### **Medidas Implementadas**
- ✅ **Ownable Pattern** - Control de acceso para funciones críticas
- ✅ **Input Validation** - Validación de parámetros de entrada
- ✅ **State Management** - Gestión correcta de estados de staking
- ✅ **Event Logging** - Registro completo de transacciones

## 🛠️ **Tecnologías Utilizadas**

- **Solidity ^0.8.17** - Smart contracts
- **Scaffold-ETH 2** - Framework de desarrollo
- **Hardhat** - Entorno de desarrollo y testing
- **OpenZeppelin** - Librerías de contratos seguros
- **React + TypeScript** - Frontend
- **MetaMask** - Integración de wallet

## 📖 **Documentación Adicional**

### **Inspiración**
Basado en el modelo de farms de PancakeSwap: [How to Use Farms](https://docs.pancakeswap.finance/earn/yield-farming/how-to-use-farms)

### **Referencias Técnicas**
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [Hardhat Documentation](https://hardhat.org/docs)
- [Scaffold-ETH 2 Docs](https://docs.scaffoldeth.io/)

## 👨‍💻 **Desarrollador**

**Alejandro Herrera**
- GitHub: [@alejoherrera](https://github.com/alejoherrera)
- LinkedIn: [Alejandro Herrera](https://linkedin.com/in/alejoherrera)

## 📄 **Licencia**

Este proyecto está licenciado bajo la Licencia MIT.

---

**⭐ Si este proyecto te resultó útil, considera darle una estrella en GitHub!**
