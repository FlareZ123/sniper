import Lean
import Std

namespace SparseBandPricing31

-- A band [a,b] has ratio <= 2. A rate quantum rho is charged by
-- its maximal possible cost theta = rho*b.
theorem band_half_width (a b rho theta : Rat)
    (hr : 0 ≤ rho) (hb : b ≤ 2*a) (hth : theta = rho*b) :
    2*(rho*(b-a)) ≤ theta := by
  have h := Rat.mul_le_mul_of_nonneg_left hb hr
  have he : 2*(rho*(b-a)) = 2*(rho*b)-rho*(2*a) := by grind
  grind

theorem band_error (a b rho theta rounding padding : Rat)
    (hr : 0 ≤ rho) (hb : b ≤ 2*a) (hth : theta = rho*b)
    (hround : rounding ≤ rho*(b-a)) (hpad : padding ≤ rho*b) :
    2*(rounding+padding) ≤ 3*theta := by
  have hw := band_half_width a b rho theta hr hb hth
  grind

-- The rounded-up number of rate quanta obeys d*rho <= R+rho;
-- original mass is at least a*R. No division at zero is needed.
theorem band_count (a b rho theta R M d : Rat)
    (hb : 0 ≤ b) (hR : 0 ≤ R) (hba : b ≤ 2*a)
    (hm : a*R ≤ M) (hth : rho*b = theta)
    (hd : d*rho ≤ R+rho) :
    d*theta ≤ 2*M+theta := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hd hb
  have h2 := Rat.mul_le_mul_of_nonneg_right hba hR
  have he1 : (d*rho)*b = d*theta := by rw [← hth, Rat.mul_assoc]
  have he2 : (R+rho)*b = b*R+theta := by grind
  have he3 : (2*a)*R = 2*(a*R) := by grind
  grind

structure Band where
  count : Rat
  mass : Rat
  rounding : Rat
  padding : Rat

def countSum (xs : List Band) : Rat := (xs.map Band.count).sum
def massSum (xs : List Band) : Rat := (xs.map Band.mass).sum
def errorSum (xs : List Band) : Rat := (xs.map (fun x => x.rounding+x.padding)).sum

theorem count_budget (theta : Rat) (xs : List Band)
    (h : ∀ x ∈ xs, x.count*theta ≤ 2*x.mass+theta) :
    countSum xs * theta ≤ 2*massSum xs + (xs.length : Rat)*theta := by
  induction xs with
  | nil => simp [countSum, massSum, Rat.zero_mul, Rat.mul_zero]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [countSum, massSum, List.map_cons, List.sum_cons,
      List.length_cons, Rat.natCast_add, Rat.natCast_ofNat,
      Rat.add_mul, Rat.mul_add, Rat.one_mul] at ht ⊢
    grind

theorem error_budget (theta : Rat) (xs : List Band)
    (h : ∀ x ∈ xs, 2*(x.rounding+x.padding) ≤ 3*theta) :
    2*errorSum xs ≤ 3*(xs.length : Rat)*theta := by
  induction xs with
  | nil => simp [errorSum, Rat.zero_mul, Rat.mul_zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [errorSum, List.map_cons, List.sum_cons,
      List.length_cons, Rat.natCast_add, Rat.natCast_ofNat,
      Rat.add_mul, Rat.mul_add, Rat.mul_one] at ht ⊢
    grind

theorem total_pricing_error (epsilon delta small rounding padding theta L : Rat)
    (hd : 4*delta ≤ epsilon) (hs : 4*small ≤ epsilon)
    (hb : 2*(rounding+padding) ≤ 3*L*theta)
    (hth : 3*L*theta = epsilon) :
    delta+small+rounding+padding ≤ epsilon := by grind

-- Every pattern uses nonnegative counts; a positive mark lower bound
-- converts a total count cutoff into certain coverage at all t thresholds.
theorem weighted_cutoff (xs : List (Rat × Rat)) (e : Rat)
    (h : ∀ x ∈ xs, 0 ≤ x.1 ∧ e ≤ x.2) :
    e*(xs.map Prod.fst).sum ≤ (xs.map (fun x => x.1*x.2)).sum := by
  induction xs with
  | nil => simp [Rat.mul_zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hm := Rat.mul_le_mul_of_nonneg_left hx.2 hx.1
    simp only [List.map_cons, List.sum_cons, Rat.mul_add] at ht ⊢
    grind

theorem all_demand_large_count (xs : List (Rat × Rat)) (e base threshold : Rat)
    (h : ∀ x ∈ xs, 0 ≤ x.1 ∧ e ≤ x.2)
    (hc : 1 ≤ e*(xs.map Prod.fst).sum) (hb : 0 ≤ base) (ht : threshold ≤ 1) :
    threshold ≤ base+(xs.map (fun x => x.1*x.2)).sum := by
  have hh := weighted_cutoff xs e h
  grind

-- Concrete parameter selection for t=1, W=2, pmin=3/8, epsilon=1/10.
-- It checks the cutoff, band count and mark budget; no numerical minimax
-- value is asserted. The old 4MB/(epsilon*e) bound needs 4210371 marks.
theorem example_parameters :
    let M : Rat := 5/3
    let B : Rat := 5/8
    let eps : Rat := 1/10
    let delta : Rat := 1/40
    let e : Rat := 9/909440
    let theta : Rat := 1/480
    (2^7 : Rat) ≥ 4*2/eps ∧
    2*e*(M+delta)*7 = (3/8 : Rat)*delta*delta ∧
    B/(2^16 : Rat) ≤ e ∧ e < B/(2^15 : Rat) ∧
    3*16*theta = eps ∧
    (1616-16 : Rat)*theta = 2*M ∧
    (4210370 : Rat) < 4*M*B/(eps*e) ∧
    4*M*B/(eps*e) ≤ 4210371 := by decide +kernel

#print axioms band_half_width
#print axioms band_error
#print axioms band_count
#print axioms count_budget
#print axioms error_budget
#print axioms total_pricing_error
#print axioms weighted_cutoff
#print axioms all_demand_large_count
#print axioms example_parameters

end SparseBandPricing31
