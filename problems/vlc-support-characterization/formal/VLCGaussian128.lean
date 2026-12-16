import Lean

/-! Finite algebra for the dimension lower bound and sharper uniform upper
bound. Convex separation, the random covering argument, and analytic tails
are proved in the manuscript. -/
namespace VLCGaussian128
abbrev R := Rat

-- A coordinate where two opposite Hamming-ball vectors agree consumes one
-- unit of one of their two deviation budgets.
theorem agreement_cost (a b : Int) (ha : a=0 ∨ a=1) (hb : b=0 ∨ b=1) :
    (if a=b then (1:Int) else 0) ≤ a + (1-b) := by
  rcases ha with h|h <;> rcases hb with g|g <;> subst a <;> subst b <;> decide

def agreements : List (Int × Int) → Int
  | [] => 0
  | (a,b)::xs => (if a=b then 1 else 0)+agreements xs

def deviations : List (Int × Int) → Int
  | [] => 0
  | (a,b)::xs => a+(1-b)+deviations xs

theorem agreement_budget (xs : List (Int × Int))
    (h : ∀ a b, (a,b) ∈ xs → (a=0 ∨ a=1) ∧ (b=0 ∨ b=1)) :
    agreements xs ≤ deviations xs := by
  induction xs with
  | nil => simp [agreements,deviations]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    have hb := h a b (by simp)
    have hp := agreement_cost a b hb.1 hb.2
    have ht := ih (fun c d hc => h c d (by simp [hc]))
    simp only [agreements,deviations]
    omega

-- At the neutralizing evaluation, the binary coordinates contribute
-- zero to the logarithmic Gaussian weight (x^2=x for x in {0,1}).
theorem binary_square (a : Int) (h : a=0 ∨ a=1) : a*a=a := by
  rcases h with h|h <;> subst a <;> decide

def sqsum : List Int → Int
  | [] => 0
  | a::xs => a*a+sqsum xs

def lsum : List Int → Int
  | [] => 0
  | a::xs => a+lsum xs

theorem binary_neutralization (xs : List Int)
    (h : ∀ a ∈ xs, a=0 ∨ a=1) (t H : Int) :
    H-(t*t+sqsum xs)+lsum xs=H-t*t := by
  induction xs with
  | nil => simp [sqsum,lsum]
  | cons a xs ih =>
    have ha := binary_square a (h a (by simp))
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [sqsum,lsum]
    omega

-- The coefficient inequality forces the Gaussian base to exceed the
-- ratio of the two opposite equal endpoint sizes to the middle size.
theorem gaussian_cardinality_obstruction (A C B : R)
    (_hA : 0 ≤ A) (hC : 0 ≤ C) (hB : 0 ≤ B)
    (h : A*A ≤ (B*C)*(B*C)) : A ≤ B*C := by
  by_cases ht : A ≤ B*C
  · exact ht
  have hBC := Rat.mul_nonneg hB hC
  have hlt : B*C < A := by grind
  have hp : 0 < A := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hlt hp
  have h2 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hlt) hBC
  grind

-- A23's exact geometric tail bounds, strengthened from 6 to 5+4q.
-- The denominators are cleared and positive for 0 <= q <= 1/4.
theorem tail_bound (q : R) (hq : 0 ≤ q) (hmax : 4*q ≤ 1) :
    2*q*(1-q*q)+4*q*q*(1-q) ≤ 4*q*((1-q)*(1-q*q)) := by
  have hq1 : 0 ≤ 1-q := by grind
  have hqq := Rat.mul_le_mul_of_nonneg_right hmax hq
  have hnon : 0 ≤ 1-3*q-2*q*q := by grind
  have hprod := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ 2*q by grind) hq1) hnon
  grind

-- For T=5^m and q=1/(T+m), the upper-bound comparison reduces to
-- this strict positive-margin identity after clearing denominators.
theorem improved_upper_margin (T m : R) (hT : 0 < T) (hm : 0 < m) :
    5*T*(T+m) < (T+m)*(5*T+m) := by
  have hp := Rat.mul_pos hm (show 0 < T+m by grind)
  grind

#print axioms agreement_cost
#print axioms agreement_budget
#print axioms binary_square
#print axioms binary_neutralization
#print axioms gaussian_cardinality_obstruction
#print axioms tail_bound
#print axioms improved_upper_margin
end VLCGaussian128
