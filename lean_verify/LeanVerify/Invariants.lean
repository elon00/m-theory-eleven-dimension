import LeanVerify.Transitions
namespace LeanVerify
def m_theory_eleven_dimensionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= m_theory_eleven_dimensionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
