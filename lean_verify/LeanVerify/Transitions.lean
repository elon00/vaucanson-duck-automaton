import LeanVerify.State
namespace LeanVerify
def vaucanson_duck_automatonMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vaucanson_duck_automatonUnitCostWei then none
  else if st.totalSupply + amount > vaucanson_duck_automatonMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vaucanson_duck_automatonAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
