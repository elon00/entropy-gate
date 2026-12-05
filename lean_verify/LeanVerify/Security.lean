import LeanVerify.Invariants
namespace LeanVerify
theorem entropy_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropy_gateMint st amt val = none := by
  simp [entropy_gateMint, hLock]

theorem entropy_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropy_gateUnitCostWei) : entropy_gateMint st amt val = none := by
  unfold entropy_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem entropy_gate_zero_owner_rejected (st : ContractState) :
    entropy_gateAcceptOwner st 0 = none := by
  simp [entropy_gateAcceptOwner]
end LeanVerify
