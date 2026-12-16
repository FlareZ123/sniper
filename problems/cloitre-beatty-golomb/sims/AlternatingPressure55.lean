import Std

namespace AlternatingPressure55

/-- Abstract algebraic core of tau(-tau(q)) = -q. The hypotheses
commutativity, cancellation by a nonzero factor, and nonvanishing of a
factor of a unit product are field properties; strict monotonicity of the
concrete pressure factor M is the separate analytic input. -/
theorem pressure_involution
    (M tau : Rat → Rat)
    (hinj : Function.Injective M)
    (hcomm : ∀ a b : Rat, a * b = b * a)
    (hmul_nonzero : ∀ a b : Rat, a * b = 1 → a ≠ 0)
    (hcancel : ∀ a b c : Rat, a ≠ 0 → a * b = a * c → b = c)
    (hpress : ∀ q, M q * M (-tau q) = 1)
    (q : Rat) :
    tau (-tau q) = -q := by
  have hunit : M (-tau q) * M q = 1 := by
    calc
      M (-tau q) * M q = M q * M (-tau q) := hcomm _ _
      _ = 1 := hpress q
  have hnonzero : M (-tau q) ≠ 0 := hmul_nonzero _ _ hunit
  have hprod :
      M (-tau q) * M (-tau (-tau q)) = M (-tau q) * M q := by
    calc
      M (-tau q) * M (-tau (-tau q)) = 1 := hpress (-tau q)
      _ = M (-tau q) * M q := by
        calc
          1 = M q * M (-tau q) := (hpress q).symm
          _ = M (-tau q) * M q := hcomm _ _
  have hvalue : M (-tau (-tau q)) = M q :=
    hcancel _ _ _ hnonzero hprod
  have hargument : -tau (-tau q) = q := hinj hvalue
  have hneg := congrArg (fun x : Rat => -x) hargument
  simpa using hneg

#print axioms pressure_involution

end AlternatingPressure55
