-- Grounded in omniwealth-ai (src/omniwealth_backend/src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def omniwealth_aiQuotaCap : Nat := 10000
def omniwealth_aiEpochUnit : Nat := 100000
inductive OmniwealthAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
