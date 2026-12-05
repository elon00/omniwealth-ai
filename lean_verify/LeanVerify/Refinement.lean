import LeanVerify.Correctness
namespace LeanVerify
def omniwealth_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (omniwealth_aiExecute omniwealth_aiInitNode 101 5 true).isSome = true := by decide
example : omniwealth_aiExecute omniwealth_aiInitNode 101 5 false = none := by decide
example : omniwealth_aiExecute { omniwealth_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
