import Std

/-! Arithmetic kernels of the complementary arbitrary-host classification.
The paired manuscript proves the group-theoretic pullbacks and full
profile reduction analytically. -/
namespace UnobstructedHost64

/-- The elementary nonmonomial test takes value one at rank one,
    but its rank-two discrepancy is exactly |GL_2(F_p)|. -/
def elementaryTest (p X : Int) : Int := 1 + (X-1)*(X-p)

theorem elementary_at_rank_one (p : Int) : elementaryTest p p = 1 := by
  simp [elementaryTest]

theorem elementary_at_rank_two (p : Int) :
    elementaryTest p (p*p) - 1 = (p*p-1)*(p*p-p) := by
  unfold elementaryTest
  omega

/-- Mixed-height noncommutativity is necessary even though each
    one-variable profile is a monomial. These two source profiles
    differ by a p-unit times (p-1)^2. -/
def mixedTest (X Y : Int) : Int := 1 + (X-1)*(Y-1)

theorem mixed_on_height_one (X : Int) : mixedTest X 1 = 1 := by
  simp [mixedTest]

theorem mixed_add_elementary_factor (p : Int) :
    mixedTest (p*p) p - mixedTest p p = p*(p-1)*(p-1) := by
  unfold mixedTest
  grind

/-- If every possible row pair is dependent, a zero high row admits
    Z_i low rows; each of the Z_j-1 nonzero high rows admits p. -/
def pairCount (p Zi Zj : Nat) : Nat := Zi + p*(Zj-1)

theorem pair_count_discrepancy (p x y : Int) :
    (1+x+p*y) - (1+x)*(1+p*y) = -p*x*y := by
  grind

/-- The quadratic residual after division by axis monomials.
    This identity does not divide by a nonunit. -/
theorem pair_corrector_exact (p x y : Int) :
    (1+x)*(1+p*y)*(1+x*y) - (1+x+p*y) =
      (p+1)*x*y + x*x*y + p*x*y*y + p*x*x*y*y := by
  grind

/-- A unit-linear factor does not change a top-degree product modulo
    a modulus killing the cubic ideal. -/
theorem correction_mod (M p x y : Int)
    (h2 : M ∣ (p+1)*x*y) (hx : M ∣ x*x*y)
    (hy : M ∣ p*x*y*y) (hxy : M ∣ p*x*x*y*y) :
    M ∣ (1+x)*(1+p*y)*(1+x*y) - (1+x+p*y) := by
  rw [pair_corrector_exact]
  obtain ⟨a,ha⟩ := h2
  obtain ⟨b,hb⟩ := hx
  obtain ⟨c,hc⟩ := hy
  obtain ⟨d,hd⟩ := hxy
  refine ⟨a+b+c+d, ?_⟩
  rw [ha,hb,hc,hd]
  simp [Int.mul_add]

/-- Repeated same-variable quadratic terms collapse to the linear
    ideal because t(t-1) is even. -/
theorem square_reduction (d t : Int) :
    (d*t)*(d*t)-d*(d*t) = d*d*(t*(t-1)) := by
  grind

theorem consecutive_even (t : Int) : (2:Int) ∣ t*(t-1) := by
  have h : t % 2 = 0 ∨ t % 2 = 1 := by omega
  rcases h with h | h
  · have ht : t = 2*(t/2) := by omega
    refine ⟨(t/2)*(t-1), ?_⟩
    calc
      t*(t-1) = (2*(t/2))*(t-1) := congrArg (fun z => z*(t-1)) ht
      _ = 2*((t/2)*(t-1)) := Int.mul_assoc _ _ _
  · have ht : t-1 = 2*(t/2) := by omega
    refine ⟨t*(t/2), ?_⟩
    calc
      t*(t-1) = t*(2*(t/2)) := congrArg (fun z => t*z) ht
      _ = 2*(t*(t/2)) := by ac_rfl

/-- Monomials on nested source heights have an arbitrary prescribed
    exponent vector through triangular differences. -/
theorem triangular_step (a b k : Int) (h : k = a-b) : k+b = a := by
  omega

end UnobstructedHost64

#print axioms UnobstructedHost64.elementary_at_rank_one
#print axioms UnobstructedHost64.elementary_at_rank_two
#print axioms UnobstructedHost64.mixed_on_height_one
#print axioms UnobstructedHost64.mixed_add_elementary_factor
#print axioms UnobstructedHost64.pair_count_discrepancy
#print axioms UnobstructedHost64.pair_corrector_exact
#print axioms UnobstructedHost64.correction_mod
#print axioms UnobstructedHost64.square_reduction
#print axioms UnobstructedHost64.consecutive_even
#print axioms UnobstructedHost64.triangular_step
