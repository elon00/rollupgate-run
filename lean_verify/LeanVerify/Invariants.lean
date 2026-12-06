import LeanVerify.Transitions
namespace LeanVerify
def rollupgate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollupgate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
