import LeanVerify.Invariants
namespace LeanVerify
theorem rwagate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rwagate_gateMint st amt val = none := by
  simp [rwagate_gateMint, hLock]

theorem rwagate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rwagate_gateUnitCostWei) : rwagate_gateMint st amt val = none := by
  unfold rwagate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rwagate_gate_zero_owner_rejected (st : ContractState) :
    rwagate_gateAcceptOwner st 0 = none := by
  simp [rwagate_gateAcceptOwner]
end LeanVerify
