import Std

/-! Scalar inequalities for Agent 22's three-run endpoint extension.
The group-theoretic proof and external addition theorems are in the manuscript. -/

theorem quarter_three (k : Nat) (hk : 13 ≤ k) :
    4 * (3*k-3) < k*k+k+1 := by
  let u := k-13
  have e : k = 13+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem quarter_two (k : Nat) (hk : 13 ≤ k) :
    8*k < k*k+k+1 := by
  let u := k-13
  have e : k = 13+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem quarter_four (k : Nat) (hk : 15 ≤ k) :
    4 * (4*k-4) < k*k+k+1 := by
  let u := k-15
  have e : k = 15+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem ternary_scale (k : Nat) (hk : 13 ≤ k) :
    3*(4*k+1) < k*k+k+1 := by
  let u := k-13
  have e : k = 13+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem no_wrap (k : Nat) (hk : 13 ≤ k) :
    (k+1)*(k+2) < 2*(k*k+k+1) := by
  let u := k-13
  have e : k = 13+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem overlap_one (k r b : Nat) (h : k = r+b) (hb : 1 ≤ b) :
    3*r+(b-1) ≤ 3*k-3 ∧ r+2*(b-1) ≤ 3*k-3 ∧ r ≤ 3*k-3 := by omega

theorem overlap_two (k r b : Nat) (h : k = r+b) (hb : 1 ≤ b) (hk : 13 ≤ k) :
    2*r+2*(b-1) ≤ 3*k-3 ∧ 3*(b-1) ≤ 3*k-3 ∧ 2*r ≤ 3*k-3 := by omega

theorem overlap_four (k r b : Nat) (h : k = r+b) (hb : 1 ≤ b) :
    4*r ≤ 4*k-4 ∧ 4*(b-1) ≤ 4*k-4 := by omega

theorem overlap_four_thirteen (r b : Nat) (h : 13 = r+b) (hb : 2 ≤ b) (hb' : b ≤ 12) :
    4*r ≤ 44 ∧ 4*(b-1) ≤ 44 ∧ 4*44 < 183 := by omega

theorem thirteen_center (x y : Int) (hx : -18 ≤ x ∧ x ≤ 18)
    (hy : -24 ≤ y ∧ y ≤ 24) (hm : (4*x-3*y)%183 = 0) :
    ∃ t : Int, -6 ≤ t ∧ t ≤ 6 ∧ x = 3*t ∧ y = 4*t := by
  obtain ⟨q, hq⟩ := Int.dvd_of_emod_eq_zero hm
  have he : 4*x-3*y = 0 := by omega
  refine ⟨y-x, ?_⟩
  omega

theorem ternary_balance (a b U : Int) (hU : U = a+2*b-max a b+1)
    (h1 : a+b-1 ≤ U) (h2 : 2*b-1 ≤ U) :
    a-b ≤ 2 ∧ b-a ≤ 2 := by omega

theorem ternary_radius (k r b d : Int) (hk : k = r+b)
    (ha : 2*r+1-b ≤ 2) (_hd : 0 ≤ d)
    (hd' : d ≤ 4 - max (2*r+1-b) (b-(2*r+1))) :
    3*r ≤ k+1 ∧ 3*(b-1)+d ≤ 2*(k+1) := by omega

theorem projected_union_odd (a b : Int) (h : a-b ≤ 2 ∧ b-a ≤ 2) :
    3*max a b ≤ a+2*b+4 := by omega

theorem projected_union_even (a b : Int) (h : a-b = 1 ∨ b-a = 1) :
    3*max a (b+1) ≤ a+2*b+4 := by omega

theorem capped_lengths (k a b h : Int) (hk : 13 ≤ k) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hn : a+2*b = 2*k+1) (hh : k+2 ≤ h) (hah : a < h) :
    min h (2*max a b-1) + 2*min h (a+b-1) + min h (2*b-1) > 2*(a+2*b)+1 := by
  omega

#print axioms quarter_three
#print axioms quarter_two
#print axioms quarter_four
#print axioms ternary_scale
#print axioms no_wrap
#print axioms overlap_one
#print axioms overlap_two
#print axioms overlap_four
#print axioms overlap_four_thirteen
#print axioms thirteen_center
#print axioms ternary_balance
#print axioms ternary_radius
#print axioms projected_union_odd
#print axioms projected_union_even
#print axioms capped_lengths
