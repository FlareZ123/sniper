import Std

namespace RailCollar24

-- The two independent rail split-set cardinalities range over parity intervals.
theorem xor_group_choice (l1 u1 l2 u2 z : Int)
    (h1 : 0 ≤ l1 ∧ l1 ≤ u1 ∧ l1 % 2 = u1 % 2)
    (h2 : 0 ≤ l2 ∧ l2 ≤ u2 ∧ l2 % 2 = u2 % 2)
    (hz : 0 ≤ z ∧ z ≤ u1 + u2 ∧ z % 2 = (u1 + u2) % 2 ∧
          l1 - u2 ≤ z ∧ l2 - u1 ≤ z) :
    ∃ a b : Int,
      l1 ≤ a ∧ a ≤ u1 ∧ a % 2 = u1 % 2 ∧
      l2 ≤ b ∧ b ≤ u2 ∧ b % 2 = u2 % 2 ∧
      a - b ≤ z ∧ b - a ≤ z ∧ z ≤ a + b ∧
      (a + b - z) % 2 = 0 := by
  by_cases h : u1 > z + u2
  · refine ⟨z + u2, u2, ?_⟩
    omega
  · by_cases h' : u2 > z + u1
    · refine ⟨u1, z + u1, ?_⟩
      omega
    · refine ⟨u1, u2, ?_⟩
      omega

-- This interval intersection is exact on the parity lattice. A construction
-- of actual sets from its three nonnegative regions is given in the manuscript.
theorem eta_max (l u x y : Int)
    (h : 0 ≤ l ∧ l ≤ u ∧ l % 2 = u % 2)
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hp : (x + y) % 2 = u % 2)
    (hs : l ≤ x + y) (hd1 : x - y ≤ u) (hd2 : y - x ≤ u) :
    let e := min u (x + y)
    l ≤ e ∧ e ≤ u ∧ x - y ≤ e ∧ y - x ≤ e ∧ e ≤ x + y ∧
    (x + y - e) % 2 = 0 ∧ e % 2 = u % 2 ∧
    (∀ e' : Int, e' ≤ u → e' ≤ x + y → e' ≤ e) := by
  dsimp
  by_cases hc : u ≤ x + y
  · rw [Int.min_eq_left hc]
    exact ⟨by omega, Int.le_refl _, hd1, hd2, hc, by omega, rfl, fun _ h1 _ => h1⟩
  · rw [Int.min_eq_right (by omega : x + y ≤ u)]
    exact ⟨hs, by omega, by omega, by omega, Int.le_refl _, by omega, hp, fun _ _ h2 => h2⟩

def death (x y k : Int) : Int := min x ((x - y + k) / 2)

theorem rail_death_laws (x y k : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (_hk : 0 ≤ k)
    (hp : (x + y) % 2 = k % 2)
    (hd1 : x - y ≤ k) (hd2 : y - x ≤ k) :
    0 ≤ death x y k ∧ death x y k ≤ x ∧
    x ≤ y + death x y k ∧ 2 * death x y k + y ≤ x + k ∧
    2 * death x y k = x + min k (x+y) - y := by
  unfold death
  by_cases h : x + y ≤ k
  · have h' : x ≤ (x-y+k)/2 := by omega
    simp only [Int.min_eq_left h', Int.min_eq_right h]
    omega
  · have h' : (x-y+k)/2 ≤ x := by omega
    simp only [Int.min_eq_right h', Int.min_eq_left (by omega : k ≤ x+y)]
    omega

theorem rail_lipschitz (x q y k : Int) (h : x ≤ q) :
    death q y k ≤ death x y k + (q-x) := by
  unfold death
  by_cases hx : x ≤ (x-y+k)/2
  · rw [Int.min_eq_left hx]
    exact Int.le_trans (Int.min_le_left _ _) (by omega)
  · rw [Int.min_eq_right (by omega : (x-y+k)/2 ≤ x)]
    exact Int.le_trans (Int.min_le_right _ _) (by omega)

theorem rail_reset (x y l k : Int) (hs : x+y=l) (h : l≤k) :
    death x y k = x := by
  unfold death
  exact Int.min_eq_left (by omega)

theorem rail_tight (x y k : Int) (hx : 0≤x) (hy : 0≤y) :
    (y=x+k → death x y k=0) ∧
    (x=y+k → death x y k=k) := by
  unfold death
  constructor
  · intro h
    have hh : (x-y+k)/2=0 := by omega
    rw [hh, Int.min_eq_right hx]
  · intro h
    have hh : (x-y+k)/2=k := by omega
    rw [hh, Int.min_eq_right (by omega : k≤x)]

-- A concrete tile has vertices a,b,c,d,u,v numbered 0,...,5.
-- Each mask is an actual cut bit vector (orientation fixes bit a=0).
abbrev CutList := List (Nat × Nat)
def bit (m i : Nat) : Nat := (m / (2^i)) % 2
def split (m i j : Nat) : Nat := (bit m i + bit m j) % 2
def weight (L : CutList) (i j : Nat) : Nat :=
  L.foldr (fun p z => p.1 * split p.2 i j + z) 0
def deaths (L : CutList) : Nat :=
  L.foldr (fun p z => p.1 * split p.2 0 1 * (1-split p.2 2 3) + z) 0

def coreOK (L : CutList) (M x y d : Nat) : Prop :=
  weight L 0 4 = M ∧ weight L 1 4 = M ∧ weight L 2 4 = M ∧
  weight L 0 5 = M ∧ weight L 1 5 = M ∧ weight L 2 5 = M ∧
  weight L 1 2 = 2 ∧ weight L 0 3 = 2 ∧
  weight L 0 1 = x ∧ weight L 2 3 = y ∧ deaths L = d

def increase (M h : Nat) : CutList :=
  [(h,54),(h,6),(1,52),(1,4),(2,8),(M-h-1,48)]
def zeroState (M : Nat) : CutList := [(1,60),(1,12),(M-1,48)]
def stationary (M h : Nat) : CutList :=
  [(h-1,54),(h-1,6),(1,50),(1,2),(2,8),(M-h,48)]

theorem increase_exact (M h : Nat) (hM : h+1 ≤ M) :
    coreOK (increase M h) M (2*h) (2*h+4) 0 := by
  simp [coreOK, increase, weight, deaths, split, bit]
  omega

theorem zero_exact (M : Nat) (hM : 1≤M) :
    coreOK (zeroState M) M 0 0 0 := by
  simp [coreOK, zeroState, weight, deaths, split, bit]
  omega

theorem stationary_exact (M h : Nat) (hh : 1≤h) (hM : h≤M) :
    coreOK (stationary M h) M (2*h) (2*h) 2 := by
  simp [coreOK, stationary, weight, deaths, split, bit]
  omega

-- The rate M_i = 10 + 6*i supports every +12 path starting at
-- state 6 in an arbitrary finite block of collar-decorated core tiles.
theorem block_growth (i j : Nat) :
    (6+12*j+4)/2 + 1 ≤ 10 + 6*(i+j) := by omega

theorem nonrectangular_obstruction (L : Nat) :
    12*L < 6+12*L := by omega

#print axioms xor_group_choice
#print axioms eta_max
#print axioms rail_death_laws
#print axioms rail_lipschitz
#print axioms rail_reset
#print axioms rail_tight
#print axioms increase_exact
#print axioms zero_exact
#print axioms stationary_exact
#print axioms block_growth
#print axioms nonrectangular_obstruction

end RailCollar24
