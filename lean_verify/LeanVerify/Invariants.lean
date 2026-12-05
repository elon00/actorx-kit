import LeanVerify.Transitions
namespace LeanVerify
def actorx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actorx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
