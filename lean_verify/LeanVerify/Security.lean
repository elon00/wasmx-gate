import LeanVerify.Invariants
namespace LeanVerify
theorem wasmx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wasmx_gateMint st amt val = none := by
  simp [wasmx_gateMint, hLock]

theorem wasmx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wasmx_gateUnitCostWei) : wasmx_gateMint st amt val = none := by
  unfold wasmx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem wasmx_gate_zero_owner_rejected (st : ContractState) :
    wasmx_gateAcceptOwner st 0 = none := by
  simp [wasmx_gateAcceptOwner]
end LeanVerify
