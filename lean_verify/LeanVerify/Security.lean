import LeanVerify.Invariants
namespace LeanVerify
theorem rollupgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollupgate_runMint st amt val = none := by
  simp [rollupgate_runMint, hLock]

theorem rollupgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollupgate_runUnitCostWei) : rollupgate_runMint st amt val = none := by
  unfold rollupgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollupgate_run_zero_owner_rejected (st : ContractState) :
    rollupgate_runAcceptOwner st 0 = none := by
  simp [rollupgate_runAcceptOwner]
end LeanVerify
