-- Grounded in m-theory-eleven-dimension (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def m_theory_eleven_dimensionUnitCostWei : Nat := 100000
def m_theory_eleven_dimensionMaxCap : Nat := 10000
def m_theory_eleven_dimensionDecimals : Nat := 18
inductive MTheoryElevenDimensionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
