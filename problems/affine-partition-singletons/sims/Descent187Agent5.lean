import Std
namespace Descent187Agent5
set_option maxHeartbeats 1000000

theorem one_plane_rich (r L : Nat) (hr : r<=5) (hL : L<=6)
    (h : (10-r)*(r+1)<=L) : False := by
  have cases : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
  rcases cases with h0|h1|h2|h3|h4|h5 <;> subst r <;> omega

theorem mass170_high_line (d e J V : Nat)
    (he : e=8+d) (hcap : e<=11) (hJ : J<=12)
    (hU : V<=d*d+17*d) (hL : e*(e-1)<=V+J) : False := by
  have c : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega
  rcases c with h0|h1|h2|h3 <;> subst d <;> subst e <;> omega

theorem nonunit_pencils (e S Z : Nat) (he : e<=11)
    (hS : S+8*e<=91) (hZ : 297<=Z+18*e) (hP : 32*Z<=S*S) : False := by
  have hM : S*S<=(91-8*e)*(91-8*e) := Nat.mul_le_mul (by omega) (by omega)
  have c : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 ∨ e=8 ∨ e=9 ∨ e=10 ∨ e=11 := by omega
  rcases c with h0|h1|h2|h3|h4|h5|h6|h7|h8|h9|h10|h11 <;> subst e <;> omega

theorem center_mass (a b c : Nat) (hc : c<=4) (h : 8*(a+b)+c=10) : c=2 ∧ a+b=1 := by omega

theorem projection_count : 186+186*185/16=2336 ∧ 5220-2336=2884 ∧ 187*186/2<7*2884 ∧ 88741-2336>187*186/2 := by decide

theorem missing_plane_bounds : 27-3-6>17 ∧ 51-3-6>34 ∧ 2*9+4*10-15-6>34 := by decide

#print axioms one_plane_rich
#print axioms mass170_high_line
#print axioms nonunit_pencils
#print axioms center_mass
#print axioms projection_count
#print axioms missing_plane_bounds
end Descent187Agent5
