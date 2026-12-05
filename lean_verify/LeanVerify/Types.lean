-- Grounded in nodeflow-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodeflow_gateUnitCostWei : Nat := 100000
def nodeflow_gateMaxCap : Nat := 10000
def nodeflow_gateDecimals : Nat := 18
inductive NodeflowGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
