import LeanVerify.Transitions
namespace LeanVerify
def pakistan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= pakistan_sovereign_aiQuotaCap
end LeanVerify
