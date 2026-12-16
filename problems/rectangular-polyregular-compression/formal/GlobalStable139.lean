import Std

namespace GlobalStable139

/-- The active population count and first two shifted moments. -/
structure Mom2 where
  n : Nat
  p1 : Nat
  p2 : Nat
  deriving DecidableEq, Repr

def translate (L : Nat) (m : Mom2) : Mom2 :=
  ⟨m.n, m.p1+L*m.n, m.p2+2*L*m.p1+L*L*m.n⟩

theorem translate_zero (m : Mom2) : translate 0 m = m := by
  cases m
  simp [translate]

theorem translate_compose (L t : Nat) (m : Mom2) :
    translate (L+t) m = translate L (translate t m) := by
  cases m with
  | mk n p q =>
    simp [translate, Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    constructor
    · omega
    · rw [show t*(L*n) = L*(t*n) by
            rw [← Nat.mul_assoc t L n, Nat.mul_comm t L, Nat.mul_assoc]]
      omega

/-- The formal population shift composes with the local moment shift. -/
def shifted (L z p q : Nat) : Mom2 := translate L ⟨L+z,p,q⟩

theorem shifted_compose (L t z p q : Nat) :
    shifted (L+t) z p q =
      shifted L (t+z) (p+t*(L+t+z)) (q+2*t*p+t*t*(L+t+z)) := by
  unfold shifted
  rw [translate_compose]
  simp [translate, Nat.add_assoc]

/-- Extracting a nonconstant active coefficient cannot require more
    moment occurrences than the number left after active factors. -/
theorem degree_drop (R active bg : Nat) (ha : 0 < active)
    (h : active+bg ≤ R) : bg < R := by omega

/-- Adding a genuinely frequent refined cell makes the old shifted
    population have a nonnegative baseline. -/
theorem refined_baseline (M M' rest z : Nat) (h : M ≤ M') :
    M'+rest+z = M+((M'+rest-M)+z) := by omega

/-- More generally a bounded old population can contain no refined cell
    of at least the old cutoff. -/
theorem rare_has_no_frequent (M m n : Nat) (hm : m < M) (hn : n ≤ m) : n < M := by omega

/-- The count of top-dimensional sorts strictly decreases on a branch
    replacing one by lower-dimensional sorts. -/
theorem top_count_drop (n k : Nat) (h : 0 < n) : n-1 < n ∧ k+(n-1) < k+n := by omega

#print axioms translate_zero
#print axioms translate_compose
#print axioms shifted_compose
#print axioms degree_drop
#print axioms refined_baseline
#print axioms rare_has_no_frequent
#print axioms top_count_drop

end GlobalStable139
