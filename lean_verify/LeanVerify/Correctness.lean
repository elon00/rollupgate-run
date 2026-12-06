import LeanVerify.Security
namespace LeanVerify
theorem rollupgate_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rollupgate_runMint st amt val = some st') :
    st'.totalSupply <= rollupgate_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rollupgate_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rollupgate_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rollupgate_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rollupgate_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
