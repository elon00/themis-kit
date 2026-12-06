import LeanVerify.Transitions
namespace LeanVerify
def themis_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= themis_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
