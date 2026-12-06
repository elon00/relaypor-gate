import LeanVerify.Transitions
namespace LeanVerify
def relaypor_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= relaypor_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
