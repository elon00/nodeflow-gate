import LeanVerify.Correctness
namespace LeanVerify
def nodeflow_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodeflow_gateMint nodeflow_gateInit 2 (2 * nodeflow_gateUnitCostWei)).isSome = true := by decide
example : nodeflow_gateMint { nodeflow_gateInit with locked := 2 } 1 nodeflow_gateUnitCostWei = none := by decide
example : nodeflow_gateAcceptOwner nodeflow_gateInit 0 = none := by decide
end LeanVerify
