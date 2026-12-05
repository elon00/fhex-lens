import LeanVerify.Transitions
namespace LeanVerify
def fhex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
