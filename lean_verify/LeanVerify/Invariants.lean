import LeanVerify.Transitions
namespace LeanVerify
def omniwealth_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= omniwealth_aiQuotaCap
end LeanVerify
