-- Grounded in rollupgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollupgate_runUnitCostWei : Nat := 100000
def rollupgate_runMaxCap : Nat := 10000
def rollupgate_runDecimals : Nat := 18
inductive RollupgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
