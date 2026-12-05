import LeanVerify.Transitions
namespace LeanVerify
def storxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= storxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
