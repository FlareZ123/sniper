import Std
namespace HighExcess26
theorem nonhorizontal_cap (holes T m : Nat) (hT : T <= 17)
    (hm : 1 <= m) (heq : holes + 17*m = 13+T) : holes <= 13 := by omega
theorem clean_full_line_impossible (b : Nat) (hb : b <= 13) :
    34+b < 17+16*2 := by omega
theorem low_line_unique_direction (b : Nat) (hb : b <= 13) :
    b < 17-2 := by omega
theorem small_factor (d a c : Nat) (hd : d <= 13) (_ha : 1 <= a)
    (_hc : 1 <= c) (hs : d = a+c) : a <= 6 ∨ c <= 6 := by omega
theorem rechart_improves (m r : Nat) (hm : m < r) (hr : r <= 2) :
    0 < 221 + 17*m - 17*r ∧ 221 + 17*m - 17*r <= 204 := by omega
theorem e17_collision (C M : Nat) (h : C + M = 350) (hM : 43 <= M) :
    C <= 307 := by omega
theorem transposed_collision_holes (transversal horizontal holes : Nat)
    (hT : transversal <= 1) (hH : horizontal = 0)
    (h : transversal + horizontal + holes = 17) : 16 <= holes := by omega
theorem e17_budget_constant : 47*46/2 - 17*(17+2*13) = 350 := by decide
#print axioms nonhorizontal_cap
#print axioms clean_full_line_impossible
#print axioms low_line_unique_direction
#print axioms small_factor
#print axioms rechart_improves
#print axioms e17_collision
#print axioms transposed_collision_holes
#print axioms e17_budget_constant
end HighExcess26
