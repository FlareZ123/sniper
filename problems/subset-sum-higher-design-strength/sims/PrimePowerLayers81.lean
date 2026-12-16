import Std
namespace PrimePowerLayers81

-- Carry reflection for the exceptional residue r=q-1.
theorem reflected_carry (q t i j d : Int)
    (h : t+i+j=q-1+d*q) :
    (q-t)+(q-1-i)+(q-1-j)=q-1+(1-d)*q := by grind

-- In the nonexceptional deleted-residue comparison, replacing c by j0
-- leaves exactly the signed adjacent-binomial gap.
theorem deleted_residue_gap (R c j0 B C : Int) :
    (c*B-(R-c)*C)-(j0*B-(R-j0)*C)=(c-j0)*(B+C) := by grind

theorem center_even_gap (R c a B C D : Int) :
    (c*B-(R-c-a)*C+a*D)-(c*B-(R-c)*C)=a*(C+D) := by grind

theorem center_odd_gap (R a b B C D : Int) :
    (a*B-(R-a-b)*C+b*D)-(-(R-b)*C+b*D)=a*(B+C) := by grind

-- Integer products in the raw triangular contradiction.
theorem raw_even_terminal (h d v : Int) (he : h=2*d+2)
    (hv : d*v=h*(h-1)) : d*(v-4*d-6)=2 := by grind
theorem raw_odd_terminal (h d v : Int) (he : h=2*d+2)
    (hv : (d+1)*v=h*(h+1)) : (d+1)*(v-4*d-6)=0 := by grind

-- Scalar cubic lower bound for the Vandermonde margin; multiplication
-- by 48 avoids rational divisions. The factorial formula is analytic.
theorem cubic_margin (m p L : Int) (hm : m >= 1000*p)
    (hp : p >= 3) (hL : 2*(L-2)>=m) :
    2*L*(L-1)*(L-2)>54*p*m*m := by
  have hmpos : 0 < m := by omega
  have hlpos : 0 < L-2 := by omega
  have h1 : m <= 2*L := by omega
  have h2 : m <= 2*(L-1) := by omega
  have h3 : m <= 2*(L-2) := hL
  have h12 := Int.mul_le_mul_of_nonneg_right h1 (show 0<=m by omega)
  have h21 := Int.mul_le_mul_of_nonneg_left h2 (show 0<=2*L by omega)
  have hpair : m*m <= 4*L*(L-1) := by grind
  have hp1 := Int.mul_le_mul_of_nonneg_right hpair (show 0<=m by omega)
  have hp2 := Int.mul_le_mul_of_nonneg_left h3 (show 0<=4*L*(L-1) from Int.mul_nonneg (by omega) (by omega))
  have hcub : m*m*m <= 8*L*(L-1)*(L-2) := by grind
  have hm2 : 0<m*m := Int.mul_pos hmpos hmpos
  have hmarg := Int.mul_lt_mul_of_pos_right (show 216*p<m by omega) hm2
  grind

#print axioms reflected_carry
#print axioms deleted_residue_gap
#print axioms center_even_gap
#print axioms center_odd_gap
#print axioms raw_even_terminal
#print axioms raw_odd_terminal
#print axioms cubic_margin
end PrimePowerLayers81
