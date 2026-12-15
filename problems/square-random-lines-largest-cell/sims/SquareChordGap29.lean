import Std

set_option autoImplicit false

namespace SquareChordGap29

-- The moments of one nonnegative slope-magnitude measure.
structure Half where
  m : Rat
  j : Rat
  i : Rat
  delta : Rat

-- N is 36 times the zonoid area. A,B are the positive/negative halves
-- of the first chart; C,D are the corresponding halves of the second.
def N (a b c d : Half) : Rat :=
  a.i + b.i + c.i + d.i + a.m*b.j + b.m*a.j + c.m*d.j + d.m*c.j +
  (a.m+b.m)*(c.m+d.m) - (a.j-b.j)*(c.j-d.j)

def N0 (a c : Half) : Rat :=
  a.i + c.i + a.j + c.j + (a.m+1)*(c.m+1) - a.j*c.j

-- Exact decomposition after replacing B,D by unit point masses at slope 0.
theorem atom_replacement_identity (a b c d : Half) :
  N a b c d - N0 a c - b.j =
    b.i + d.i + (a.m-1)*b.j + (b.m-1)*a.j +
    (c.m-b.j)*d.j + (d.m-1)*c.j +
    (b.m-1)*(c.m+d.m) + (a.m+1)*(d.m-1) +
    a.j*d.j + b.j*c.j := by
  unfold N N0
  grind

theorem atom_replacement_lower (a b c d : Half)
    (ha : 1 ≤ a.m) (hb : 1 ≤ b.m) (hc : 1 ≤ c.m) (hd : 1 ≤ d.m)
    (hja : 0 ≤ a.j) (hjb : 0 ≤ b.j) (hjbu : b.j ≤ 1)
    (hjc : 0 ≤ c.j) (hjd : 0 ≤ d.j)
    (hib : 0 ≤ b.i) (hid : 0 ≤ d.i) : N0 a c + b.j ≤ N a b c d := by
  have h1 := Rat.mul_nonneg (show 0 ≤ a.m-1 by grind) hjb
  have h2 := Rat.mul_nonneg (show 0 ≤ b.m-1 by grind) hja
  have h3 := Rat.mul_nonneg (show 0 ≤ c.m-b.j by grind) hjd
  have h4 := Rat.mul_nonneg (show 0 ≤ d.m-1 by grind) hjc
  have h5 := Rat.mul_nonneg (show 0 ≤ b.m-1 by grind) (show 0 ≤ c.m+d.m by grind)
  have h6 := Rat.mul_nonneg (show 0 ≤ a.m+1 by grind) (show 0 ≤ d.m-1 by grind)
  have h7 := Rat.mul_nonneg hja hjd
  have h8 := Rat.mul_nonneg hjb hjc
  have he := atom_replacement_identity a b c d
  grind

-- Stronger than the original constant bound: retain the C-mass surplus.
theorem positive_halves_gap (a c : Half)
    (ham : 1 ≤ a.m) (hcm : 1 ≤ c.m)
    (hja : 1/2-a.delta ≤ a.j) (hjau : a.j ≤ 1) (hjc : 1/2 ≤ c.j)
    (hia : 1/6-a.delta/2 ≤ a.i) (hic : 1/6-c.delta/2 ≤ c.i)
    (hcd : c.delta ≤ 2*(c.m-1)) :
    61/12 - a.delta + (c.m-1) ≤ N0 a c := by
  have hp := Rat.mul_nonneg (show 0 ≤ a.m-1 by grind) (show 0 ≤ c.m+1 by grind)
  have hm : 4+2*(c.m-1) ≤ (a.m+1)*(c.m+1) := by grind
  have hj := Rat.mul_nonneg (show 0 ≤ c.j-1/2 by grind) (show 0 ≤ 1-a.j by grind)
  have hjs : 3/4-a.delta/2 ≤ a.j+c.j-a.j*c.j := by grind
  unfold N0
  grind

-- j_B >= y*log(1/y)+y^2/2, delta_A <= y^2, log(1/y)>=1/2.
-- The rational symbol ell stands for log(1/y) in the analytic argument.
theorem position_surplus (y ell jB deltaA : Rat)
    (hy0 : 0 ≤ y) (hy1 : y ≤ 1/2) (hell : 1/2 ≤ ell)
    (hjB : y*ell+y*y/2 ≤ jB) (hdA : deltaA ≤ y*y) :
    y/4 ≤ jB-deltaA := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hell hy0
  have h2 := Rat.mul_le_mul_of_nonneg_left hy1 hy0
  grind

-- rho = x/y; ellC = rho - 1 - log(rho). The calculus bound
-- ellC >= (1-rho)^2/2 yields a diagonal localization gap.
theorem diagonal_surplus (y rho ellC mC : Rat)
    (hy : y ≤ 1/2) (hell : (1-rho)*(1-rho)/2 ≤ ellC)
    (hm : mC = 1+(1-y)*ellC) :
    (1-rho)*(1-rho)/4 ≤ mC-1 := by
  have hs := Rat.mul_nonneg (show 0 ≤ 1-y by grind) (show 0 ≤ ellC-(1-rho)*(1-rho)/2 by grind)
  have hsq : 0 ≤ (1-rho)*(1-rho) := by
    by_cases h : 0 ≤ 1-rho
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(1-rho) := by grind
      have hp := Rat.mul_nonneg hneg hneg
      grind
  have h2 := Rat.mul_nonneg (show 0 ≤ 1/2-y by grind) hsq
  grind

-- Complete algebraic bridge to the strict localization inequality.
theorem quantitative_area_gap (a b c d : Half) (y rho area : Rat)
    (hAtom : N0 a c + b.j ≤ N a b c d)
    (hPositive : 61/12-a.delta+(c.m-1) ≤ N0 a c)
    (hPosition : y/4 ≤ b.j-a.delta)
    (hDiagonal : (1-rho)*(1-rho)/4 ≤ c.m-1)
    (hArea : 36*area = N a b c d) :
    61/432 + (y+(1-rho)*(1-rho))/144 ≤ area := by
  grind

def uniformHalf : Half := ⟨1,1/2,1/6,0⟩
def atomHalf : Half := ⟨1,0,0,0⟩

-- Determinant integral of two uniform positive halves and two zero atoms.
theorem corner_constant : N uniformHalf atomHalf uniformHalf atomHalf / 36 = (61:Rat)/432 := by
  unfold N uniformHalf atomHalf
  grind

theorem center_constant : N uniformHalf uniformHalf uniformHalf uniformHalf / 36 = (5:Rat)/27 := by
  unfold N uniformHalf
  grind

-- Opposite-sign support expression of the limiting zonoid, scaled by 12.
-- The first integral is p-q/2, the second is p/2-q+q^2/p.
theorem support_opposite (p q : Rat) (_hp : p ≠ 0) :
    p+q+(p-q/2)+(p/2-q+q*q/p) = (5/2)*p-q/2+q*q/p := by
  grind

-- Parameterized boundary point of the curved segment (normal (1,-t)).
theorem support_tangent (t : Rat) :
    ((5/2-t*t)/12)-t*((1/2-2*t)/12) = (5/2-t/2+t*t)/12 := by
  grind

#print axioms atom_replacement_identity
#print axioms atom_replacement_lower
#print axioms positive_halves_gap
#print axioms position_surplus
#print axioms diagonal_surplus
#print axioms quantitative_area_gap
#print axioms corner_constant
#print axioms center_constant
#print axioms support_opposite
#print axioms support_tangent

end SquareChordGap29
