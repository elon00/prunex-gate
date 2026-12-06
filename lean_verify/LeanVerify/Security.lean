import LeanVerify.Invariants
namespace LeanVerify
theorem prunex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunex_gateMint st amt val = none := by
  simp [prunex_gateMint, hLock]

theorem prunex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunex_gateUnitCostWei) : prunex_gateMint st amt val = none := by
  unfold prunex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunex_gate_zero_owner_rejected (st : ContractState) :
    prunex_gateAcceptOwner st 0 = none := by
  simp [prunex_gateAcceptOwner]
end LeanVerify
