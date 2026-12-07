import LeanVerify.State
namespace LeanVerify
def m_theory_eleven_dimensionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * m_theory_eleven_dimensionUnitCostWei then none
  else if st.totalSupply + amount > m_theory_eleven_dimensionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def m_theory_eleven_dimensionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
