-- Grounded in rebalancr-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancr_runUnitCostWei : Nat := 100000
def rebalancr_runMaxCap : Nat := 10000
def rebalancr_runDecimals : Nat := 18
inductive RebalancrRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
