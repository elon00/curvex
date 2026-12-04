import LeanVerify.Transitions
namespace LeanVerify
def curvexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curvexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
