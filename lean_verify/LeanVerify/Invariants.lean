import LeanVerify.Transitions
namespace LeanVerify
def liquidst_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liquidst_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
