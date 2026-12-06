import LeanVerify.Transitions
namespace LeanVerify
def tum_zk_rollup_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_zk_rollup_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
