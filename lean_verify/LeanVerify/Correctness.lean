import LeanVerify.Security
namespace LeanVerify
theorem therm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : thermMint st amt val = some st') :
    st'.totalSupply <= thermMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold thermMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem therm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : thermMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold thermMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
