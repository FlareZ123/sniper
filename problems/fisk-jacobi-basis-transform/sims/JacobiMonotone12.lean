import Std
namespace JacobiMonotone12

-- Algebra behind the Cauchy Wronskian Vandermonde and its confluent limit.
theorem cauchy_difference (u v w : Rat) :
    w * (1-u*v) - v * (1-u*w) = w-v := by grind

theorem cauchy_difference_pos (u v w : Rat) (h : v<w) :
    0 < w * (1-u*v) - v * (1-u*w) := by
  rw [cauchy_difference]
  grind

-- All coefficient factors in a row of the Wronskian are positive.
def rise (e : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise e n * (e+(n : Rat))

theorem rise_pos (e : Rat) (he : 0<e) (n : Nat) : 0<rise e n := by
  induction n with
  | zero => exact (by decide : (0 : Rat) < 1)
  | succ n ih =>
    rw [rise]
    have hn : (0 : Rat) ≤ (n : Rat) := by exact Rat.natCast_nonneg
    have hp : 0<e+(n : Rat) := by grind
    exact Rat.mul_pos ih hp

-- In the unnormalized nonnegative-integer parameter case the
-- consecutive leading-coefficient ratio is at most 1.
theorem leading_ratio_gap (n s : Int) :
    (2*n+s)*(2*n+s-1)-2*n*(n+s) =
      2*n*(n-1)+s*(2*n+s-1) := by grind

theorem leading_ratio_le_one_cross (n s : Int) (hn : 1≤n) (hs : 0≤s) :
    2*n*(n+s) ≤ (2*n+s)*(2*n+s-1) := by
  have h1 : 0≤2*n*(n-1) := by
    have ha : 0≤2*n := by omega
    have hb : 0≤n-1 := by omega
    exact Int.mul_nonneg ha hb
  have h2 : 0≤s*(2*n+s-1) := by
    have hc : 0≤2*n+s-1 := by omega
    exact Int.mul_nonneg hs hc
  have h := leading_ratio_gap n s
  omega

theorem leading_ratio_pos_cross (n s : Int) (hn : 1≤n) (hs : 0≤s) :
    0 < 2*n*(n+s) ∧ 0 < (2*n+s)*(2*n+s-1) := by
  constructor
  · exact Int.mul_pos (by omega) (by omega)
  · exact Int.mul_pos (by omega) (by omega)

-- If each ordered output root is nondecreasing and the total
-- displacement is C, every individual displacement lies in [0,C].
theorem displacement_bound (d : List Rat) (hn : ∀ x ∈ d, 0≤x) :
    ∀ x ∈ d, 0≤x ∧ x≤d.sum := by
  have hsum : ∀ l : List Rat, (∀ x ∈ l, 0≤x) → 0≤l.sum := by
    intro l h
    induction l with
    | nil => simp
    | cons a t ih =>
      have ha := h a (by simp)
      have ht := ih (by intro x hx; exact h x (by simp [hx]))
      simp only [List.sum_cons]
      grind
  intro x hx
  constructor
  · exact hn x hx
  · induction d with
    | nil => simp at hx
    | cons a t ih =>
      have ha := hn a (by simp)
      have ht : ∀ y ∈ t, 0≤y := by intro y hy; exact hn y (by simp [hy])
      simp only [List.mem_cons] at hx
      simp only [List.sum_cons]
      rcases hx with rfl | hx
      · have hh := hsum t ht
        grind
      · have hh := ih ht hx
        grind

-- Gamma-weighted family: t=n-1, c>0, m=(a-c)+(b-c)>=0.
-- For t>=1 the difference between denominator and numerator is strict.
theorem gamma_ratio_gap (t c m : Rat) :
    (2*(t+c)+m)*(2*(t+c)+m-1)-2*(t+c)*(t+2*c+m-1) =
      2*(t+c)*t+m*(2*(t+c)+m-1) := by grind

theorem gamma_ratio_strict_cross (t c m : Rat)
    (ht : 1≤t) (hc : 0<c) (hm : 0≤m) :
    2*(t+c)*(t+2*c+m-1) < (2*(t+c)+m)*(2*(t+c)+m-1) := by
  have h1 : 0<2*(t+c) := by grind
  have h2 : 0<t := by grind
  have h3 := Rat.mul_pos h1 h2
  have h4 : 0≤2*(t+c)+m-1 := by grind
  have h5 := Rat.mul_nonneg hm h4
  have h := gamma_ratio_gap t c m
  grind

theorem gamma_ratio_positive_cross (t c m : Rat)
    (ht : 1≤t) (hc : 0<c) (hm : 0≤m) :
    0 < 2*(t+c)*(t+2*c+m-1) ∧
      0 < (2*(t+c)+m)*(2*(t+c)+m-1) := by
  constructor
  · exact Rat.mul_pos (by grind) (by grind)
  · exact Rat.mul_pos (by grind) (by grind)

theorem gamma_degree_one (c m : Rat) (hc : 0<c) (hm : 0≤m) :
    0<2*c ∧ 2*c≤2*c+m := by grind

-- At zero, E+j multiplies the first nonzero coefficient at m by m+j.
theorem euler_zero_multiplier (j : Rat) (m : Nat) (hj : 0<j) :
    0<(m : Rat)+j := by
  have hm : (0 : Rat) ≤ (m : Rat) := Rat.natCast_nonneg
  grind

#print axioms cauchy_difference
#print axioms cauchy_difference_pos
#print axioms rise_pos
#print axioms leading_ratio_gap
#print axioms leading_ratio_le_one_cross
#print axioms leading_ratio_pos_cross
#print axioms displacement_bound
#print axioms gamma_ratio_gap
#print axioms gamma_ratio_strict_cross
#print axioms gamma_ratio_positive_cross
#print axioms gamma_degree_one
#print axioms euler_zero_multiplier
end JacobiMonotone12
