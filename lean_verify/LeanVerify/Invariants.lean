import LeanVerify.Transitions
namespace LeanVerify
def thermSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thermMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
