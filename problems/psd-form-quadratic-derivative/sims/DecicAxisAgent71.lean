import Std

-- The three possible exponent partitions after four differentiations.
theorem decic_coefficients (a b c d e f r s t : Int) :
  5040*a + 24*r*c = 24*(210*a+r*c) ∧
  1680*b + 360*c + 24*s*e = 24*(70*b+15*c+s*e) ∧
  1080*d + 24*t*f = 24*(45*d+t*f) := by grind

theorem four_value_identity (a u d e f : Int) :
  4*a+12*u+12*d+12*e+4*f = 4*(a+3*u+3*d+3*e+f) := by grind

theorem pair_dominance (x y : Int) :
  x^4*y+y^4*x-x^3*y^2-y^3*x^2 = x*y*(x+y)*(x-y)^2 := by grind
theorem triple_dominance (x y z : Int) :
  2*(x^2+y^2+z^2-x*y-x*z-y*z) = (x-y)^2+(x-z)^2+(y-z)^2 := by grind
theorem reciprocal_dominance (u v : Int) :
  u^3+v^3-(u+v)*u*v=(u+v)*(u-v)^2 := by grind

theorem margin_b (n : Nat) : 12*(n+18) ≥ 210 := by omega
theorem margin_d (n : Nat) : 800*(n+1)*(n+17) ≥ 840*(n+16) := by
  have h : 800*(n+1)*(n+17) = 840*(n+16) + (800*n*n+13560*n+160) := by grind
  omega
theorem small_signs (m : Int) (hm : 4 ≤ m) (hm' : m ≤ 18) :
  0 < 70-2*(m-2) ∧ 0 < 70-(m-2) ∧
  0 ≤ 45-3*(m-3) ∧ 0 < 11550-70*(m-1) ∧
  840*(m-1) < 138600 := by omega

#print axioms decic_coefficients
#print axioms four_value_identity
#print axioms pair_dominance
#print axioms triple_dominance
#print axioms reciprocal_dominance
#print axioms margin_b
#print axioms margin_d
#print axioms small_signs

-- Exact Farkas identity, without division or approximation.
theorem decic_farkas (a b c d e f r s t : Int) :
  r*s*t*(a+3*(b+c)+3*d+3*e+f) =
  r*s*(3*t-45)*(a+2*(b+c)+d+e) +
  r*(-3*s*t+90*s-3150)*(a+b+c) +
  (r*s*(t-45)+3150*r-519750)*a +
  2475*(210*a+r*c) + 45*r*(70*b+15*c+s*e) + r*s*(45*d+t*f) := by grind

theorem decic_farkas_signs : ∀ i : Fin 16,
  let r : Int := (i.val : Int)+2
  let s := r-1
  let t := r-2
  r*s*t ≥ 0 ∧ r*s*(3*t-45) ≤ 0 ∧
  r*(-3*s*t+90*s-3150) < 0 ∧ r*s*(t-45)+3150*r-519750 < 0 := by decide

theorem decic_dim2 (a b c : Int) :
  70*(a+b+c) = -11480*a + (70*b+15*c) + 55*(210*a+c) := by grind

#print axioms decic_farkas
#print axioms decic_farkas_signs
#print axioms decic_dim2

theorem decic_determinant (h s t : Int) :
  24*s*(h+3)*(24*t*(h+7)) - 4*s*t*864 =
  576*s*t*(h*h+10*h+15) := by grind

def choose2 (n : Nat) : Nat := n*(n-1)/2
def decicVerify (m n : Nat) : Bool := Id.run do
  let r : Int := (m-1 : Nat)
  let s : Int := (m-2 : Nat)
  let t : Int := (m-3 : Nat)
  let h : Int := (2^n : Nat)
  let a : Int := 1
  let b : Int := 12
  let d : Int := 800
  let g : Int := (2251*(100000000*(m-4))^5 : Nat)
  let cn := -5040*(h+1)*a-224*r*b-8*(choose2 (m-1) : Int)*d
  let cd := 24*r*(h+1)
  let aa := 24*s*(h+3)
  let bb := 8*(choose2 (m-2) : Int)
  let cc : Int := 864
  let dd := 24*t*(h+7)
  let u := -(1680*(h+1)*b+120*s*d)*cd-(360*(h+1)+720)*cn
  let v := -(1080*(h+1)*d+8*(choose2 (m-3) : Int)*g)*cd
  let det := aa*dd-bb*cc
  let en := u*dd-bb*v
  let fn := aa*v-cc*u
  let den := cd*det
  let cN := cn*det
  let k1 := 5040*(h+1)*a*den+24*r*(h+1)*cN+224*r*b*den+8*(choose2 (m-1) : Int)*d*den
  let k2 := 1680*(h+1)*b*den+(360*(h+1)+720)*cN+120*s*d*den+aa*en+bb*fn
  let k3 := 1080*(h+1)*d*den+cc*en+dd*fn+8*(choose2 (m-3) : Int)*g*den
  return decide (den>0 ∧ k1=0 ∧ k2=0 ∧ k3=0 ∧
    2048*(s*t*(cN*r+210*den).natAbs+
      t*(en*r*s+(70*b*r-3150)*den).natAbs+
      r*s*(fn*t+45*d*den).natAbs) ≤ r*s*t*den)

theorem decicCheck19 : decicVerify 19 176 = true := by decide
theorem decicCheck20 : decicVerify 20 177 = true := by decide
theorem decicCheck25 : decicVerify 25 179 = true := by decide
#print axioms decic_determinant
#print axioms decicCheck19
#print axioms decicCheck20
#print axioms decicCheck25
