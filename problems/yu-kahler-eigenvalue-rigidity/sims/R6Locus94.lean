import Std
open Lean.Grind
namespace R6Locus94
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- The four coefficients of the six-variable determinant after the fifth
    elementary symmetric function of the five original ratios is normalized
    to one. A=s1, B=s4, C=s2, E=s3. The other two coefficients are not needed. -/
def c0 {K : Type u} [CommRing K] (A B E : K) : K := A*A*E-4*A*B+12
def c5 {K : Type u} [CommRing K] (A B C : K) : K := C*B*B-4*A*B+12
def c4 {K : Type u} [CommRing K] (A B C E : K) : K :=
  -8*A*A*B+2*A*C*B*B+32*A-2*C*B-3*E*B*B
def c2 {K : Type u} [CommRing K] (A B C E : K) : K :=
  8*A*A*A-2*A*A*C*B+A*A*E*B*B-6*A*C-4*A*E*B-4*A*B*B*B-3*E+28*B*B

/-- Consequences of the extreme and next coefficient, without divisions. -/
theorem reduced4 {K : Type u} [CommRing K] (A B C E : K)
    (h0 : c0 A B E = 0) (h5 : c5 A B C = 0) (h4 : c4 A B C E = 0) :
    12*(2*A^2-A*B^4+3*B^3)=0 := by
  unfold c0 c5 c4 at *
  grind

theorem reduced2 {K : Type u} [CommRing K] (A B C E : K)
    (h0 : c0 A B E = 0) (h5 : c5 A B C = 0) (h2 : c2 A B C E = 0) :
    36*(2*A^3+A*B^3+B^2)=0 := by
  unfold c0 c5 c2 at *
  grind

/-- The normalized exceptional multiset has uniquely determined elementary
    functions: A^5=-1, B=-A^4, C=-8A^2, E=8A^3. -/
theorem exceptional_locus {K : Type u} [Field K] (A B C E : K)
    (h2n : Not ((2:K)=0)) (h12 : Not ((12:K)=0)) (h36 : Not ((36:K)=0))
    (h0 : c0 A B E=0) (h5 : c5 A B C=0)
    (h4 : c4 A B C E=0) (h2 : c2 A B C E=0) :
    A^5 = -1 /\ A*B=1 /\ B = -A^4 /\ C = -8*A^2 /\ E = 8*A^3 := by
  have ha : Not (A=0) := by
    intro hz
    have hh : (12:K)=0 := by
      unfold c0 at h0
      grind
    exact h12 hh
  have hb : Not (B=0) := by
    intro hz
    have hh : (12:K)=0 := by
      unfold c5 at h5
      grind
    exact h12 hh
  have r4 := reduced4 A B C E h0 h5 h4
  have r2 := reduced2 A B C E h0 h5 h2
  have rr4 : 2*A^2-A*B^4+3*B^3=0 := by
    rcases Field.of_mul_eq_zero r4 with h | h
    . exact False.elim (h12 h)
    . exact h
  have rr2 : 2*A^3+A*B^3+B^2=0 := by
    rcases Field.of_mul_eq_zero r2 with h | h
    . exact False.elim (h36 h)
    . exact h
  have hx : (A*B)^2*(A*B-1)^2=0 := by grind
  have hab : A*B=1 := by
    rcases Field.of_mul_eq_zero hx with h | h
    . have hh : A*B=0 := by
        have hsq : (A*B)*(A*B)=0 := by grind
        rcases Field.of_mul_eq_zero hsq with h1 | h1 <;> exact h1
      rcases Field.of_mul_eq_zero hh with h1 | h1
      . exact False.elim (ha h1)
      . exact False.elim (hb h1)
    . have hsq : (A*B-1)*(A*B-1)=0 := by grind
      rcases Field.of_mul_eq_zero hsq with h1 | h1 <;> grind
  have ha5two : 2*(A^5+1)=0 := by grind
  have ha5z : A^5+1=0 := by
    rcases Field.of_mul_eq_zero ha5two with h | h
    . exact False.elim (h2n h)
    . exact h
  unfold c0 at h0
  unfold c5 at h5
  constructor
  . grind
  constructor
  . exact hab
  constructor
  . grind
  constructor <;> grind

/-- Characteristic polynomial of the normalized representative: roots
    1,1,1 and the two roots of T^2+4T+1. -/
theorem factor_ratios {K : Type u} [CommRing K] (z : K) :
    z^5+z^4-8*z^3+8*z^2-z-1=(z-1)^3*(z^2+4*z+1) := by grind

/-- The determinant expression after adjoining ratio d to five ratios
    with elementary functions A,C,E,B,1. -/
def detExpr {K : Type u} [CommRing K] (A B C E d : K) : K :=
  let e1 := A+d
  let e2 := C+d*A
  let e3 := E+d*C
  let e4 := B+d*E
  let e5 := 1+d*B
  let e6 := d
  12*e1^3*e6^2-4*e1^2*e2*e5*e6+e1^2*e3*e5^2-4*e1*e4*e5^2+12*e5^3

def c1 {K : Type u} [CommRing K] (A B C E : K) : K :=
  -3*A^2*C+2*A^2*E*B-2*A*E-8*A*B^2+32*B
def c3 {K : Type u} [CommRing K] (A B C E : K) : K :=
  -4*A^3*B+A^2*C*B^2+28*A^2-4*A*C*B-2*A*E*B^2-3*C-6*E*B+8*B^3

theorem normalized_expansion {K : Type u} [CommRing K] (A B C E d : K) :
    detExpr A B C E d = c0 A B E+c1 A B C E*d+c2 A B C E*d^2+
      c3 A B C E*d^3+c4 A B C E*d^4+c5 A B C*d^5 := by
  unfold detExpr c0 c1 c2 c3 c4 c5
  grind

/-- The normalized exceptional multiset gives a common nonzero vector
    f = z^2 - (A+1)xz - (B+1)yz and a lift for every projective parameter.
    Here x,y are square-zero variables and z sums three disjoint variables. -/
theorem normalized_witness {K : Type u} [CommRing K] (A B x y z : K)
    (hab : A*B=1) (hs : A+B = -4) (hx : x^2=0) (hy : y^2=0) (hz : z^4=0) :
    let u := x+y+z
    let v := A*x+B*y+z
    let f := z^2-(A+1)*x*z-(B+1)*y*z
    let p := -(A+2)*x-(B+2)*y+z
    let q := -(2*A+1)*x-(2*B+1)*y+z
    u*p=f /\ v*q=f /\ u*v*f=0 := by
  dsimp
  constructor
  . grind
  constructor <;> grind

#print axioms normalized_expansion
#print axioms normalized_witness
#print axioms reduced4
#print axioms reduced2
#print axioms exceptional_locus
#print axioms factor_ratios
end R6Locus94
