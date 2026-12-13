import Std
open Lean.Grind

namespace Shadow47

section Covariance
variable {F : Type} [Field F]

/-- The diagonal modulation condition eliminates all off-diagonal entries.
    In the Weyl symmetry argument the characters z are distinct d-th roots. -/
theorem modulation_diagonal {d : Nat} (z : Fin d → F) (A : Fin d → Fin d → F)
    (hz : Function.Injective z) (hc : ∀ i j, z i * A i j = A i j * z j)
    (i j : Fin d) (hij : i ≠ j) : A i j = 0 := by
  have h : (z i - z j) * A i j = 0 := by grind
  rcases Field.of_mul_eq_zero h with h | h
  · have he : z i = z j := by grind
    exact False.elim (hij (hz he))
  · exact h

/-- With a nonempty index set and a transitive family of permutations,
    the commuting matrix is a scalar matrix, not merely diagonal. -/
theorem scalar_transitive {d : Nat} (z : Fin d → F) (A : Fin d → Fin d → F)
    (hz : Function.Injective z) (hc : ∀ i j, z i * A i j = A i j * z j)
    (htr : ∀ i j, ∃ p : Fin d → Fin d, p i = j ∧ ∀ k l, A (p k) (p l) = A k l)
    (i0 : Fin d) (i j : Fin d) :
    A i j = if i = j then A i0 i0 else 0 := by
  have hd : A i i = A i0 i0 := by
    obtain ⟨p, hp, hA⟩ := htr i i0
    have h := hA i i
    rw [hp] at h
    exact h.symm
  split
  · rename_i h; subst j; exact hd
  · rename_i h; exact modulation_diagonal z A hz hc i j h

end Covariance

section Ordered
open Std
variable {F : Type} [Field F] [LE F] [LT F] [IsLinearOrder F] [LawfulOrderLT F] [OrderedRing F]

/-- Orthogonal two-plane version with the stronger sharp Schur lower bound. -/
theorem schur_lower (a b c lam : F)
    (hb : lam ≤ b) (hl : 0 ≤ lam)
    (hpsd : c*c ≤ (a-lam)*(b-lam)) :
    a*lam ≤ a*b-c*c := by
  have hnon : 0 ≤ lam*(b-lam) := OrderedRing.mul_nonneg hl (by grind)
  grind

/-- Pure ordered-ring core of the two Cauchy--Schwarz interpolation steps. -/
theorem moments_interpolation (m1 m2 m3 m4 : F)
    (h1 : 0 ≤ m1) (h2 : 0 < m2) (h3 : 0 ≤ m3)
    (h12 : m2*m2 ≤ m1*m3) (h23 : m3*m3 ≤ m2*m4) :
    m2*m2*m2 ≤ m1*m1*m4 := by
  have hmul1 : m2*m2 * (m2*m2) ≤ (m1*m3) * (m2*m2) :=
    OrderedRing.mul_le_mul_of_nonneg_right h12 (OrderedRing.mul_nonneg (by grind) (by grind))
  have hmul2 : (m1*m3) * (m2*m2) ≤ (m1*m3) * (m1*m3) :=
    OrderedRing.mul_le_mul_of_nonneg_left h12 (OrderedRing.mul_nonneg h1 h3)
  have hmul3 : (m1*m1) * (m3*m3) ≤ (m1*m1) * (m2*m4) :=
    OrderedRing.mul_le_mul_of_nonneg_left h23 (OrderedRing.mul_nonneg h1 h1)
  have hfin : m2*(m2*m2*m2) ≤ m2*(m1*m1*m4) := by grind
  by_cases h : m2*m2*m2 ≤ m1*m1*m4
  · exact h
  · have hlt : m1*m1*m4 < m2*m2*m2 := by grind
    have := OrderedRing.mul_lt_mul_of_pos_left hlt h2
    grind


/-- Finite weighted moments. The first coordinate of each pair is a weight,
    the second a nonnegative observation. Weights need not sum to one. -/
def moment (xs : List (F × F)) (r : Nat) : F :=
  match xs with
  | [] => 0
  | (w, x) :: rest => w*x^r + moment rest r

def cross (a : F) (xs : List (F × F)) (r : Nat) : F :=
  match xs with
  | [] => 0
  | (w, x) :: rest => w*x^r*(a-x)^2 + cross a rest r

def Good (xs : List (F × F)) : Prop :=
  ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2

theorem pow_nonneg (a : F) (ha : 0 ≤ a) (r : Nat) : 0 ≤ a^r := by
  induction r with
  | zero => rw [Semiring.pow_zero]; exact Std.le_of_lt OrderedRing.zero_lt_one
  | succ r ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih ha

theorem moment_nonneg (xs : List (F × F)) (h : Good xs) (r : Nat) : 0 ≤ moment xs r := by
  induction xs with
  | nil => simp [moment]
  | cons p xs ih =>
    obtain ⟨w,x⟩ := p
    have hp : 0 ≤ w ∧ 0 ≤ x := h (w,x) (by simp)
    have ht : Good xs := fun p hp => h p (by simp [hp])
    have hterm := OrderedRing.mul_nonneg hp.1 (pow_nonneg x hp.2 r)
    have hrest := ih ht
    simp only [moment]
    grind

theorem cross_nonneg (a : F) (xs : List (F × F)) (h : Good xs) (r : Nat) : 0 ≤ cross a xs r := by
  induction xs with
  | nil => simp [cross]
  | cons p xs ih =>
    obtain ⟨w,x⟩ := p
    have hp : 0 ≤ w ∧ 0 ≤ x := h (w,x) (by simp)
    have ht : Good xs := fun p hp => h p (by simp [hp])
    have hterm := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hp.1 (pow_nonneg x hp.2 r)) (OrderedRing.sq_nonneg (a:=a-x))
    have hrest := ih ht
    simp only [cross]
    grind

omit [LE F] [LT F] [IsLinearOrder F] [LawfulOrderLT F] [OrderedRing F] in
theorem cross_expand (a : F) (xs : List (F × F)) (r : Nat) :
    cross a xs r = a*a*moment xs r - 2*a*moment xs (r+1) + moment xs (r+2) := by
  induction xs with
  | nil => simp [cross, moment]; grind
  | cons p xs ih =>
    obtain ⟨w,x⟩ := p
    simp only [cross, moment, ih]
    have hx1 : x^(r+1) = x^r*x := Semiring.pow_succ x r
    have hx2 : x^(r+2) = x^r*x*x := by rw [show r+2 = (r+1)+1 by omega, Semiring.pow_succ, hx1]
    rw [hx1, hx2]
    grind

/-- Log-convexity of all finite nonnegative weighted moments. -/
theorem moment_logconvex (xs : List (F × F)) (h : Good xs) (r : Nat) :
    moment xs (r+1) * moment xs (r+1) ≤ moment xs r * moment xs (r+2) := by
  induction xs with
  | nil => simp [moment] <;> grind
  | cons p xs ih =>
    obtain ⟨w,x⟩ := p
    have hp : 0 ≤ w ∧ 0 ≤ x := h (w,x) (by simp)
    have ht : Good xs := fun p hp => h p (by simp [hp])
    have hrest := ih ht
    have hcross := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hp.1 (pow_nonneg x hp.2 r)) (cross_nonneg x xs ht r)
    rw [cross_expand] at hcross
    simp only [moment]
    have hx1 : x^(r+1) = x^r*x := Semiring.pow_succ x r
    have hx2 : x^(r+2) = x^r*x*x := by rw [show r+2 = (r+1)+1 by omega, Semiring.pow_succ, hx1]
    rw [hx1,hx2]
    grind

/-- Actual finite-distribution interpolation, from the preceding log-convexity
    theorem, not an assumption of Cauchy--Schwarz. -/
theorem finite_interpolation (xs : List (F × F)) (h : Good xs)
    (h2 : 0 < moment xs 2) :
    moment xs 2 * moment xs 2 * moment xs 2 ≤
      moment xs 1 * moment xs 1 * moment xs 4 := by
  exact moments_interpolation _ _ _ _ (moment_nonneg xs h 1) h2 (moment_nonneg xs h 3)
    (moment_logconvex xs h 1) (moment_logconvex xs h 2)

end Ordered
end Shadow47
#print axioms Shadow47.modulation_diagonal
#print axioms Shadow47.scalar_transitive
#print axioms Shadow47.schur_lower
#print axioms Shadow47.moments_interpolation

#print axioms Shadow47.moment_logconvex
#print axioms Shadow47.finite_interpolation
