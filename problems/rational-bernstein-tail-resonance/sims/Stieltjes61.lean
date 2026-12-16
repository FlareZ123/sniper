import Std

namespace Stieltjes61

/-- Polynomial denominator after putting lambda = x + i*a. -/
def denRe (x a j : Rat) : Rat := x*x - a*a + j*j
def denIm (x a : Rat) : Rat := 2*x*a
def normSq (u v : Rat) : Rat := u*u+v*v

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.nonneg_total x with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have h := Rat.mul_nonneg hx hx
    have he : (-x)*(-x)=x*x := by grind
    rwa [he] at h

/-- The imaginary numerator of 1/(lambda^2+j^2) is independent of j. -/
theorem commonSign (x a j : Rat) (hx : 0 < x) (ha : 0 < a) :
    denIm x a > 0 ∧ normSq (denRe x a j) (denIm x a) > 0 := by
  have h : 0 < denIm x a := by
    unfold denIm
    exact Rat.mul_pos (Rat.mul_pos (by decide : (0:Rat)<2) hx) ha
  refine ⟨h, ?_⟩
  unfold normSq
  have h0 := square_nonneg (denRe x a j)
  have h1 := Rat.mul_pos h h
  grind

/-- Real and imaginary numerators of lambda/(lambda^2+j^2). -/
theorem numerator (x a j : Rat) :
    x * denRe x a j + a * denIm x a = x*(x*x+a*a+j*j) ∧
    a * denRe x a j - x * denIm x a = a*(j*j-a*a-x*x) := by
  unfold denRe denIm
  constructor <;> grind

/-- No cancellation in the imaginary part of a finite positive Stieltjes sum,
    after clearing all positive denominators. -/
def weightedSum (x a : Rat) (ts : List (Rat × Rat)) : Rat :=
  (ts.map fun (j, b) => b * denIm x a / normSq (denRe x a j) (denIm x a)).sum

theorem weightedSum_pos (x a : Rat) (hx : 0 < x) (ha : 0 < a)
    (ts : List (Rat × Rat)) (hn : ts ≠ []) (hp : ∀ t ∈ ts, 0 < t.2) :
    0 < weightedSum x a ts := by
  induction ts with
  | nil => contradiction
  | cons t ts ih =>
    have hb : 0 < t.2 := hp t (by simp)
    have hs := commonSign x a t.1 hx ha
    have ht : 0 < t.2 * denIm x a / normSq (denRe x a t.1) (denIm x a) := by
      rw [Rat.div_def]
      exact Rat.mul_pos (Rat.mul_pos hb hs.1) (Rat.inv_pos.mpr hs.2)
    change 0 < t.2 * denIm x a / normSq (denRe x a t.1) (denIm x a) + weightedSum x a ts
    by_cases hz : ts = []
    · simpa [hz, weightedSum, Rat.add_zero] using ht
    · have htail : 0 < weightedSum x a ts := ih hz (by
        intro u hu; exact hp u (by simp [hu]))
      grind

/-- The real Stieltjes summand is strictly increasing as a function of y
on every gap of its pole at j^2; use the two exact denominators. -/
theorem reciprocal_step (u v j b : Rat) (hu : u < v) (hb : 0 < b)
    (hgap : 0 < (j*j-u)*(j*j-v)) :
    b/(j*j-u) < b/(j*j-v) := by
  have h1 : j*j-u ≠ 0 := by
    intro h; rw [h, Rat.zero_mul] at hgap; grind
  have h2 : j*j-v ≠ 0 := by
    intro h; rw [h, Rat.mul_zero] at hgap; grind
  apply (Rat.mul_lt_mul_right hgap).mp
  have e1 : b/(j*j-u)*((j*j-u)*(j*j-v)) = b*(j*j-v) := by
    calc
      _ = (b/(j*j-u)*(j*j-u))*(j*j-v) := by grind
      _ = _ := by rw [Rat.div_mul_cancel h1]
  have e2 : b/(j*j-v)*((j*j-u)*(j*j-v)) = b*(j*j-u) := by
    calc
      _ = (b/(j*j-v)*(j*j-v))*(j*j-u) := by grind
      _ = _ := by rw [Rat.div_mul_cancel h2]
  rw [e1,e2]
  exact Rat.mul_lt_mul_of_pos_left (by grind) hb

def realSum (y : Rat) (ts : List (Rat × Rat)) : Rat :=
  (ts.map fun (j, b) => b/(j*j-y)).sum

theorem realSum_strict (u v : Rat) (hu : u < v) (ts : List (Rat × Rat))
    (hn : ts ≠ []) (hp : ∀ t ∈ ts, 0 < t.2 ∧
       0 < (t.1*t.1-u)*(t.1*t.1-v)) :
    realSum u ts < realSum v ts := by
  induction ts with
  | nil => contradiction
  | cons t ts ih =>
    have ht := hp t (by simp)
    have hs := reciprocal_step u v t.1 t.2 hu ht.1 ht.2
    change t.2/(t.1*t.1-u)+realSum u ts < t.2/(t.1*t.1-v)+realSum v ts
    by_cases hz : ts = []
    · simpa [hz, realSum, Rat.add_zero] using hs
    · have htail := ih hz (by intro s h; exact hp s (by simp [h]))
      grind

/-- Thus each finite positive Stieltjes sum has at most one zero in any
pole-free interval. The analytic review passes this identity to the
absolutely convergent infinite sum. -/
theorem unique_zero_in_gap (u v : Rat) (ts : List (Rat × Rat))
    (hn : ts ≠ []) (hp : ∀ t ∈ ts, 0 < t.2 ∧
       0 < (t.1*t.1-u)*(t.1*t.1-v))
    (hzu : realSum u ts = 0) (hzv : realSum v ts = 0) : u=v := by
  by_cases h : u < v
  · have hs := realSum_strict u v h ts hn hp
    grind
  · by_cases h' : v < u
    · have hs := realSum_strict v u h' ts hn (by
        intro t ht
        have ht' := hp t ht
        exact ⟨ht'.1, by rw [Rat.mul_comm]; exact ht'.2⟩)
      grind
    · grind

end Stieltjes61
#print axioms Stieltjes61.commonSign
#print axioms Stieltjes61.numerator
#print axioms Stieltjes61.weightedSum_pos

#print axioms Stieltjes61.reciprocal_step
#print axioms Stieltjes61.realSum_strict
#print axioms Stieltjes61.unique_zero_in_gap
