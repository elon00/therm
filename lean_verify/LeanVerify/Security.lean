import LeanVerify.Invariants
namespace LeanVerify
theorem therm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thermMint st amt val = none := by
  simp [thermMint, hLock]

theorem therm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thermUnitCostWei) : thermMint st amt val = none := by
  unfold thermMint
  simp [Nat.not_le_of_lt hUnder]

theorem therm_zero_owner_rejected (st : ContractState) :
    thermAcceptOwner st 0 = none := by
  simp [thermAcceptOwner]
end LeanVerify
