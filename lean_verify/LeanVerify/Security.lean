import LeanVerify.Invariants
namespace LeanVerify
theorem omniwealth_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : omniwealth_aiExecute st n c sig = none := by
  simp [omniwealth_aiExecute, hP]

theorem omniwealth_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    omniwealth_aiExecute st n c false = none := by
  simp [omniwealth_aiExecute]

theorem omniwealth_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : omniwealth_aiExecute st n c sig = none := by
  unfold omniwealth_aiExecute
  rw [hSeen]
  simp
end LeanVerify
