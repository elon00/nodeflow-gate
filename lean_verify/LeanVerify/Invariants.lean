import LeanVerify.Transitions
namespace LeanVerify
def nodeflow_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodeflow_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
