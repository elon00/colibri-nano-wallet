import LeanVerify.Security
namespace LeanVerify
theorem colibri_nano_wallet_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : colibri_nano_walletMint st amt val = some st') :
    st'.totalSupply <= colibri_nano_walletMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold colibri_nano_walletMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem colibri_nano_wallet_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : colibri_nano_walletMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold colibri_nano_walletMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
