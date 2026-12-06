import LeanVerify.Correctness
namespace LeanVerify
def rebalancr_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancr_runMint rebalancr_runInit 2 (2 * rebalancr_runUnitCostWei)).isSome = true := by decide
example : rebalancr_runMint { rebalancr_runInit with locked := 2 } 1 rebalancr_runUnitCostWei = none := by decide
example : rebalancr_runAcceptOwner rebalancr_runInit 0 = none := by decide
end LeanVerify
