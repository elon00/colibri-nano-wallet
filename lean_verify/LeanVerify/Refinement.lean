import LeanVerify.Correctness
namespace LeanVerify
def colibri_nano_walletInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (colibri_nano_walletMint colibri_nano_walletInit 2 (2 * colibri_nano_walletUnitCostWei)).isSome = true := by decide
example : colibri_nano_walletMint { colibri_nano_walletInit with locked := 2 } 1 colibri_nano_walletUnitCostWei = none := by decide
example : colibri_nano_walletAcceptOwner colibri_nano_walletInit 0 = none := by decide
end LeanVerify
