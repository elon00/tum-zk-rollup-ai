import LeanVerify.Invariants
namespace LeanVerify
theorem tum_zk_rollup_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_zk_rollup_aiMint st amt val = none := by
  simp [tum_zk_rollup_aiMint, hLock]

theorem tum_zk_rollup_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_zk_rollup_aiUnitCostWei) : tum_zk_rollup_aiMint st amt val = none := by
  unfold tum_zk_rollup_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_zk_rollup_ai_zero_owner_rejected (st : ContractState) :
    tum_zk_rollup_aiAcceptOwner st 0 = none := by
  simp [tum_zk_rollup_aiAcceptOwner]
end LeanVerify
