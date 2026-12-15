import Lean

namespace LargestSimple15

-- The two copies of the largest common positive conductor, after paying all
-- levels above it. For the strengthened form, the first source also has 0.
theorem common_level_payment (s l N : Int) (hs : 3 ≤ s) (hl : 1 ≤ l) :
    N + 1 ≤ N - s*l + 2*(s-1)*l ∧
    N + 1 + (s-2) ≤ N - s*l + 2*(s-1)*l + 1 := by
  have h := Int.mul_nonneg (show 0 ≤ s-2 by omega) (show 0 ≤ l-1 by omega)
  grind

-- The one-axis bound restores every missing collapsed conductor.
theorem one_axis (E F r H M : Int) (hr : F+2 ≤ r) (hM : 1 ≤ M)
    (hH : H-1 ≤ 2*(M-1)) :
    E*F+r-1 ≤ (r-1)*M+(F-1)*(E+1-M)+E-H+1 := by
  have h := Int.mul_nonneg (show 0 ≤ r-F-2 by omega) (show 0 ≤ M-1 by omega)
  grind

theorem odd_totient_payment (p l : Int) (hp : 3 ≤ p) (hl : 1 ≤ l) :
    p*l-1 ≤ 2*((p-1)*l-1) := by
  have h := Int.mul_nonneg (show 0 ≤ p-2 by omega) (show 0 ≤ l-1 by omega)
  grind

-- Distinct odd underlying primes ensure one coordinate's positive weight
-- is at least four. A mixed block pays at least one extra mode beyond both
-- positive projection weights.
theorem mixed_extra (a b : Int) (ha : 2 ≤ a) (hb : 4 ≤ b) :
    a+b+1 ≤ a*b := by
  have h := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ b-2 by omega)
  grind

-- A and B bound the two positive projection weights.
def overlapBudget (H K A B : Int) : Int := K*A+H*B-H*K

theorem projection_payment (H K A B : Int) (hH : 3 ≤ H) (hK : 3 ≤ K)
    (hA : 2*H ≤ 3*A) (hB : 2*K ≤ 3*B) :
    H ≤ overlapBudget H K A B ∧ K ≤ overlapBudget H K A B := by
  have h1 := Int.mul_nonneg (show 0 ≤ 3*A-2*H by omega) (show 0 ≤ K by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ 3*B-2*K by omega) (show 0 ≤ H by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ K-3 by omega) (show 0 ≤ H by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ H-3 by omega) (show 0 ≤ K by omega)
  unfold overlapBudget
  constructor <;> grind

def budget (E F r H K A B : Int) : Int :=
    E*F + overlapBudget H K A B + (r-1-F)*A + (r-1-E)*B

-- Exact disjoint rectangle accounting, not an approximation.
theorem rectangle_identity (E F r H K A B : Int) :
    budget E F r H K A B =
      (E-H)*(F-K)+(E-H)*(K-B)+(F-K)*(H-A)+(r-1)*(A+B) := by
  unfold budget overlapBudget
  grind

theorem extra_mean_or_mixed (E F r H K A B : Int)
    (he : E+1 ≤ r) (hf : F+1 ≤ r) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (hP : 0 ≤ overlapBudget H K A B) :
    E*F+r-1 ≤ budget E F r H K A B + (r-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ r-1-F by omega) ha
  have h2 := Int.mul_nonneg (show 0 ≤ r-1-E by omega) hb
  unfold budget
  omega

-- A top projection, or the shared positive conductor in every high row,
-- supplies the full missing simple-prime budget.
theorem all_high_rows (E F r H K A B : Int)
    (he : E+1 ≤ r) (hf : F+1 ≤ r) (ha : 0 ≤ A) (hb : 1 ≤ B)
    (hP : H ≤ overlapBudget H K A B) :
    E*F+r-1 ≤ budget E F r H K A B + (E-H) := by
  have h1 := Int.mul_nonneg (show 0 ≤ r-1-F by omega) ha
  have h2 := Int.mul_nonneg (show 0 ≤ r-1-E by omega) (show 0 ≤ B-1 by omega)
  unfold budget
  grind

theorem all_high_columns (E F r H K A B : Int)
    (he : E+1 ≤ r) (hf : F+1 ≤ r) (ha : 1 ≤ A) (hb : 0 ≤ B)
    (hP : K ≤ overlapBudget H K A B) :
    E*F+r-1 ≤ budget E F r H K A B + (F-K) := by
  have h1 := Int.mul_nonneg (show 0 ≤ r-1-F by omega) (show 0 ≤ A-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ r-1-E by omega) hb
  unfold budget
  grind

-- The two final estimates also handle H=E or K=F with zero additional cost.
theorem top_row (E F r K A B : Int)
    (he : E+1 ≤ r) (hf : F+1 ≤ r) (ha : 0 ≤ A) (hb : 1 ≤ B)
    (hP : E ≤ overlapBudget E K A B) :
    E*F+r-1 ≤ budget E F r E K A B := by
  have h := all_high_rows E F r E K A B he hf ha hb hP
  omega

theorem top_column (E F r H A B : Int)
    (he : E+1 ≤ r) (hf : F+1 ≤ r) (ha : 1 ≤ A) (hb : 0 ≤ B)
    (hP : F ≤ overlapBudget H F A B) :
    E*F+r-1 ≤ budget E F r H F A B := by
  have h := all_high_columns E F r H F A B he hf ha hb hP
  omega

-- Scalar recurrence in the disjoint-level identity. If the first partial
-- value does not change, the second is multiplied by the prime.
theorem disjoint_growth (a b b' s c : Rat) (hc : c ≠ 0)
    (h : a*b = c) (h' : a*b' = s*c) : b' = s*b := by
  have ha : a ≠ 0 := by
    intro h0
    simp [h0] at h
    exact hc h.symm
  have he : b'*a = (s*b)*a := by grind
  have he' := congrArg (fun x : Rat => x / a) he
  rwa [Rat.mul_div_cancel ha, Rat.mul_div_cancel ha] at he'

-- Given the two opposite-coset growth ratios, the two nonzero reciprocal
-- contributions cannot sum to the original value.
theorem reciprocal_contradiction (h a b P Q : Rat)
    (hP : 3 ≤ P) (hQ : 3 ≤ Q) (hh : h ≠ 0)
    (ha : h = Q*a) (hb : h = P*b) (hs : h = a+b) : False := by
  have hpq : 0 ≤ (P-3)*(Q-3) := Rat.mul_nonneg (by grind) (by grind)
  have hpos : P*Q-P-Q ≠ 0 := by grind
  have he : (P*Q-P-Q)*h = 0 := by grind
  rcases Rat.mul_eq_zero.mp he with hz | hz
  · exact hpos hz
  · exact hh hz

#print axioms common_level_payment
#print axioms one_axis
#print axioms odd_totient_payment
#print axioms mixed_extra
#print axioms projection_payment
#print axioms rectangle_identity
#print axioms extra_mean_or_mixed
#print axioms all_high_rows
#print axioms all_high_columns
#print axioms top_row
#print axioms top_column
#print axioms disjoint_growth
#print axioms reciprocal_contradiction

end LargestSimple15
