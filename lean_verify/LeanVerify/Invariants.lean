import LeanVerify.Transitions
namespace LeanVerify
def surgexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= surgexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
