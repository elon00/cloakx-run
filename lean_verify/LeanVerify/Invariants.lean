import LeanVerify.Transitions
namespace LeanVerify
def cloakx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cloakx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
