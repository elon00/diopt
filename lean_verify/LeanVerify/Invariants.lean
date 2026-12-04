import LeanVerify.Transitions
namespace LeanVerify
def dioptSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dioptMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
