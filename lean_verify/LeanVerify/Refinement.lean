import LeanVerify.Correctness
namespace LeanVerify
def vaucanson_duck_automatonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vaucanson_duck_automatonMint vaucanson_duck_automatonInit 2 (2 * vaucanson_duck_automatonUnitCostWei)).isSome = true := by decide
example : vaucanson_duck_automatonMint { vaucanson_duck_automatonInit with locked := 2 } 1 vaucanson_duck_automatonUnitCostWei = none := by decide
example : vaucanson_duck_automatonAcceptOwner vaucanson_duck_automatonInit 0 = none := by decide
end LeanVerify
