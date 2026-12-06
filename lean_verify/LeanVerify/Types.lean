-- Grounded in colibri-nano-wallet (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def colibri_nano_walletUnitCostWei : Nat := 100000
def colibri_nano_walletMaxCap : Nat := 10000
def colibri_nano_walletDecimals : Nat := 18
inductive ColibriNanoWalletErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
