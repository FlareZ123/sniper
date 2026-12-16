import Std

/- Arithmetic kernel for the missing-full-core composition query.
   The combinatorial premise is s + t = c*T and t < c.
   No axioms beyond those of Lean's standard library are introduced. -/
theorem missingCoreRecovery (c T t s : Nat) (_hc : 0 < c) (ht : t < c)
    (hs : s + t = c * T) :
    (s + c - 1) / c = T ∧ c * ((s + c - 1) / c) - s = t := by
  have hm : T * c = s + t := by rw [Nat.mul_comm]; exact hs.symm
  have hlo : T * c ≤ s + c - 1 := by omega
  have hhi : s + c - 1 < (T + 1) * c := by
    rw [Nat.add_mul, Nat.one_mul, hm]
    omega
  have heq : (s + c - 1) / c = T := Nat.div_eq_of_lt_le hlo hhi
  constructor
  · exact heq
  · rw [heq, ← hs]
    omega

#print axioms missingCoreRecovery
