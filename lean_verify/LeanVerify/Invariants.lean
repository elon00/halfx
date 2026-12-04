import LeanVerify.Transitions
namespace LeanVerify
def halfxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= halfxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
