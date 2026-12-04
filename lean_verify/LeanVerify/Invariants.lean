import LeanVerify.Transitions
namespace LeanVerify
def sphincsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sphincsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
