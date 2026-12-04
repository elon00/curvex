import LeanVerify.Invariants
namespace LeanVerify
theorem curvex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curvexMint st amt val = none := by
  simp [curvexMint, hLock]

theorem curvex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curvexUnitCostWei) : curvexMint st amt val = none := by
  unfold curvexMint
  simp [Nat.not_le_of_lt hUnder]

theorem curvex_zero_owner_rejected (st : ContractState) :
    curvexAcceptOwner st 0 = none := by
  simp [curvexAcceptOwner]
end LeanVerify
