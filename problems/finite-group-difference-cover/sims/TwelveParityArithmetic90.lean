import Std
/- Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true.
This checks exact finite arithmetic that appears in the analytic
twelve-point parity-support theorem. It does NOT formalize the
global geometric/Fourier arguments or the original rank-eleven
mixed-cover question; those are proved mathematically in the
corresponding manuscript. -/
private def pairCount (n : Nat) : Nat := n * (n - 1) / 2

theorem rank_seven_disallowed :
    ∀ r : Fin 12, 7 ≤ r.val →
      pairCount r.val >
        3 * (11-r.val) + pairCount (11-r.val) := by
  decide

theorem twelve_affine_orbit_count :
    32 * (31 * 30 * 28 * 24 * 16) = 384 * 833280 := by
  decide

theorem normalized_template_count :
    330+230230+4187106+8214570+2481115+125751+1013+1 =
    (15240116 : Nat) := by decide

theorem twelves_parity_class_count :
    25 + 1111 + 21 = (1157 : Nat) := by decide

#print axioms rank_seven_disallowed
#print axioms twelve_affine_orbit_count
#print axioms normalized_template_count
#print axioms twelves_parity_class_count
