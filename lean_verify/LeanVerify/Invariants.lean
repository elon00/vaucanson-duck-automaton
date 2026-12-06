import LeanVerify.Transitions
namespace LeanVerify
def vaucanson_duck_automatonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vaucanson_duck_automatonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
