import LeanVerify.Correctness
namespace LeanVerify
def wasmx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wasmx_gateMint wasmx_gateInit 2 (2 * wasmx_gateUnitCostWei)).isSome = true := by decide
example : wasmx_gateMint { wasmx_gateInit with locked := 2 } 1 wasmx_gateUnitCostWei = none := by decide
example : wasmx_gateAcceptOwner wasmx_gateInit 0 = none := by decide
end LeanVerify
