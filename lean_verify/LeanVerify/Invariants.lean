import LeanVerify.Transitions
namespace LeanVerify
def composSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= composMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
