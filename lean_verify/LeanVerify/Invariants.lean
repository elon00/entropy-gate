import LeanVerify.Transitions
namespace LeanVerify
def entropy_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropy_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
