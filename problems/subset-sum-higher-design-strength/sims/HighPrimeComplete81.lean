import Std
import Std.Tactic

-- Arithmetic kernels for the high-prime raw triangle theorem.
-- Group decomposition, character orthogonality and raw counting remain analytic.

private theorem inside_gap_upper (k d l j j' : Int)
    (hd : d < k) (hl : 1 <= l)
    (hj : 0 <= j) (hj' : 0 <= j') (hjd : j < d) (hj'd : j' < d)
    (hk : k = j+j'+(l-1)*d) : l*(j-j') < k := by
  by_cases h : l = 1
  · subst l
    simp at hk ⊢
    omega
  · have hlt : j-j' < d := by omega
    have hmul := Int.mul_lt_mul_of_pos_left hlt (show 0 < l-1 by omega)
    have heq : l*(j-j') = (l-1)*(j-j')+(j-j') := by
      simp [Int.sub_mul]
    omega

theorem inside_gap_two_sided (k d l j j' : Int)
    (hd : d < k) (hl : 1 <= l)
    (hj : 0 <= j) (hj' : 0 <= j') (hjd : j < d) (hj'd : j' < d)
    (hk : k = j+j'+(l-1)*d) :
    -k < l*(j-j') ∧ l*(j-j') < k := by
  have h := inside_gap_upper k d l j j' hd hl hj hj' hjd hj'd hk
  have h' := inside_gap_upper k d l j' j hd hl hj' hj hj'd hjd (by omega)
  have heq : l*(j'-j) = -(l*(j-j')) := by simp [Int.mul_sub]; omega
  omega

theorem small_multiple_zero (k x z : Int) (hk : 0 < k)
    (h : k*x = z) (hlo : -k < z) (hhi : z < k) : x = 0 := by
  by_cases hpos : 1 <= x
  · have hm := Int.mul_le_mul_of_nonneg_left hpos (show 0 <= k by omega)
    simp at hm
    omega
  · by_cases hneg : x <= -1
    · have hm := Int.mul_le_mul_of_nonneg_left hneg (show 0 <= k by omega)
      simp at hm
      omega
    · omega

theorem inside_incomplete_parity_conflict (k d l j j' c : Int)
    (hd : d < k) (hl : 1 <= l)
    (hj : 0 <= j) (hj' : 0 <= j') (hjd : j < d) (hj'd : j' < d)
    (hk : k = j+j'+(l-1)*d) (hke : k % 2 = 0) (hdo : d % 2 = 1)
    (hcount : k*(2*c-l)=l*(j-j')) : False := by
  obtain ⟨hlo,hhi⟩ := inside_gap_two_sided k d l j j' hd hl hj hj' hjd hj'd hk
  have hx := small_multiple_zero k (2*c-l) (l*(j-j')) (by omega) hcount hlo hhi
  have hz : l*(j-j') = 0 := by rw [← hcount, hx]; simp
  have hdiff : j-j' = 0 := by
    rcases Int.mul_eq_zero.mp hz with h | h
    · omega
    · exact h
  have hlodd : (l-1) % 2 = 1 := by omega
  have hp : ((l-1)*d) % 2 = 1 := by
    rw [Int.mul_emod, hlodd, hdo]
    decide
  have hsum : (j+j'+(l-1)*d) % 2 = 1 := by
    rw [Int.add_emod (j+j') ((l-1)*d), hp]
    omega
  rw [← hk] at hsum
  omega

-- Row counts may differ at their endpoints by at most one residue class.
-- This is the exact numerical form used for the coupled quotient rows.
theorem quotient_row_count_bound (d e l l' c c' : Int)
    (hd : 3 <= d) (he : 3 <= e) (hgap : l-l' <= e-2)
    (hupper : d*c <= l+d-1) (hlower : l'-(d-1) <= d*c') :
    c-c' <= (e+2)/3 := by
  let b := (e+2)/3
  change c-c' <= b
  by_cases hn : c-c' <= b
  · exact hn
  · have hb : 1 <= b := by dsimp [b]; omega
    have hb3 : e-3 <= 3*(b-1) := by dsimp [b]; omega
    have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 <= b-1 by omega)
    have hm := Int.mul_le_mul_of_nonneg_left (show b+1 <= c-c' by omega) (show 0 <= d by omega)
    have h1 : d*(b+1) = d*(b-1)+2*d := by simp [Int.mul_add, Int.mul_sub]; omega
    have h2 : d*(c-c')=d*c-d*c' := by simp [Int.mul_sub]
    omega

-- Combining the number of coupled rows with the per-row estimate.
theorem quotient_product_bound (k e a b : Nat)
    (ha : e*a <= 2*k) (hb : 2*b <= e) : a*b <= k := by
  have h := Nat.mul_le_mul_left a hb
  have h1 : a*(2*b)=2*(a*b) := by ac_rfl
  have h2 : a*e=e*a := Nat.mul_comm a e
  omega

theorem ceil_thirds_bound (e : Nat) (he : 3 <= e) :
    2*((e+2)/3) <= e := by omega

theorem ceil_rows_bound (k e : Nat) (he : 0 < e) (hek : e <= k) :
    e*((k+e-1)/e) <= 2*k := by
  have h := Nat.div_add_mod (k+e-1) e
  omega

theorem quotient_total_ceiling_bound (k e : Nat) (he : 3 <= e) (hek : e <= k) :
    ((k+e-1)/e)*((e+2)/3) <= k :=
  quotient_product_bound k e _ _ (ceil_rows_bound k e (by omega) hek) (ceil_thirds_bound e he)

theorem close_divisible_totals_equal (p k x y : Int)
    (hpk : k < p) (hkn : 0 <= k)
    (hlo : -k <= p*x-p*y) (hhi : p*x-p*y <= k) : x=y := by
  have heq : p*(x-y)=p*x-p*y := Int.mul_sub p x y
  have hz := small_multiple_zero p (x-y) (p*x-p*y) (by omega) heq (by omega) (by omega)
  omega

theorem opposite_row_order (k e a : Nat) (he : 3 <= e) :
    k+1-((e-1)+a*e) <= k+1-(1+a*e) := by omega

theorem opposite_first_row_strict (k e : Nat) (he : 3 <= e) (hek : e <= k) :
    k+1-(e-1) < k := by omega

theorem midpoint_endpoint_smaller (l d : Nat) (hl : 0 < l) (hd : 3 <= d) :
    l/d < l := Nat.div_lt_self hl (by omega)

#print axioms inside_gap_two_sided
#print axioms small_multiple_zero
#print axioms inside_incomplete_parity_conflict
#print axioms quotient_row_count_bound
#print axioms quotient_product_bound
#print axioms ceil_thirds_bound
#print axioms ceil_rows_bound
#print axioms quotient_total_ceiling_bound
#print axioms close_divisible_totals_equal
#print axioms opposite_row_order
#print axioms opposite_first_row_strict
#print axioms midpoint_endpoint_smaller
