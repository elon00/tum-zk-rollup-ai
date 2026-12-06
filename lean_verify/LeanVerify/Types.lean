-- Grounded in tum-zk-rollup-ai (contracts/TUMZKProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_zk_rollup_aiUnitCostWei : Nat := 100000
def tum_zk_rollup_aiMaxCap : Nat := 10000
def tum_zk_rollup_aiDecimals : Nat := 9
inductive TumZkRollupAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
