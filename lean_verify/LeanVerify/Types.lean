-- Grounded in vaucanson-duck-automaton (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vaucanson_duck_automatonUnitCostWei : Nat := 100000
def vaucanson_duck_automatonMaxCap : Nat := 10000
def vaucanson_duck_automatonDecimals : Nat := 18
inductive VaucansonDuckAutomatonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
