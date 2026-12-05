import LeanVerify.Invariants
namespace LeanVerify
theorem liquidst_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liquidst_gateMint st amt val = none := by
  simp [liquidst_gateMint, hLock]

theorem liquidst_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liquidst_gateUnitCostWei) : liquidst_gateMint st amt val = none := by
  unfold liquidst_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem liquidst_gate_zero_owner_rejected (st : ContractState) :
    liquidst_gateAcceptOwner st 0 = none := by
  simp [liquidst_gateAcceptOwner]
end LeanVerify
