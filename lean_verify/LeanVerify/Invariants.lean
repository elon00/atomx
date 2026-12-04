import LeanVerify.Transitions
namespace LeanVerify
def atomxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= atomxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
