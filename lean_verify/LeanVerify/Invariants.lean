import LeanVerify.Transitions
namespace LeanVerify
def algobharat_rural_credit_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_rural_credit_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
