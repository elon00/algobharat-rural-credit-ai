-- Grounded in algobharat-rural-credit-ai (contracts/ABRURALProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_rural_credit_aiUnitCostWei : Nat := 100000
def algobharat_rural_credit_aiMaxCap : Nat := 10000
def algobharat_rural_credit_aiDecimals : Nat := 9
inductive AlgobharatRuralCreditAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
