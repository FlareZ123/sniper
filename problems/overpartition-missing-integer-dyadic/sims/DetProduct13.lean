import Std
namespace DetProduct13

theorem scaled_determinant (x c a b e f : Int) :
    x*(2*e*f*c)+2*(e*a)*(f*b) = 2*e*f*(x*c+a*b) := by grind

theorem scaled_determinant_neg (x c a b e f : Int) :
    x*(2*e*f*c)+2*(e*a)*(-f*b) = 2*e*f*(x*c-a*b) := by grind

-- The congruence forces the normalized cofactor to be odd.
theorem normalized_cofactor_parity (x c a b H : Int)
    (hx : x%2=1) (ha : a%2=1) (hb : b%2=1) (hH : H%2=0)
    (h : x*c+a*b=H ∨ x*c-a*b=H) : c%2=1 := by
  have hxc : (x*c)%2 = c%2 := by rw [Int.mul_emod, hx]; simp
  have hab : (a*b)%2 = 1 := by rw [Int.mul_emod,ha,hb]; decide
  omega

-- The signed radical cone implies an exact product inequality.
-- Here v represents a positive root of v^2 = 2; the actual proof works
-- over the ordered rationals adjoined sqrt(2), not over Int.
-- This polynomial identity is the algebraic core of the two linear tests.
theorem cone_square_difference (x y s t : Int) :
    2*(s-y)^2-(x+2*t)^2 + (2*(s+y)^2-(x-2*t)^2)
    = 4*s^2+4*y^2-2*x^2-8*t^2 := by grind

-- Stability of a nonzero integer sign under an error strictly below the scale.
theorem sign_stability (d scale err : Int) (hd : d≠0) (hs : 0<scale)
    (he : -scale<err ∧ err<scale) : (0<scale*d+err) ↔ 0<d := by
  by_cases hp : 0<d
  · have h : scale ≤ scale*d := by
      have hm := Int.mul_nonneg (Int.le_of_lt hs) (by omega : 0≤d-1)
      have h' : scale*(d-1)=scale*d-scale := by grind
      omega
    omega
  · have h : scale*d ≤ -scale := by
      have hm := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hs) (by omega : d+1≤0)
      have h' : scale*(d+1)=scale*d+scale := by grind
      omega
    omega

theorem square_error (C B L p e : Int) :
    2*(L*C+p)^2-(L*B+e)^2 = L^2*(2*C^2-B^2) +
      (4*L*C*p+2*p^2-2*L*B*e-e^2) := by grind

theorem odd_square_gap (C B : Int) (hB : B%2=1) : 2*C^2-B^2≠0 := by
  have hb : (B*B)%2=1 := by rw [Int.mul_emod,hB]; decide
  have hB' : B^2=B*B := by grind
  have hc : (2*C^2)%2=0 := by omega
  omega

-- The stable cut is shared by all eight terms; no term is left at its boundary.
theorem shared_cut (m r j : Int) (h : 4*r+7≤m) (hj : 0≤j) :
    3*r+7≤m+j-r := by omega

theorem eight_constant (A : Int) : (8*A)%2=0 := by omega

theorem eight_units (a b c d e f g h i : Int) :
    ((1+a+b)+(1+b+c)+(1+c+d)+(1+d+e)+(1+e+f)+(1+f+g)+(1+g+h)+(1+h+i))%2
      = (a+i)%2 := by omega

#print axioms scaled_determinant
#print axioms scaled_determinant_neg
#print axioms normalized_cofactor_parity
#print axioms cone_square_difference
#print axioms sign_stability
#print axioms square_error
#print axioms odd_square_gap
#print axioms shared_cut
#print axioms eight_constant
#print axioms eight_units
end DetProduct13
