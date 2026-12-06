import LeanVerify.Security
namespace LeanVerify
theorem m_theory_eleven_dimension_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : m_theory_eleven_dimensionMint st amt val = some st') :
    st'.totalSupply <= m_theory_eleven_dimensionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold m_theory_eleven_dimensionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem m_theory_eleven_dimension_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : m_theory_eleven_dimensionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold m_theory_eleven_dimensionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
