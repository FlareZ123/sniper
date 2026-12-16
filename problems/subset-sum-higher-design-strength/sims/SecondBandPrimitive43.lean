import Std

namespace SecondBandPrimitive43

/-- The incomplete-fiber low-target equation factors with the same N. -/
theorem low_mass (p r s c : Int) (hp : p=r+s+2) :
    p*c*r-c*r*(r+1)-s*(s+1)=-(s+1)*(s-c*r) := by grind

/-- The high-target counterpart. -/
theorem high_mass (p r s c : Int) (hp : p=r+s+2) :
    p*s-c*r*(r+1)-s*(s+1)=(r+1)*(s-c*r) := by grind

/-- The upper-band endpoint at r=p has opposite signs. -/
theorem top_mass (p c : Int) (hp : 2<p) (hc : 0<c) :
    0 < c*(p-2)*(p-1) ∧ -c*(p-2) < 0 := by
  have h := Int.mul_pos hc (show 0<p-2 by omega)
  have h' := Int.mul_pos h (show 0<p-1 by omega)
  grind

/-- In the low-target branch the long missing interval forces r<=2. -/
theorem low_r (p r : Int) (hp : 15 ≤ p) (hr : 0 ≤ r)
    (hr3 : 3*r ≤ p-1) (hm : r*(p-r-3) ≤ 2*(p-2)) : r ≤ 2 := by
  by_cases h : r ≤ 2
  · exact h
  · have h1 : 0 ≤ r-3 := by omega
    have h2 : 0 ≤ p-r-6 := by omega
    have h3 := Int.mul_nonneg h1 h2
    have he : (r-3)*(p-r-6)=r*(p-r-3)-3*(p-6) := by grind
    omega

/-- Shared high-target diagonal gap: both complementary lifts exist. -/
theorem high_diag_lifts (p r d : Int) (hp : 101≤p)
    (hr : 4*r≤p) (hd1 : -11≤d) (hd2 : d≤11) :
    d < p-3*r ∧ -d < p-3*r ∧ d ≤ p-6-3*r ∧ -d ≤ p-6-3*r := by omega

/-- A D>=7 interior diagonal has too much mass. Multiplying by 28
    eliminates all fractions. -/
theorem high_large_D_gap (p r : Int) (hp : 101≤p) (hr : 4*r≤p) :
    7*(3*p-r-17) > 4*(2*p+r) := by omega

/-- D=3: the first two CRT lifts give unequal opposite diagonals. -/
theorem high_three_first_gap (p r : Int) (hp : 101≤p) (hr : 6*r≤p) :
    0 < p-3*r-15 := by omega

/-- D=3: the third CRT lift exceeds the endpoint mean plus correction. -/
theorem high_three_last_gap (p r : Int) (hp : 101≤p) (hr : 6*r≤p) :
    0 < p-r-57 := by omega

/-- D=5: both the inside-CRT and outside-CRT intervals fail. -/
theorem high_five_gaps (p r : Int) (hp : 101≤p) (hr : 11*r≤p) :
    0 < 7*p-9*r-90 ∧ 0 < 3*p-r-80 := by omega

/-- Centered resonant D>=9: the k/4 diagonal exceeds the endpoint mean. -/
theorem resonance_large_D_gap (p : Int) (hp : 17≤p) :
    0 < 3*p-43 := by omega

/-- At D=3 a spectator-prime coset mass yields the impossible even-M relation. -/
theorem spectator_even (p q u : Int) (hu : 0<u)
    (hm : 3*p*u=q*u*(2*u+1)) : 3*p=q*(2*u+1) := by
  have hz : u*(3*p-q*(2*u+1))=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h|h <;> omega

/-- The odd-M relation. -/
theorem spectator_odd (p q u : Int) (hu : 0≤u)
    (hm : 3*p*(u+1)=q*(2*u+1)*(u+1)) : 3*p=q*(2*u+1) := by
  have hz : (u+1)*(3*p-q*(2*u+1))=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h|h <;> omega

#print axioms low_mass
#print axioms high_mass
#print axioms top_mass
#print axioms low_r
#print axioms high_diag_lifts
#print axioms high_large_D_gap
#print axioms high_three_first_gap
#print axioms high_three_last_gap
#print axioms high_five_gaps
#print axioms resonance_large_D_gap
#print axioms spectator_even
#print axioms spectator_odd

end SecondBandPrimitive43
