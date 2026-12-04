import LeanVerify.Transitions
namespace LeanVerify
def siftSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= siftMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
