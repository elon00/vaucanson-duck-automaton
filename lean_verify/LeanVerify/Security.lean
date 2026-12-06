import LeanVerify.Invariants
namespace LeanVerify
theorem vaucanson_duck_automaton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vaucanson_duck_automatonMint st amt val = none := by
  simp [vaucanson_duck_automatonMint, hLock]

theorem vaucanson_duck_automaton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vaucanson_duck_automatonUnitCostWei) : vaucanson_duck_automatonMint st amt val = none := by
  unfold vaucanson_duck_automatonMint
  simp [Nat.not_le_of_lt hUnder]

theorem vaucanson_duck_automaton_zero_owner_rejected (st : ContractState) :
    vaucanson_duck_automatonAcceptOwner st 0 = none := by
  simp [vaucanson_duck_automatonAcceptOwner]
end LeanVerify
