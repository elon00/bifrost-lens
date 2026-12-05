import LeanVerify.Transitions
namespace LeanVerify
def bifrost_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bifrost_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
