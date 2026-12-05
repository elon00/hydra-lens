import LeanVerify.Transitions
namespace LeanVerify
def hydra_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydra_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
