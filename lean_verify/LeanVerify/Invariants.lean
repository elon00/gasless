import LeanVerify.Transitions
namespace LeanVerify
def gaslessSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gaslessMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
