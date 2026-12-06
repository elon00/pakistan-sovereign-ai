import LeanVerify.Invariants
namespace LeanVerify
theorem pakistan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : pakistan_sovereign_aiExecute st n c sig = none := by
  simp [pakistan_sovereign_aiExecute, hP]

theorem pakistan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    pakistan_sovereign_aiExecute st n c false = none := by
  simp [pakistan_sovereign_aiExecute]

theorem pakistan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : pakistan_sovereign_aiExecute st n c sig = none := by
  unfold pakistan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
