import LeanVerify.Transitions
namespace LeanVerify
def wasmx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wasmx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
