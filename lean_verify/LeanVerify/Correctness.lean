import LeanVerify.Security
namespace LeanVerify
theorem vaucanson_duck_automaton_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vaucanson_duck_automatonMint st amt val = some st') :
    st'.totalSupply <= vaucanson_duck_automatonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vaucanson_duck_automatonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vaucanson_duck_automaton_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vaucanson_duck_automatonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vaucanson_duck_automatonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
