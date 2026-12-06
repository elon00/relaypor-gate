import LeanVerify.Invariants
namespace LeanVerify
theorem relaypor_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : relaypor_gateMint st amt val = none := by
  simp [relaypor_gateMint, hLock]

theorem relaypor_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * relaypor_gateUnitCostWei) : relaypor_gateMint st amt val = none := by
  unfold relaypor_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem relaypor_gate_zero_owner_rejected (st : ContractState) :
    relaypor_gateAcceptOwner st 0 = none := by
  simp [relaypor_gateAcceptOwner]
end LeanVerify
