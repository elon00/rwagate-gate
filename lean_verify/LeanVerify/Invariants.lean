import LeanVerify.Transitions
namespace LeanVerify
def rwagate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rwagate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
