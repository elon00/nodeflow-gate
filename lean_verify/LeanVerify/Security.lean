import LeanVerify.Invariants
namespace LeanVerify
theorem nodeflow_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodeflow_gateMint st amt val = none := by
  simp [nodeflow_gateMint, hLock]

theorem nodeflow_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodeflow_gateUnitCostWei) : nodeflow_gateMint st amt val = none := by
  unfold nodeflow_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodeflow_gate_zero_owner_rejected (st : ContractState) :
    nodeflow_gateAcceptOwner st 0 = none := by
  simp [nodeflow_gateAcceptOwner]
end LeanVerify
