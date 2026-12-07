import LeanVerify.Transitions
namespace LeanVerify
def anubis_tomb_sanitizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anubis_tomb_sanitizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
