-- Grounded in wasmx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wasmx_gateUnitCostWei : Nat := 100000
def wasmx_gateMaxCap : Nat := 10000
def wasmx_gateDecimals : Nat := 18
inductive WasmxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
