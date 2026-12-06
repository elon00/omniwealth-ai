import LeanVerify.Security
namespace LeanVerify
theorem omniwealth_ai_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : omniwealth_aiExecute st n c sig = some st') :
    omniwealth_aiWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold omniwealth_aiExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
