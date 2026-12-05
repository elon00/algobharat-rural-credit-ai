import LeanVerify.Correctness
namespace LeanVerify
def algobharat_rural_credit_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_rural_credit_aiMint algobharat_rural_credit_aiInit 2 (2 * algobharat_rural_credit_aiUnitCostWei)).isSome = true := by decide
example : algobharat_rural_credit_aiMint { algobharat_rural_credit_aiInit with locked := 2 } 1 algobharat_rural_credit_aiUnitCostWei = none := by decide
example : algobharat_rural_credit_aiAcceptOwner algobharat_rural_credit_aiInit 0 = none := by decide
end LeanVerify
