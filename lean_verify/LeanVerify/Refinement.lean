import LeanVerify.Correctness
namespace LeanVerify
def pakistan_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (pakistan_sovereign_aiExecute pakistan_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : pakistan_sovereign_aiExecute pakistan_sovereign_aiInitNode 101 5 false = none := by decide
example : pakistan_sovereign_aiExecute { pakistan_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
