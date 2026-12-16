import Std

/-! Finite algebra for the local-to-global graphon argument.
The graphon manuscript supplies the identification with homomorphism sums,
convexity of root polynomials and the ordinary real polynomial derivative.
-/
namespace LocalStepCore1

abbrev AffineFactor := Rat × Rat

def evalProd : List AffineFactor → Rat → Rat
  | [], _ => 1
  | (a,b) :: xs, t => (a + b*t) * evalProd xs t

def constant : List AffineFactor → Rat
  | [] => 1
  | (a,_) :: xs => a * constant xs

def linear : List AffineFactor → Rat
  | [] => 0
  | (a,b) :: xs => b * constant xs + a * linear xs

def remainder : List AffineFactor → Rat → Rat
  | [], _ => 0
  | (a,b) :: xs, t => b * linear xs + (a+b*t) * remainder xs t

-- Exact product expansion, valid for arbitrary finite length and rational
-- signed base and slope factors.  The first derivative is linear xs.
theorem affine_product_expansion (xs : List AffineFactor) (t : Rat) :
    evalProd xs t = constant xs + t * linear xs + t*t * remainder xs t := by
  induction xs with
  | nil => simp [evalProd, constant, linear, remainder] <;> grind
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [evalProd, constant, linear, remainder, ih]
    grind

-- The root terms are precisely the individual product-rule terms: one
-- chosen factor contributes its slope and every other contributes its base.
def rootTerms : List AffineFactor → List Rat
  | [] => []
  | (a,b) :: xs => b * constant xs :: (rootTerms xs).map (a * ·)

def sum : List Rat → Rat
  | [] => 0
  | x :: xs => x + sum xs

theorem sum_map_mul (a : Rat) (xs : List Rat) :
    sum (xs.map (a * ·)) = a * sum xs := by
  induction xs with
  | nil => simp [sum] <;> grind
  | cons x xs ih => simp only [List.map_cons, sum, ih] <;> grind

theorem linear_eq_root_terms (xs : List AffineFactor) :
    linear xs = sum (rootTerms xs) := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [linear, rootTerms, sum, sum_map_mul, ih]

-- A finite nonnegative combination of affine product terms, e.g. one for
-- each vertex assignment, has the sum of those root coefficients.
abbrev Term := Rat × List AffineFactor

def evalTerms : List Term → Rat → Rat
  | [], _ => 0
  | (w,xs) :: ts, t => w * evalProd xs t + evalTerms ts t

def constTerms : List Term → Rat
  | [] => 0
  | (w,xs) :: ts => w * constant xs + constTerms ts

def rootCoefficient : List Term → Rat
  | [] => 0
  | (w,xs) :: ts => w * sum (rootTerms xs) + rootCoefficient ts

def remTerms : List Term → Rat → Rat
  | [], _ => 0
  | (w,xs) :: ts, t => w * remainder xs t + remTerms ts t

theorem finite_weight_polynomial_root_expansion (ts : List Term) (t : Rat) :
    evalTerms ts t = constTerms ts + t * rootCoefficient ts + t*t * remTerms ts t := by
  induction ts with
  | nil => simp [evalTerms, constTerms, rootCoefficient, remTerms] <;> grind
  | cons p ts ih =>
    rcases p with ⟨w,xs⟩
    simp only [evalTerms, constTerms, rootCoefficient, remTerms, ih,
      affine_product_expansion, linear_eq_root_terms]
    grind

-- Rational weighted Jensen gap: this is the sign of the path derivative
-- after grouping root evaluations by coarse cell.
def totalWeight : List (Rat × Rat) → Rat
  | [] => 0
  | (w,_) :: xs => w + totalWeight xs

def weightedSum : List (Rat × Rat) → Rat
  | [] => 0
  | (w,x) :: xs => w*x + weightedSum xs

def localSlope : List (Rat × Rat) → Rat → Rat
  | [], _ => 0
  | (w,x) :: xs, c => w*(c-x) + localSlope xs c

theorem coarse_root_slope (xs : List (Rat × Rat)) (c : Rat) :
    localSlope xs c = totalWeight xs*c - weightedSum xs := by
  induction xs with
  | nil => simp [localSlope, totalWeight, weightedSum] <;> grind
  | cons p xs ih =>
    rcases p with ⟨w,x⟩
    simp only [localSlope, totalWeight, weightedSum, ih]
    grind

theorem coarse_root_slope_nonpositive (xs : List (Rat × Rat)) (c : Rat)
    (h : totalWeight xs*c ≤ weightedSum xs) : localSlope xs c ≤ 0 := by
  rw [coarse_root_slope]
  grind

-- Rare-cell and small-amplitude extraction: a uniformly bounded quadratic
-- remainder cannot conceal a negative linear coefficient at all small scales.
theorem leading_nonnegative (c M radius : Rat) (hM : 0 ≤ M) (hR : 0 < radius)
    (h : ∀ d : Rat, 0 < d → d < radius →
      ∃ r : Rat, r ≤ M ∧ 0 ≤ d*c+d*d*r) : 0 ≤ c := by
  apply Rat.not_lt.mp
  intro hc
  let D := 1+radius*M-c
  have hRM : 0 ≤ radius*M := Rat.mul_nonneg (Rat.le_of_lt hR) hM
  have hD : 0 < D := by dsimp [D]; grind
  have hDM : radius*M < D := by dsimp [D]; grind
  have hn : 0 < -c := by grind
  let d := (-c)*radius/D
  have hd : 0 < d := (Rat.lt_div_iff hD).mpr (by
    have hp := Rat.mul_pos hn hR
    grind)
  have hdD : d*D = (-c)*radius := Rat.div_mul_cancel (by grind)
  have hdr : d < radius := (Rat.div_lt_iff hD).mpr (by
    have hdc : -c < D := by dsimp [D]; grind
    have hh := Rat.mul_lt_mul_of_pos_right hdc hR
    grind)
  have hdM : d*M < -c := by
    have hmul := Rat.mul_lt_mul_of_pos_left hDM hd
    have hh : (d*M)*radius < (-c)*radius := by grind
    exact Rat.lt_of_mul_lt_mul_right hh (Rat.le_of_lt hR)
  obtain ⟨r, hr, hnon⟩ := h d hd hdr
  have hcancel : (0 : Rat) ≤ c+d*r := by
    apply Rat.le_of_mul_le_mul_left (c := d) _ hd
    grind
  have hbound := Rat.mul_le_mul_of_nonneg_left hr (Rat.le_of_lt hd)
  grind

-- A second-order term plus bounded cubic remainder is reduced to the
-- preceding lemma by cancellation of the positive amplitude factor.
theorem quadratic_leading_nonnegative (c M radius : Rat) (hM : 0 ≤ M) (hR : 0 < radius)
    (h : ∀ d : Rat, 0 < d → d < radius →
      ∃ r : Rat, r ≤ M ∧ 0 ≤ d*d*c+d*d*d*r) : 0 ≤ c := by
  apply leading_nonnegative c M radius hM hR
  intro d hd hdr
  obtain ⟨r, hr, hp⟩ := h d hd hdr
  refine ⟨r, hr, ?_⟩
  apply Rat.le_of_mul_le_mul_left (c := d) _ hd
  grind

-- Lower Bernoulli bound for the probability that none of k other
-- independent vertex samples hits a rare cell.
theorem one_sub_pow_bound (d : Rat) (k : Nat) (hd : 0 ≤ d) (hd1 : d ≤ 1) :
    1-(k:Rat)*d ≤ (1-d)^k := by
  induction k with
  | zero => simp [Rat.pow_zero] <;> grind
  | succ k ih =>
    rw [Rat.pow_succ]
    have hp : 0 ≤ 1-d := by grind
    have hb := Rat.mul_le_mul_of_nonneg_right ih hp
    have hn : 0 ≤ (k:Rat)*d*d := Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg hd) hd
    rw [show (k+1 : Nat) = k+1 by rfl, Rat.natCast_add]
    grind

-- The delta*(1-delta)^k coefficient is the contribution of exactly
-- one rare vertex.  All assignments with at least two rare vertices
-- enter a bounded O(delta^2) remainder.  This conclusion is independent
-- of how the permitted perturbation radius depends on delta.
theorem rare_cell_coefficient_nonnegative (c M radius : Rat) (k : Nat)
    (hM : 0 ≤ M) (hR : 0 < radius)
    (h : ∀ d : Rat, 0 < d → d < radius →
       ∃ r : Rat, r ≤ M ∧ 0 ≤ d*(1-d)^k*c+d*d*r) : 0 ≤ c := by
  apply Rat.not_lt.mp
  intro hc
  have hk : 0 ≤ (k:Rat) := Rat.natCast_nonneg
  let B : Rat := 2*((k:Rat)+1)
  have hB : 0 < B := by dsimp [B]; grind
  let D := 1+radius*B
  have hD : 0 < D := by
    have hp := Rat.mul_pos hR hB
    dsimp [D]; grind
  let ρ := radius/D
  have hρ : 0 < ρ := (Rat.lt_div_iff hD).mpr (by grind)
  have hρD : ρ*D = radius := Rat.div_mul_cancel (by grind)
  have hρr : ρ < radius := (Rat.div_lt_iff hD).mpr (by
    have hp := Rat.mul_pos hR hB
    have h1 : 1 < D := by dsimp [D]; grind
    have h2 := Rat.mul_lt_mul_of_pos_left h1 hR
    grind)
  have hρB : ρ*B < 1 := by
    have h1 : radius*B < D := by dsimp [D]; grind
    have h2 := Rat.mul_lt_mul_of_pos_left h1 hρ
    have h3 : (ρ*B)*radius < 1*radius := by grind
    exact Rat.lt_of_mul_lt_mul_right h3 (Rat.le_of_lt hR)
  have hhalf : 0 ≤ c/2 := by
    apply leading_nonnegative (c/2) M ρ hM hρ
    intro d hd hdρ
    have hδB : d*B < 1 := by
      have hp := Rat.mul_lt_mul_of_pos_right hdρ hB
      grind
    have hd1 : d ≤ 1 := by
      have hB1 : 1 ≤ B := by dsimp [B]; grind
      have hp := Rat.mul_le_mul_of_nonneg_left hB1 (Rat.le_of_lt hd)
      grind
    have hkn : (k:Rat)*d ≤ 1/2 := by
      have hp := Rat.mul_nonneg (Rat.le_of_lt hd) (by decide : (0:Rat) ≤ 2)
      dsimp [B] at hδB
      grind
    have hpow := one_sub_pow_bound d k (Rat.le_of_lt hd) hd1
    have hh : (1/2 : Rat) ≤ (1-d)^k := by grind
    have hc' : 0 ≤ -c := by grind
    have hcprod := Rat.mul_le_mul_of_nonneg_right hh hc'
    have hcprod' : (1-d)^k*c ≤ c/2 := by grind
    obtain ⟨r, hr, hpos⟩ := h d hd (by grind)
    have hm := Rat.mul_le_mul_of_nonneg_left hcprod' (Rat.le_of_lt hd)
    exact ⟨r, hr, by grind⟩
  grind

#print axioms affine_product_expansion
#print axioms linear_eq_root_terms
#print axioms finite_weight_polynomial_root_expansion
#print axioms coarse_root_slope_nonpositive
#print axioms leading_nonnegative
#print axioms quadratic_leading_nonnegative
#print axioms one_sub_pow_bound
#print axioms rare_cell_coefficient_nonnegative
end LocalStepCore1
