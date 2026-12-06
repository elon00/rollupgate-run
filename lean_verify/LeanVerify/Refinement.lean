import LeanVerify.Correctness
namespace LeanVerify
def rollupgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollupgate_runMint rollupgate_runInit 2 (2 * rollupgate_runUnitCostWei)).isSome = true := by decide
example : rollupgate_runMint { rollupgate_runInit with locked := 2 } 1 rollupgate_runUnitCostWei = none := by decide
example : rollupgate_runAcceptOwner rollupgate_runInit 0 = none := by decide
end LeanVerify
