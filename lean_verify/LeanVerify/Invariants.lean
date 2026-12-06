import LeanVerify.Transitions
namespace LeanVerify
def colibri_nano_walletSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= colibri_nano_walletMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
