import Std

namespace AlternatingPressure55

/-- The factorized pressure equation determines an involution whenever its
one-variable factor is injective. This is the algebraic core of
tau(-tau(q)) = -q; monotonicity of the concrete M is an analytic input. -/
theorem pressure_involution
    (M tau : Rat → Rat)
    (hinj : Function.Injective M)
    (hpress : ∀ q, M q * M (-tau q) = 1)
    (q : Rat) :
    tau (-tau q) = -q := by
  have hnonzero : M (-tau q) ≠ 0 := by
    intro hz
    have h := hpress q
    rw [hz] at h
    simp at h
  have hprod :
      M (-tau q) * M (-tau (-tau q)) = M (-tau q) * M q := by
    calc
      M (-tau q) * M (-tau (-tau q)) = 1 := hpress (-tau q)
      _ = M (-tau q) * M q := by
        rw [← hpress q]
        exact mul_comm _ _
  have hvalue : M (-tau (-tau q)) = M q :=
    mul_left_cancel₀ hnonzero hprod
  have hargument : -tau (-tau q) = q := hinj hvalue
  have hneg := congrArg (fun x : Rat => -x) hargument
  simpa using hneg

#print axioms pressure_involution

end AlternatingPressure55
