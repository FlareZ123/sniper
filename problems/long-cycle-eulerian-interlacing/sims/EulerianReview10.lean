import Std

namespace EulerianReview10

-- All numbers are exact rationals. These are arithmetic margins, not a
-- formalization of the Eulerian/necklace identities or pole analysis.
private def R : Rat := 63/25
private def v : Rat := 4/5
private def B : Rat := 2/25
private def m : Rat := 128
private def N : Rat := 129
private def tail (b : Rat) : Rat :=
  1 + 3*(b/(b+8))^6 + 5*(b/(b+24))^6 +
  b^6*(1/(7:Rat)^11 + 1/(20*(7:Rat)^10))

theorem central_radius : (25:Rat)/4*m+10 < R^2*N ∧ (25:Rat)/4 < R^2 := by decide +kernel

theorem sine_margins : (3:Rat)/2*R^2 < (31/10:Rat)^2 ∧
    (6:Rat)/5*R < 31/10 := by decide +kernel

theorem odd_pole_sums : tail 16 < 4/3 ∧ tail 8 < 11/10 := by decide +kernel

theorem short_factor_bounds : (R/v)^2*N/(m*(m-1)) < B ∧
    (R/v)^2*N/(m/2)^2 < 4/9 ∧ (R/v)^2*N/(m-2)^2 < 1/4 := by decide +kernel

theorem long_factor_bounds : (11/4:Rat)^2*(R/v)^2*N/m^2 < 16/25 ∧
    R^2*N/8 < m := by decide +kernel

theorem long_tail_bounds : (25:Rat)/36*m^2*N*(4/5:Rat)^128 < (1/1000:Rat)^2 ∧
    (4:Rat)/5*(m+1)*(m+2)/m^2 < 1 := by decide +kernel

theorem central_total : (10/7:Rat)^2 > 2 ∧
    1-(1/30:Rat)^2 > (9/10:Rat)^2 ∧
    (10/7:Rat)*(4/3)*B+1/1000 < 1/5 := by decide +kernel

theorem increment_margins : 2*(5/8:Rat)^3 = 125/256 ∧
    (125:Rat)/256 < 1/2 ∧ (3:Rat)/2*(5/8) < 1 ∧
    (25:Rat)/256 < 1/10 ∧ (39:Rat)/32 > 1/2 ∧ (89:Rat)/32 < 3 := by decide +kernel

private def L : Rat := 2*((1/50:Rat)/(1-1/50)^2+2*(1/50:Rat)/(1-1/50))

theorem exterior_margins : L = 296/2401 ∧
    1/2-3*((2:Rat)/50+L) = 1219/120050 ∧
    0 < 1/2-3*((2:Rat)/50+L) ∧
    (9:Rat)/10-(11/10)*(2/7)-3*L = 5183/24010 ∧
    0 < (9:Rat)/10-(11/10)*(2/7)-3*L := by decide +kernel

theorem large_cutoff : v ≤ (179/200:Rat)^2 ∧ v^58 < 1/2 ∧
    (v/(179/200:Rat))^58 < 1/40 ∧
    117*5*(179/200:Rat)^58 < 1 ∧ (119/117:Rat)*(179/200) < 1 := by decide +kernel

#print axioms central_radius
#print axioms sine_margins
#print axioms odd_pole_sums
#print axioms short_factor_bounds
#print axioms long_factor_bounds
#print axioms long_tail_bounds
#print axioms central_total
#print axioms increment_margins
#print axioms exterior_margins
#print axioms large_cutoff
end EulerianReview10
