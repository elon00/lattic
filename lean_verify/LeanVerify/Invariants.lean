import LeanVerify.Transitions
namespace LeanVerify
def latticSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= latticMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
