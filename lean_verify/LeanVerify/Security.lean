import LeanVerify.Invariants
namespace LeanVerify
theorem colibri_nano_wallet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : colibri_nano_walletMint st amt val = none := by
  simp [colibri_nano_walletMint, hLock]

theorem colibri_nano_wallet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * colibri_nano_walletUnitCostWei) : colibri_nano_walletMint st amt val = none := by
  unfold colibri_nano_walletMint
  simp [Nat.not_le_of_lt hUnder]

theorem colibri_nano_wallet_zero_owner_rejected (st : ContractState) :
    colibri_nano_walletAcceptOwner st 0 = none := by
  simp [colibri_nano_walletAcceptOwner]
end LeanVerify
