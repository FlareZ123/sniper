import Std

/-! Finite rational laws on nonnegative integers. The list representation
allows duplicate support points; mass is evaluated by exact finite sums.
The literal events use integer min and integer addition, not a discretized
logarithmic PDE. -/
namespace MinPlus76

abbrev Law := List (Nat × Rat)

def avg (mu : Law) (f : Nat → Rat) : Rat :=
  (mu.map fun (x,w) => w*f x).sum

def total (mu : Law) := avg mu (fun _ => 1)

def ind (b : Bool) : Rat := if b then 1 else 0

def cdf (mu : Law) (k : Nat) : Rat := avg mu (fun x => ind (x <= k))

def pairAvg (mu nu : Law) (f : Nat → Nat → Rat) : Rat :=
  avg mu (fun x => avg nu (f x))

def minCDF (mu : Law) (k : Nat) := pairAvg mu mu (fun x y => ind (min x y <= k))
def sumCDF (mu : Law) (k : Nat) := pairAvg mu mu (fun x y => ind (x+y <= k))
def cross (mu : Law) (k : Nat) :=
  pairAvg mu mu (fun x y => ind ((x <= k) && (y <= k) && !(x+y <= k)))

-- All sums are algebraic; positivity of weights is not needed for identities.
theorem avg_add (mu : Law) (f g : Nat → Rat) :
    avg mu (fun x => f x + g x) = avg mu f + avg mu g := by
  induction mu with
  | nil => simp [avg] <;> grind
  | cons a mu ih =>
    rcases a with ⟨x,w⟩
    simp only [avg, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem avg_sub (mu : Law) (f g : Nat → Rat) :
    avg mu (fun x => f x - g x) = avg mu f - avg mu g := by
  induction mu with
  | nil => simp [avg] <;> grind
  | cons a mu ih =>
    rcases a with ⟨x,w⟩
    simp only [avg, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem avg_scale (mu : Law) (c : Rat) (f : Nat → Rat) :
    avg mu (fun x => c*f x) = c*avg mu f := by
  induction mu with
  | nil => simp [avg] <;> grind
  | cons a mu ih =>
    rcases a with ⟨x,w⟩
    simp only [avg, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem avg_const (mu : Law) (c : Rat) :
    avg mu (fun _ => c) = c*total mu := by
  have h := avg_scale mu c (fun _ => 1)
  simpa [total] using h

theorem avg_congr (mu : Law) (f g : Nat → Rat) (h : ∀ x, f x = g x) :
    avg mu f = avg mu g := by
  congr 1
  funext x
  exact h x

theorem pair_congr (mu nu : Law) (f g : Nat → Nat → Rat)
    (h : ∀ x y, f x y = g x y) : pairAvg mu nu f = pairAvg mu nu g := by
  apply avg_congr
  intro x
  apply avg_congr
  intro y
  exact h x y

theorem pair_add (mu nu : Law) (f g : Nat → Nat → Rat) :
    pairAvg mu nu (fun x y => f x y + g x y) = pairAvg mu nu f + pairAvg mu nu g := by
  unfold pairAvg
  simp only [avg_add]

theorem pair_sub (mu nu : Law) (f g : Nat → Nat → Rat) :
    pairAvg mu nu (fun x y => f x y - g x y) = pairAvg mu nu f - pairAvg mu nu g := by
  unfold pairAvg
  simp only [avg_sub]

theorem pair_product (mu nu : Law) (f g : Nat → Rat) :
    pairAvg mu nu (fun x y => f x * g y) = avg mu f * avg nu g := by
  unfold pairAvg
  simp only [avg_scale]
  have h := avg_scale mu (avg nu g) f
  have h2 : avg mu (fun x => f x * avg nu g) = avg mu (fun x => avg nu g * f x) := by
    apply avg_congr; intro x; grind
  rw [h2,h]
  grind

theorem pair_left (mu nu : Law) (f : Nat → Rat) :
    pairAvg mu nu (fun x _ => f x) = avg mu f * total nu := by
  simpa [total] using pair_product mu nu f (fun _ => 1)

theorem pair_right (mu nu : Law) (f : Nat → Rat) :
    pairAvg mu nu (fun _ y => f y) = total mu * avg nu f := by
  simpa [total] using pair_product mu nu (fun _ => 1) f

theorem literalMinEvent (x y k : Nat) :
    ind (min x y <= k) = ind (x <= k) + ind (y <= k) - ind (x <= k)*ind (y <= k) := by
  by_cases hx : x <= k <;> by_cases hy : y <= k
  all_goals
    have hm : (min x y <= k) ↔ (x <= k ∨ y <= k) := by omega
    simp [ind, hx, hy, hm] <;> grind

theorem literalSumEvent (x y k : Nat) :
    ind (x+y <= k) = ind (x <= k)*ind (y <= k) - ind ((x <= k) && (y <= k) && !(x+y <= k)) := by
  by_cases hx : x <= k <;> by_cases hy : y <= k <;> by_cases hz : x+y <= k
  all_goals try omega
  all_goals simp [ind, hx, hy, hz] <;> grind

theorem literalMinCDF (mu : Law) (k : Nat) (hn : total mu = 1) :
    minCDF mu k = 2*cdf mu k-cdf mu k*cdf mu k := by
  unfold minCDF
  rw [pair_congr mu mu _ _ (fun x y => literalMinEvent x y k), pair_sub, pair_add,
    pair_left, pair_right, pair_product]
  unfold cdf
  rw [hn]
  grind

theorem literalSumCDF (mu : Law) (k : Nat) :
    sumCDF mu k = cdf mu k*cdf mu k-cross mu k := by
  unfold sumCDF
  rw [pair_congr mu mu _ _ (fun x y => literalSumEvent x y k), pair_sub, pair_product]
  rfl

-- At activity R, a unary copy with probability 1-R, addition with R*p,
-- or min with R*(1-p), independent of the two input samples.
def stepCDF (mu : Law) (k : Nat) (R p : Rat) : Rat :=
  (1-R)*cdf mu k + R*(1-p)*minCDF mu k + R*p*sumCDF mu k

theorem exactCDFRecursion (mu : Law) (k : Nat) (R p : Rat) (hn : total mu = 1) :
    stepCDF mu k R p = cdf mu k + R*(1-2*p)*cdf mu k*(1-cdf mu k) - R*p*cross mu k := by
  unfold stepCDF
  rw [literalMinCDF mu k hn, literalSumCDF]
  grind

-- On the nonnegative integer domain addition yields zero iff both are zero.
theorem zeroSumEvent (x y : Nat) : ind (x+y <= 0) = ind (x <= 0)*ind (y <= 0) := by
  by_cases hx : x <= 0 <;> by_cases hy : y <= 0
  all_goals
    have h : (x+y <= 0) ↔ (x <= 0 ∧ y <= 0) := by omega
    simp [ind, hx, hy, h]

theorem zeroSumCDF (mu : Law) : sumCDF mu 0 = cdf mu 0*cdf mu 0 := by
  unfold sumCDF
  rw [pair_congr mu mu _ _ zeroSumEvent, pair_product]
  rfl

theorem exactPositivityRecursion (mu : Law) (p : Rat) (hn : total mu = 1) :
    1-stepCDF mu 0 1 p = (1-cdf mu 0) - (1-2*p)*(1-cdf mu 0)*cdf mu 0 := by
  unfold stepCDF
  rw [literalMinCDF mu 0 hn, zeroSumCDF]
  grind

-- Both-positive probability r^2 and exactly-one-positive surviving
-- probability 2p*r*(1-r) add to the positivity probability. Thus the
-- conditional binary weight times the new mass is r^2.
theorem conditionalMixtureMass (r p : Rat) :
    r*r + 2*p*r*(1-r) = r - (1-2*p)*r*(1-r) := by grind

-- Separated time/space profile, after clearing denominators. The parameters
-- represent tau' = 1-b*tau and a*(C_b')^2 = C_b*(1-b*C_b).
theorem separatedSignedPDE (b C tau tauPrime H : Rat)
    (ht : tauPrime = 1-b*tau) (hH : H = C*(1-b*C)) :
    b*C*(tau-C)-H = -tauPrime*C := by grind

-- Exact scalar transport of the critical stationary defect. m is the
-- derivative of phi_b, analytic identity C_b*(1-b*C_b)=m^2*C.
theorem transportedDefect (C A D Db m : Rat) (hA : A = m*m*C) :
    A-Db/2 = m*m*(C-D/2)+(m*m*D-Db)/2 := by grind

theorem reactionVariance (b G E2 : Rat) :
    b*G*(1-G) - b*(G-E2) = b*(E2-G*G) := by grind

-- The clipped corner numerator: if the new mass scale is tau+delta,
-- the target survival at x with C_b=tau+theta is (delta-theta)/(tau+delta).
theorem cornerNumerator (tau delta theta : Rat) :
    (tau+delta)-(tau+theta) = delta-theta := by grind

-- Third-degree optimization used for the moving-front strip error.
theorem cubicFront (c x : Rat) (hc : 0 <= c) (hx : 0 <= x) :
    27*(-x*x*x+c*x*x) <= 4*c*c*c := by
  have hsq : 0 <= (3*x-2*c)*(3*x-2*c) := by
    by_cases h : 0 <= 3*x-2*c
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(3*x-2*c) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h := Rat.mul_nonneg hsq (show 0 <= 3*x+c by grind)
  grind

#print axioms literalMinEvent
#print axioms literalSumEvent
#print axioms literalMinCDF
#print axioms literalSumCDF
#print axioms exactCDFRecursion
#print axioms exactPositivityRecursion
#print axioms conditionalMixtureMass
#print axioms separatedSignedPDE
#print axioms transportedDefect
#print axioms reactionVariance
#print axioms cornerNumerator
#print axioms cubicFront
end MinPlus76
