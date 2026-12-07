import LeanVerify.Invariants
namespace LeanVerify
theorem m_theory_eleven_dimension_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : m_theory_eleven_dimensionMint st amt val = none := by
  simp [m_theory_eleven_dimensionMint, hLock]

theorem m_theory_eleven_dimension_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * m_theory_eleven_dimensionUnitCostWei) : m_theory_eleven_dimensionMint st amt val = none := by
  unfold m_theory_eleven_dimensionMint
  simp [Nat.not_le_of_lt hUnder]

theorem m_theory_eleven_dimension_zero_owner_rejected (st : ContractState) :
    m_theory_eleven_dimensionAcceptOwner st 0 = none := by
  simp [m_theory_eleven_dimensionAcceptOwner]
end LeanVerify
