import LeanVerify.Transitions
namespace LeanVerify
def prunex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
