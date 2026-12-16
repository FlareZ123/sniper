import Std
namespace DirectionDual5
set_option maxHeartbeats 1000000

-- h is number of heavy classes, a those containing a zero direction,
-- E0 counts repeated zero directions, C bounds positive-repeat pairs,
-- and R counts those positive-repeat pairs. Geometry is in the manuscript.
theorem no_small_multi_heavy (h a E E0 R C : Nat)
    (hh : 8 <= h ∧ h <= 14) (ha : a <= h)
    (hE : E <= 23) (h0 : E0 <= E)
    (hC : 2*C = h*(h-1))
    (hR : R <= C) (hpos : 2*R <= h*(E-E0))
    (hnozero : 7*(h-a) <= R)
    (htotal : 7*h+5*a <= E0+R) : False := by
  have cases : h = 8 ∨ h = 9 ∨ h = 10 ∨ h = 11 ∨ h = 12 ∨ h = 13 ∨ h = 14 := by omega
  rcases cases with h8|h9|h10|h11|h12|h13|h14 <;> subst h <;> omega

theorem four_zero_lines_impossible (E U : Nat)
    (hE : E <= 23) (hU : U = 29 + E) (hcover : 66 <= U) : False := by omega

theorem low_excess_b_cap (P U E w b : Nat)
    (hU : U <= 17) (hPU : U <= P) (hE : E <= 23)
    (hW : w <= 10) (hEx : P-U <= E) (hb : 17*b = P+w) : b <= 2 := by omega

theorem small_e_all_classes (e w : Nat) (he : e <= 7) (hw : w <= 10) : e+w < 18 := by omega

theorem single_heavy_dual (e z : Nat) (he : 2 <= e) (h : e+z = 2) : e=2 ∧ z=0 := by omega

theorem projective_chart_residue (u : Nat) (hu : u <= 12) (hr : 1 <= 12-u ∧ 12-u <= 11) : 1 <= u ∧ u <= 11 := by omega

theorem unique_double (a b : Nat) (ha : 2 <= a) (hb : 2 <= b) (hs : a*(a-1)+b*(b-1) <= 2) : False := by
  have h1 : 1 <= a-1 := by omega
  have h2 : 1 <= b-1 := by omega
  have h3 := Nat.mul_le_mul_left a h1
  have h4 := Nat.mul_le_mul_left b h2
  simp at h3 h4
  omega

#print axioms no_small_multi_heavy
#print axioms four_zero_lines_impossible
#print axioms low_excess_b_cap
#print axioms small_e_all_classes
#print axioms single_heavy_dual
#print axioms projective_chart_residue
#print axioms unique_double
end DirectionDual5
