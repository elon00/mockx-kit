import LeanVerify.Transitions
namespace LeanVerify
def mockx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mockx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
