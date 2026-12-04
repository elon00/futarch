import LeanVerify.Transitions
namespace LeanVerify
def futarchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= futarchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
