import Std
namespace MixedNonzero70
set_option maxHeartbeats 10000000

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

-- The coefficient separation is proportional to the active prime-power scale.
theorem gap_five (s : Int) (hs : 5≤s) : 2*s≤5*(s-3) := by omega
theorem gap_seven (s : Int) (hs : 7≤s) : 4*s≤7*(s-3) := by omega

-- The d^3 denominator scaling absorbs the squared period error.
theorem d_scale_identity (d : Int) :
  4*d^3-27*(d-1)^2=(d-3)^2*(4*d-3) := by grind

theorem d_scale (d : Int) (hd : 3≤d) : 27*(d-1)^2≤4*d^3 := by
  have h := d_scale_identity d
  have hs : 0≤(d-3)^2 := Int.sq_nonneg _
  have hm : 0≤(d-3)^2*(4*d-3) := Int.mul_nonneg hs (by omega)
  omega

-- L need not be an integer multiple of b=min(l,L0).
theorem rank_scale_identity (L b : Int) :
  (b-1)*L^2-(L-1)*b^2=(L-b)*((b-1)*L-b) := by grind

theorem rank_scale (L b : Int) (hb : 2≤b) (hL : b≤L) :
  (L-1)*b^2≤(b-1)*L^2 := by
  have h := rank_scale_identity L b
  have h1 : b≤(b-1)*L := by
    have hm := Int.mul_le_mul_of_nonneg_right (show 1≤b-1 by omega) (show 0≤L by omega)
    simp at hm
    omega
  have hm := Int.mul_nonneg (show 0≤L-b by omega) (show 0≤(b-1)*L-b by omega)
  omega

-- Leading periodic remainder and both b=5 tail bases.
theorem leading_error_base : 21*4≤C 9 3 := by decide

theorem b5_exact : 148*21+C 12 3 < 21*C 12 3 := by decide

theorem b5_sparse : (64*6*125)*21+C 12 3*343 < 21*C 12 3*343 := by decide

-- The b -> b+2 Vandermonde denominator grows by at least 4.
theorem b6_base : 5*(10*5*37)<2*(5*C 14 4) := by decide

theorem b7_base : 5*(10*6*42)<2*(5*C 16 5) := by decide

theorem b_growth (b : Int) (hb : 6≤b) :
  (b+1)*(5*b+17)<4*(b-1)*(5*b+7) := by
  have h1 : (b+1)*5≤7*(b-1) := by omega
  have h2 : (5*b+17)*37≤47*(5*b+7) := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right h1 (show 0≤(5*b+17)*37 by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left h2 (show 0≤7*(b-1) by omega)
  have h5 : 0<(b-1)*(5*b+7) := Int.mul_pos (by omega) (by omega)
  grind

theorem b_large_total : 2*21+5<5*21 := by decide

-- Least-two-repeated-prime phase bounds: D>=1225, phi(D)>=840.
theorem raw_l_positive : 7*(12*210+1225)<1225*210 := by decide
theorem raw_l_zero : 16*(6*420+1225)<1225*420 := by decide

#print axioms gap_five
#print axioms gap_seven
#print axioms d_scale_identity
#print axioms d_scale
#print axioms rank_scale_identity
#print axioms rank_scale
#print axioms leading_error_base
#print axioms b5_exact
#print axioms b5_sparse
#print axioms b6_base
#print axioms b7_base
#print axioms b_growth
#print axioms b_large_total
#print axioms raw_l_positive
#print axioms raw_l_zero
end MixedNonzero70
