import LeanVerify.Transitions
namespace LeanVerify
def calmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= calmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
