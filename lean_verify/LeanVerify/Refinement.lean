import LeanVerify.Correctness
namespace LeanVerify
def tum_zk_rollup_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_zk_rollup_aiMint tum_zk_rollup_aiInit 2 (2 * tum_zk_rollup_aiUnitCostWei)).isSome = true := by decide
example : tum_zk_rollup_aiMint { tum_zk_rollup_aiInit with locked := 2 } 1 tum_zk_rollup_aiUnitCostWei = none := by decide
example : tum_zk_rollup_aiAcceptOwner tum_zk_rollup_aiInit 0 = none := by decide
end LeanVerify
