import Std

/-! Abstract algebraic and arithmetic lemmas for the sharp quasipolynomial
zero-divisor graph bound. These are not a full formalization of Bell's
structure theorem, finite-group counting, or the coloring theorem. -/
namespace QuasipolyRing

section Reduced
variable {R : Type} [Mul R] [Zero R]
variable (assoc : ∀ a b c : R, (a*b)*c=a*(b*c))
variable (zero_mul : ∀ a : R, 0*a=0)
variable (mul_zero : ∀ a : R, a*0=0)
variable (reduced : ∀ a : R, a*a=0 → a=0)
include assoc zero_mul mul_zero reduced

theorem zero_reverse {x y : R} (h : x*y=0) : y*x=0 := by
  apply reduced
  calc
    (y*x)*(y*x) = y*((x*y)*x) := by rw [assoc y x (y*x), ← assoc x y x]
    _ = 0 := by rw [h, zero_mul, mul_zero]

theorem zero_insert {x y : R} (h : x*y=0) (r : R) : (x*r)*y=0 := by
  have hyx := zero_reverse assoc zero_mul mul_zero reduced h
  apply reduced
  calc
    ((x*r)*y)*((x*r)*y) = (x*r)*(y*((x*r)*y)) := assoc _ _ _
    _ = (x*r)*(((y*x)*r)*y) := by rw [← assoc y (x*r) y, ← assoc y x r]
    _ = 0 := by rw [hyx, zero_mul, zero_mul, mul_zero]

theorem split_orthogonal {a x y : R} (h : x*y=0) : (a*x)*(a*y)=0 := by
  rw [assoc a x (a*y), ← assoc x a y,
      zero_insert assoc zero_mul mul_zero reduced h a, mul_zero]

theorem split_preserves_orthogonal {a b x : R} (h : a*b=0) :
    (a*x)*b=0 ∧ b*(a*x)=0 := by
  have h1 := zero_insert assoc zero_mul mul_zero reduced h x
  exact ⟨h1, zero_reverse assoc zero_mul mul_zero reduced h1⟩

omit assoc zero_mul mul_zero in
theorem orthogonal_nonzero_distinct {x y : R} (hx : x ≠ 0) (h : x*y=0) : x ≠ y := by
  intro he
  subst y
  exact hx (reduced x h)
end Reduced

section Lift
variable {R : Type} [Mul R] [Zero R]
variable (assoc : ∀ a b c : R, (a*b)*c=a*(b*c))
variable (P : R → Prop)
include assoc

theorem annihilator_square_lift {y w : R}
    (hl : ∀ p : R, P p → y*p=0) (hr : ∀ p : R, P p → p*y=0)
    (h1 : P (y*w)) (h2 : P (w*y)) : (y*y)*w=0 ∧ w*(y*y)=0 := by
  constructor
  · rw [assoc y y w]; exact hl _ h1
  · rw [← assoc w y y]; exact hr _ h2
end Lift

/-- The maximal square-zero ideal argument: at the first power r with
    A^r inside I, r≥3 implies that the preceding ideal squares to zero. -/
theorem power_index_bound (r : Nat) (hr : 3 ≤ r) : r+1 ≤ 2*(r-1) := by omega

/-- The p-primary anisotropy argument uses a nontrivial multiple killed
    by squaring. For an element of order p^a, a≥2, this exponent is ceil(a/2). -/
theorem half_exponent (a : Nat) (ha : 2 ≤ a) :
    (a+1)/2 < a ∧ a ≤ 2*((a+1)/2) := by omega

/-- Integer polynomial correction for an approximate idempotent. -/
def correct (a : Int) := 3*a*a - 2*a*a*a

theorem correction_difference (a : Int) :
    correct a - a = -(2*a-1)*(a*a-a) := by
  unfold correct
  grind

theorem correction_error (a : Int) :
    correct a * correct a - correct a =
      (a*a-a)*(a*a-a)*(4*a*a-4*a-3) := by
  unfold correct
  grind

/-- Matrix corner size bound, in the equivalent form 4⌊d²/4⌋≥d²−1
    plus one more copy of the positive corner dimension. -/
theorem matrix_corner_bound (d : Nat) (hd : 2 ≤ d) :
    d*d ≤ 5*((d*d)/4) := by
  have h4 : 4 ≤ d*d := by
    have h := Nat.mul_le_mul hd hd
    omega
  have hq : 1 ≤ (d*d)/4 := by omega
  have hrem : d*d = 4*((d*d)/4) + (d*d)%4 := by omega
  have hs : d*d % 4 ≤ 1 := by
    rw [Nat.mul_mod]
    have hb : d%4 < 4 := Nat.mod_lt _ (by decide)
    have h : d%4=0 ∨ d%4=1 ∨ d%4=2 ∨ d%4=3 := by omega
    rcases h with h | h | h | h <;> simp [h]
  omega

/-- Finite-group generator bounds 2^a ≤ i, 2^b ≤ s and is ≤ K
    imply the radical size exponent with integer L=floor(log_2 K). -/
theorem radical_size_arithmetic (K i s a b L : Nat)
    (hK : 0 < K) (hs : 0 < s) (_hi : 0 < i)
    (his : i*s ≤ K) (ha : 2^a ≤ i) (hb : 2^b ≤ s)
    (hL : K < 2^(L+1)) :
    (i*s)*i^(2*a+2*b+2) ≤ K^(2*L+3) := by
  have hp : 2^(a+b) ≤ K := by
    rw [Nat.pow_add]
    exact Nat.le_trans (Nat.mul_le_mul ha hb) his
  have hl : a+b < L+1 :=
    (Nat.pow_lt_pow_iff_right (by decide : 1 < (2:Nat))).mp
      (Nat.lt_of_le_of_lt hp hL)
  have hik : i ≤ K := by
    have h := Nat.mul_le_mul_left i (show 1 ≤ s by omega)
    simp at h
    omega
  have he : 2*a+2*b+2 ≤ 2*L+2 := by omega
  calc
    (i*s)*i^(2*a+2*b+2) ≤ K*K^(2*a+2*b+2) :=
      Nat.mul_le_mul his (Nat.pow_le_pow_left hik _)
    _ ≤ K*K^(2*L+2) := Nat.mul_le_mul_left K (Nat.pow_le_pow_right hK he)
    _ = K^(2*L+3) := by
      rw [Nat.mul_comm K (K^(2*L+2))]
      exact (Nat.pow_succ K (2*L+2)).symm

#print axioms zero_reverse
#print axioms zero_insert
#print axioms split_orthogonal
#print axioms split_preserves_orthogonal
#print axioms orthogonal_nonzero_distinct
#print axioms annihilator_square_lift
#print axioms power_index_bound
#print axioms half_exponent
#print axioms correction_difference
#print axioms correction_error
#print axioms matrix_corner_bound
#print axioms radical_size_arithmetic
end QuasipolyRing
