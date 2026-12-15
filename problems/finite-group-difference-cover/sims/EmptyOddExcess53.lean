import Std

set_option warningAsError true

namespace EmptyOddExcess53

-- The switching inequality applies to actual representation multiplicity 2j+1,
-- when the excess is twice a nonnegative function of total mass 16.
theorem peak_le_two (j : Nat) (h : j + j * (2*j+1) ≤ 16) : j ≤ 2 := by
  by_cases hn : j ≤ 2
  · exact hn
  · have hj : 3 ≤ j := by omega
    have h7 : 7 ≤ 2*j+1 := by omega
    have hm : 3*7 ≤ j*(2*j+1) := Nat.mul_le_mul hj h7
    omega

-- Dependence of two binary linear forms whose product is linear.
-- The values at h1, h2, h1+h2 would be 0,0,1 for independent forms.
theorem independent_product_not_linear (x y z : Nat)
    (hx : x % 2 = 0) (hy : y % 2 = 0)
    (hlin : z % 2 = (x+y) % 2) (hprod : z % 2 = 1) : False := by omega

-- The rank-four common-point configuration has base negative weights 4,4,6.
-- The mass-four residual has disjoint sign-cell weights a,b,c,d.
-- Its negative weight on each of two dual basis characters is 0 mod 4;
-- that on their sum must be 2 mod 4, which is impossible.
theorem four_point_residual_impossible (a b c d : Nat)
    (hm : a+b+c+d = 4) (h1 : (4+b+d)%4 = 0)
    (h2 : (4+c+d)%4 = 0) (h12 : (6+b+c)%4 = 0) : False := by omega

-- A mass-four residual is supported on just one quotient coset if all
-- its negative character weights are divisible by 4 (separation bridge in prose).
theorem no_nontrivial_split (n : Nat) (hlo : 0 < n) (hhi : n < 4)
    (hmod : n % 4 = 0) : False := by omega

-- Nonzero 4-divisible Fourier factors with product 32 or 16.
theorem product_two (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hp : a*b = 2) : (a=1 ∧ b=2) ∨ (a=2 ∧ b=1) := by
  have ha2 : a ≤ 2 := by
    have := Nat.mul_le_mul_left a (show 1 ≤ b by omega)
    omega
  have hb2 : b ≤ 2 := by
    have := Nat.mul_le_mul_right b (show 1 ≤ a by omega)
    omega
  have h : a=1 ∨ a=2 := by omega
  rcases h with h | h <;> subst a <;> simp_all <;> omega

theorem product_one (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hp : a*b = 1) : a=1 ∧ b=1 := by
  have ha1 : a ≤ 1 := by
    have := Nat.mul_le_mul_left a (show 1 ≤ b by omega)
    omega
  have hb1 : b ≤ 1 := by
    have := Nat.mul_le_mul_right b (show 1 ≤ a by omega)
    omega
  omega

theorem walsh_square_sum_32 (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hp : a*b = 2) : (4*a)^2+(4*b)^2=80 := by
  rcases product_two a b ha hb hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide

theorem walsh_square_sum_16 (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hp : a*b = 1) : (4*a)^2+(4*b)^2=32 := by
  obtain ⟨rfl,rfl⟩ := product_one a b ha hb hp
  decide

-- Quotient Parseval: M times total squared mass is either
-- 80*M+2432 or 56*M+2432, with M>=64.
theorem energy_bound_inside (M e : Nat) (hM : 64 ≤ M)
    (he : M*e=80*M+2432) : e ≤ 118 := by
  by_cases hn : e ≤ 118
  · exact hn
  · have he119 : 119 ≤ e := by omega
    have h : M*119 ≤ M*e := Nat.mul_le_mul_left M he119
    omega

theorem energy_bound_outside (M e : Nat) (hM : 64 ≤ M)
    (he : M*e=56*M+2432) : e ≤ 94 := by
  by_cases hn : e ≤ 94
  · exact hn
  · have he95 : 95 ≤ e := by omega
    have h : M*95 ≤ M*e := Nat.mul_le_mul_left M he95
    omega

-- Generic exact squared-mass lower bounds for natural-number fiber counts.
def mass (xs : List Nat) : Nat := xs.sum
def energy (xs : List Nat) : Nat := (xs.map (fun x => x*x)).sum

theorem square_ge_self (n : Nat) : n ≤ n*n := by
  cases n with
  | zero => simp
  | succ k =>
    have h := Nat.mul_le_mul_left (k+1) (show 1 ≤ k+1 by omega)
    simpa using h

theorem energy_ge_mass (xs : List Nat) : mass xs ≤ energy xs := by
  induction xs with
  | nil => simp [mass, energy]
  | cons x xs ih =>
    simp [mass, energy] at *
    have := square_ge_self x
    omega

theorem peak_cost_outside (x y : Nat) (hx : 5 ≤ x) (hy : 5 ≤ y) :
    x+y+40 ≤ x*x+y*y := by
  have hx1 : x*5 ≤ x*x := Nat.mul_le_mul_left x hx
  have hy1 : y*5 ≤ y*y := Nat.mul_le_mul_left y hy
  omega

theorem peak_cost_inside (x y : Nat) (hx : 5 ≤ x) (hy : 5 ≤ y)
    (hp : 32 ≤ x*y) : x+y+60 ≤ x*x+y*y := by
  by_cases hx5 : x=5
  · subst x
    have hy7 : 7 ≤ y := by omega
    have h := Nat.mul_le_mul_left y hy7
    omega
  · by_cases hy5 : y=5
    · subst y
      have hx7 : 7 ≤ x := by omega
      have h := Nat.mul_le_mul_left x hx7
      omega
    · have hx6 : 6 ≤ x := by omega
      have hy6 : 6 ≤ y := by omega
      have h1 := Nat.mul_le_mul_left x hx6
      have h2 := Nat.mul_le_mul_left y hy6
      omega

-- Two fiber lists begin with the common-point fiber, and have total mass 68.
theorem exclude_outside_fibers (x y : Nat) (xs ys : List Nat)
    (hx : 5 ≤ x) (hy : 5 ≤ y)
    (hm : mass (x::xs) + mass (y::ys) = 68)
    (he : energy (x::xs) + energy (y::ys) ≤ 94) : False := by
  have h1 := energy_ge_mass xs
  have h2 := energy_ge_mass ys
  have h3 := peak_cost_outside x y hx hy
  simp [mass, energy] at *
  omega

theorem exclude_inside_fibers (x y : Nat) (xs ys : List Nat)
    (hx : 5 ≤ x) (hy : 5 ≤ y) (hp : 32 ≤ x*y)
    (hm : mass (x::xs) + mass (y::ys) = 68)
    (he : energy (x::xs) + energy (y::ys) ≤ 118) : False := by
  have h1 := energy_ge_mass xs
  have h2 := energy_ge_mass ys
  have h3 := peak_cost_inside x y hx hy hp
  simp [mass, energy] at *
  omega

-- If the quotient total occupancy g has nonprincipal Walsh magnitudes 12,
-- inversion modulo 3 gives g(q) ≡ 68/M mod 3.  At M=32 this is 1.
theorem occupancy_residue32 (g : Nat) (h : (32*g)%3 = 68%3) : g%3=1 := by omega

theorem normalized_occupancy_mass (m : Nat) (hm : 32+3*m=68) : m=12 := by omega

theorem normalized_occupancy_energy (e : Nat) (he : 32*e=16*32+128) : e=20 := by omega

-- A weight list with all entries at most one has equal mass and energy.
theorem energy_eq_mass_binary (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 1) : energy xs = mass xs := by
  induction xs with
  | nil => simp [energy, mass]
  | cons x xs ih =>
    have hx : x ≤ 1 := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 1 := fun y hy => h y (by simp [hy])
    have he := ih ht
    have hx2 : x*x = x := by
      have hx01 : x=0 ∨ x=1 := by omega
      rcases hx01 with rfl | rfl <;> decide
    simp [energy, mass, hx2] at *
    omega

-- Distinct weights >=2 would create an off-zero autocorrelation >=8,
-- so only a single entry m can exceed 1. Its energy surplus cannot be 8.
theorem single_large_impossible (m : Nat) (xs : List Nat)
    (hbin : ∀ x ∈ xs, x ≤ 1)
    (hm : mass (m::xs)=12) (he : energy (m::xs)=20) : False := by
  have hb := energy_eq_mass_binary xs hbin
  simp [mass, energy] at *
  have hs : m*m = m+8 := by omega
  by_cases h : m ≤ 3
  · have hm4 : m=0 ∨ m=1 ∨ m=2 ∨ m=3 := by omega
    rcases hm4 with rfl | rfl | rfl | rfl <;> omega
  · have hm4 : 4 ≤ m := by omega
    have hmul := Nat.mul_le_mul_left m hm4
    omega

theorem two_large_pair_impossible (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (h : 2*a*b ≤ 4) : False := by
  have hm : 2*2 ≤ a*b := Nat.mul_le_mul ha hb
  have h' : 2*(a*b) ≤ 4 := by simpa [Nat.mul_assoc] using h
  omega

-- At M=16 or 32, a single nonzero projected XOR creates a negative
-- autocorrelation coefficient at that XOR: -10 + 128/M < 0.
theorem outside_xor_impossible (M v : Nat) (hM : 16 ≤ M)
    (h : M*v+10*M=128) : False := by omega

-- At M=16 the normalized occupancy k has mass 12, energy 24 and
-- pair-product cap 4.  A weight >=5 is impossible; a weight 4
-- forces all other entries binary; a weight 3 forces all others
-- binary, but gives too little energy surplus.
theorem occupancy_large_le_four (m : Nat) (h : m*m ≤ m+12) : m ≤ 4 := by
  by_cases hm : m ≤ 4
  · exact hm
  · have hm5 : 5 ≤ m := by omega
    have := Nat.mul_le_mul_left m hm5
    omega

theorem occupancy_three_impossible (xs : List Nat)
    (hbin : ∀ x ∈ xs, x ≤ 1) (hm : mass (3::xs)=12)
    (he : energy (3::xs)=24) : False := by
  have hb := energy_eq_mass_binary xs hbin
  simp [mass, energy] at *
  omega

theorem occupancy_four_binary_tail (m : Nat) (h : 4*m ≤ 4) : m ≤ 1 := by omega

theorem occupancy_three_binary_tail (m : Nat) (h : 3*m ≤ 4) : m ≤ 1 := by omega

-- Rank-six quotient occupancy 14 only permits these peak block sizes
-- if all sixteen triple-covered points must lie in the same block.
theorem fourteen_block (x y : Nat) (hs : x+y=14) (hp : 48 ≤ x*y) :
    (x=6 ∧ y=8) ∨ (x=7 ∧ y=7) ∨ (x=8 ∧ y=6) := by
  have hx : x≤14 := by omega
  have hy : y≤14 := by omega
  have hxs : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 ∨ x=9 ∨ x=10 ∨ x=11 ∨ x=12 ∨ x=13 ∨ x=14 := by omega
  rcases hxs with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst x <;> omega

#print axioms peak_le_two
#print axioms independent_product_not_linear
#print axioms four_point_residual_impossible
#print axioms no_nontrivial_split
#print axioms walsh_square_sum_32
#print axioms walsh_square_sum_16
#print axioms energy_bound_inside
#print axioms energy_bound_outside
#print axioms exclude_inside_fibers
#print axioms exclude_outside_fibers
#print axioms occupancy_residue32
#print axioms normalized_occupancy_mass
#print axioms normalized_occupancy_energy
#print axioms single_large_impossible
#print axioms two_large_pair_impossible
#print axioms outside_xor_impossible
#print axioms occupancy_large_le_four
#print axioms occupancy_three_impossible
#print axioms occupancy_four_binary_tail
#print axioms occupancy_three_binary_tail
#print axioms fourteen_block

end EmptyOddExcess53
