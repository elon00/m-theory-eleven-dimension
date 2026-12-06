import LeanVerify.Correctness
namespace LeanVerify
def m_theory_eleven_dimensionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (m_theory_eleven_dimensionMint m_theory_eleven_dimensionInit 2 (2 * m_theory_eleven_dimensionUnitCostWei)).isSome = true := by decide
example : m_theory_eleven_dimensionMint { m_theory_eleven_dimensionInit with locked := 2 } 1 m_theory_eleven_dimensionUnitCostWei = none := by decide
example : m_theory_eleven_dimensionAcceptOwner m_theory_eleven_dimensionInit 0 = none := by decide
end LeanVerify
