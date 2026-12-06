import LeanVerify.Transitions
namespace LeanVerify
def rebalancr_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancr_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
