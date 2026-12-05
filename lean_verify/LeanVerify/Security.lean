import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_rural_credit_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_rural_credit_aiMint st amt val = none := by
  simp [algobharat_rural_credit_aiMint, hLock]

theorem algobharat_rural_credit_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_rural_credit_aiUnitCostWei) : algobharat_rural_credit_aiMint st amt val = none := by
  unfold algobharat_rural_credit_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_rural_credit_ai_zero_owner_rejected (st : ContractState) :
    algobharat_rural_credit_aiAcceptOwner st 0 = none := by
  simp [algobharat_rural_credit_aiAcceptOwner]
end LeanVerify
