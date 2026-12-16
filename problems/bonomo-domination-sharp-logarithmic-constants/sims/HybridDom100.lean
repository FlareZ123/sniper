import Std

namespace HybridDom100

-- Use the self Bernoulli bit with unit weight, and the extra
-- self coefficient only on the deterministic floor.  This loses
-- at most (w-1) units, independently of the size of the floor.
theorem fractionalSelfLoss (w a d b : Rat)
    (hw : 1 <= w) (hfrac : a <= d+1) :
    w*a+b-(w-1) <= a+b+(w-1)*d := by
  have h := Rat.mul_nonneg (show 0 <= w-1 by grind) (show 0 <= d+1-a by grind)
  grind

theorem proxyDominated (w d f b : Rat)
    (hw : 1 <= w) (hf : d <= f) :
    f+b+(w-1)*d <= w*f+b := by
  have h := Rat.mul_nonneg (show 0 <= w-1 by grind) (show 0 <= f-d by grind)
  grind

-- Cross-multiplied version of the mean bound, avoiding division.
-- Here a is the scaled self label, b the scaled neighbour mass,
-- and d the floor of a. A=k+s is the desired mean.
theorem meanBound (k t a b d lam s : Rat)
    (htk : t <= k) (hfrac : a <= d+1)
    (hrow : k*t*lam <= k*a+t*b)
    (hscale : t*k*lam = t*(k+s)+(k-t)) :
    t*(k+s) <= t*(a+b)+(k-t)*d := by
  have h := Rat.mul_nonneg (show 0 <= k-t by grind) (show 0 <= d+1-a by grind)
  grind

theorem failureProxy (k t d f b : Rat)
    (htk : t <= k) (hf : d <= f)
    (hfail : k*f+t*b < k*t) :
    t*(f+b)+(k-t)*d < k*t := by
  have h := Rat.mul_nonneg (show 0 <= k-t by grind) (show 0 <= f-d by grind)
  grind

-- A smaller rational offset than 2h+ceil(sqrt(2kh)) is also valid:
-- s=h+ceil(sqrt(h^2+2kh)), by solving the quadratic exactly.
theorem exactChernoffOffset (k h r : Rat)
    (hr : h*h+2*k*h <= r*r) :
    2*h*(k+h+r) <= (h+r)*(h+r) := by
  grind

-- Relative to A28's k-t unweighted deficit, the new loss is
-- (k-t)/t. Strict improvement if t>1 and k>t.
theorem lossImprovement (k t : Rat) (ht : 1 <= t) (htk : t <= k) :
    k-t <= t*(k-t) := by
  have h := Rat.mul_nonneg (show 0 <= t-1 by grind) (show 0 <= k-t by grind)
  grind

theorem strictLossImprovement (k t : Rat) (ht : 1 < t) (htk : t < k) :
    k-t < t*(k-t) := by
  have h := Rat.mul_pos (show 0 < t-1 by grind) (show 0 < k-t by grind)
  grind

-- A complete graph K_k has integer optimum exactly k: a zero
-- label forces total weight >= k; with all positive labels the
-- weight is at least the vertex count.  This local theorem is
-- stated without any graph-library dependency.
theorem zeroLabelForcesWeight (k t total : Nat) (ht : 0 < t)
    (hrow : k*t <= t*total) : k <= total := by
  exact Nat.le_of_mul_le_mul_left (by simpa [Nat.mul_comm] using hrow) ht

theorem allPositiveForcesWeight (xs : List Nat) (hpos : ∀ x ∈ xs, 1 <= x) :
    xs.length <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hpos x (by simp)
    have htail := ih (by intro y hy; exact hpos y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons]
    omega

-- Literal complete-graph feasibility and sum of all row inequalities.
theorem cliqueIntegralLower (k t : Nat) (xs : List Nat)
    (ht : 0 < t) (hlen : xs.length = k)
    (rows : ∀ a ∈ xs, k*t <= k*a+t*(xs.sum-a)) : k <= xs.sum := by
  by_cases hz : 0 ∈ xs
  · have h := rows 0 hz
    simp at h
    exact zeroLabelForcesWeight k t xs.sum ht h
  · have hpos : ∀ x ∈ xs, 1 <= x := by
      intro x hx
      cases x with
      | zero => exact False.elim (hz hx)
      | succ y => omega
    have h := allPositiveForcesWeight xs hpos
    omega

-- The auxiliary total W is fixed during the list induction.
theorem sumRows (k t W : Rat) (xs : List Rat)
    (rows : ∀ a ∈ xs, k*t <= k*a+t*(W-a)) :
    (xs.length : Rat)*k*t <= (k-t)*xs.sum+t*(xs.length : Rat)*W := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx := rows x (by simp)
    have htail := ih (by intro a ha; exact rows a (by simp [ha]))
    simp only [List.length_cons, List.sum_cons, Rat.natCast_add, Rat.natCast_ofNat]
    grind

theorem completeLPLower (k t : Rat) (xs : List Rat)
    (hlen : (xs.length : Rat) = k)
    (rows : ∀ a ∈ xs, k*t <= k*a+t*(xs.sum-a)) :
    k*k*t <= (k+t*(k-1))*xs.sum := by
  have h := sumRows k t xs.sum xs rows
  grind

theorem uniformRow (k t x : Rat)
    (hx : (k+t*(k-1))*x = k*t) :
    k*x+t*((k-1)*x) = k*t := by grind

-- Exact gap in multiplicative form: if z is the uniform LP
-- coordinate, and g is the leading factor, then g*z = 1.
theorem cliqueGap (k t z g : Rat)
    (hk : 0 < k) (ht : 0 < t)
    (hz : (k+t*(k-1))*z = k*t)
    (hg : k*t*g = k+t*(k-1)) : g*z = 1 := by
  have hp := Rat.mul_pos hk ht
  have hh : (k*t)*(g*z) = (k*t)*1 := by grind
  have h1 : (k*t)*(g*z) <= (k*t)*1 := by rw [hh]; exact Rat.le_refl
  have h2 : (k*t)*1 <= (k*t)*(g*z) := by rw [hh]; exact Rat.le_refl
  exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h1 hp) (Rat.le_of_mul_le_mul_left h2 hp)

#print axioms fractionalSelfLoss
#print axioms proxyDominated
#print axioms meanBound
#print axioms failureProxy
#print axioms exactChernoffOffset
#print axioms lossImprovement
#print axioms strictLossImprovement
#print axioms zeroLabelForcesWeight
#print axioms allPositiveForcesWeight
#print axioms cliqueIntegralLower
#print axioms sumRows
#print axioms completeLPLower
#print axioms uniformRow
#print axioms cliqueGap

end HybridDom100
