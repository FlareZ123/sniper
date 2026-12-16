import Std.Tactic

-- Scalar cores of the analytic face-capacity arguments. These do not
-- formalize the graph, rational-function or cyclotomic bridges.

theorem b2_leaf_absorption (w x b y h hp g : Nat)
    (hw : 93 ≤ w ∧ w ≤ 120) (hdiv : w % 3 = 0)
    (hx : x + w = 121) (hb : 3*b = 726+w)
    (hy : 3*y + 726 = 10*w) (hh : h < w) (hhp : hp ≤ x)
    (hs : h + hp + g + 2*w = 363) :
    121 < y+g ∧ 363 < b+y+g := by omega

theorem b2_low_coarse (w b : Nat) (hw : w ≤ 90)
    (hb : 3*b = 726+w) : b+w < 364 := by omega

theorem b1_coarse_left (w l : Nat) (hw : w ≤ 120)
    (hl : 3*l = 363+w) : l+w < 363 := by omega

theorem b1_coarse_right (w r : Nat) (hw : 73 ≤ w)
    (hr : 3*r+2*w = 1089) : r < 363 := by omega

theorem c1_coarse_deficit (w x d : Nat) (hw : w ≤ 120)
    (hx : x+w = 121) (hd : 3*d = 363+7*w) :
    363 < d+3*x := by omega

theorem c1_branch_bound (w z : Nat) (hw : 93 ≤ w ∧ w ≤ 102)
    (hz : 3*z+363 = 4*w) : z+2*w < 363 := by omega

theorem c2_large_pair (w b d : Nat) (hw : 93 ≤ w)
    (hb : 3*b = 726+w) (hd : 3*d = 363+7*w) : 605 < b+d := by omega

theorem c3_large_singleton (w k : Nat) (hw : w ≤ 120)
    (hk : 3*k+2*w = 1815) : 484 < k := by omega

theorem d1_coarse_leaf_mass (a b c : Nat) (hs : a+b+c=165)
    (hc : c < 99) : a+b ≠ 33 := by omega

theorem d2_hull_outside (a b c : Nat) (hs : a+b+c=165)
    (ha : a<99) : 242 < 198+b+c ∧ 121 < 99+b+c := by omega

theorem large_fine_cap (n k : Nat) (hn : 7 ≤ n) (hk : 3 ≤ k) :
    1089 ≤ 121*(n-1)+121*k := by omega

#print axioms b2_leaf_absorption
#print axioms b2_low_coarse
#print axioms b1_coarse_left
#print axioms b1_coarse_right
#print axioms c1_coarse_deficit
#print axioms c1_branch_bound
#print axioms c2_large_pair
#print axioms c3_large_singleton
#print axioms d1_coarse_leaf_mass
#print axioms d2_hull_outside
#print axioms large_fine_cap
