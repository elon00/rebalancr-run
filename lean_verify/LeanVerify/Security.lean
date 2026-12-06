import LeanVerify.Invariants
namespace LeanVerify
theorem rebalancr_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancr_runMint st amt val = none := by
  simp [rebalancr_runMint, hLock]

theorem rebalancr_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancr_runUnitCostWei) : rebalancr_runMint st amt val = none := by
  unfold rebalancr_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalancr_run_zero_owner_rejected (st : ContractState) :
    rebalancr_runAcceptOwner st 0 = none := by
  simp [rebalancr_runAcceptOwner]
end LeanVerify
