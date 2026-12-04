import LeanVerify.Transitions
namespace LeanVerify
def peakmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= peakmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
