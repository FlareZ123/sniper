import Std

namespace RankThreeCorner67

theorem rank_gate (m x y : Nat) (hm : m <= 7) (h : x+y <= m) :
    x <= 3 ∨ y <= 3 := by omega

theorem series_left (A B x y u : Int)
    (hu : (A+B)*u=A*y+B*x) : (A+B)*(x-u)=A*(x-y) := by grind

theorem series_right (A B x y u : Int)
    (hu : (A+B)*u=A*y+B*x) : (A+B)*(y-u)=B*(y-x) := by grind

def k4Poly (T B C D F u : Int) : Int :=
    ((B+C)*u-B)*(T*u-B-D)+F*(u-1)*(T*u-B)

theorem k4_elimination (T B C D F u v : Int)
    (h0 : (T*u-B)*v=D*u)
    (h1 : ((B+C)*u-B)*(u-v)+F*u*(u-1)=0)
    (hu : u ≠ 0) : k4Poly T B C D F u=0 := by
  have hz : u*k4Poly T B C D F u=0 := by
    unfold k4Poly
    grind
  exact (Int.mul_eq_zero.mp hz).resolve_left hu

theorem k4_expansion (T B C D F u : Int) :
    k4Poly T B C D F u =
      T*(B+C+F)*u*u-((B+C)*(B+D)+B*T+F*(T+B))*u+B*(B+D+F) := by
  unfold k4Poly
  grind

theorem k4_forbidden_zero (T B C D F : Int) :
    k4Poly T B C D F 0=B*(B+D+F) := by unfold k4Poly; grind

theorem k4_forbidden_one (B C D E F : Int) :
    k4Poly (B+C+D+E+F) B C D F 1=C*(C+E+F) := by unfold k4Poly; grind

theorem k4_degenerate_identity (B C u : Int) :
    k4Poly (B+C) B C C (-B-C) u=0 := by unfold k4Poly; grind

theorem quadratic_to_line (a b c S e w h p : Int)
    (hp : S*w*h=e*p*p) :
    w*(e*a*w+e*b*p+c*S*h)=e*(a*w*w+b*w*p+c*p*p) := by grind

theorem pinwheel_polynomial (u : Int) :
    k4Poly 5 1 1 1 1 u=3*(5*u*u-5*u+1) := by unfold k4Poly; grind

theorem pinwheel_v (u : Int) :
    (1-u)*(5*u-1)-u= -(5*u*u-5*u+1) := by grind

theorem pinwheel_center (u : Int) :
    5*(2*u-1)*(2*u-1)-1=4*(5*u*u-5*u+1) := by grind

theorem pinwheel_outer (u : Int) : 5*u*(1-u)-1= -(5*u*u-5*u+1) := by grind

theorem six_central_double (u : Int) :
    k4Poly 6 1 1 1 2 u=4*(6*u*u-6*u+1) := by unfold k4Poly; grind

theorem six_outer_double (u : Int) :
    k4Poly 6 2 1 1 1 u=24*u*u-29*u+8 := by unfold k4Poly; grind

theorem six_outer_C (u : Int) :
    24*(1-u)*(1-u)-19*(1-u)+3=24*u*u-29*u+8 := by grind

theorem six_outer_D (u v : Int) (hv : (6*u-2)*v=u)
    (hu : 24*u*u-29*u+8=0) (hn : 6*u-2 ≠ 0) :
    18*v*v-19*v+4=0 := by
  have hz : (6*u-2)*(6*u-2)*(18*v*v-19*v+4)=0 := by grind
  have hh : (6*u-2)*(6*u-2) ≠ 0 := by
    exact fun h => (Int.mul_eq_zero.mp h).elim hn hn
  exact (Int.mul_eq_zero.mp hz).resolve_left hh

theorem six_outer_E (v : Int) :
    18*(1-v)*(1-v)-17*(1-v)+3=18*v*v-19*v+4 := by grind

theorem six_outer_F (u v : Int) (hv : (6*u-2)*v=u)
    (hu : 24*u*u-29*u+8=0) (hn : 6*u-2 ≠ 0) :
    72*(u-v)*(u-v)-11*(u-v)-12=0 := by
  have hz : (6*u-2)*(6*u-2)*(72*(u-v)*(u-v)-11*(u-v)-12)=0 := by grind
  have hh : (6*u-2)*(6*u-2) ≠ 0 := by
    exact fun h => (Int.mul_eq_zero.mp h).elim hn hn
  exact (Int.mul_eq_zero.mp hz).resolve_left hh

end RankThreeCorner67

#print axioms RankThreeCorner67.rank_gate
#print axioms RankThreeCorner67.series_left
#print axioms RankThreeCorner67.series_right
#print axioms RankThreeCorner67.k4_elimination
#print axioms RankThreeCorner67.k4_expansion
#print axioms RankThreeCorner67.k4_forbidden_zero
#print axioms RankThreeCorner67.k4_forbidden_one
#print axioms RankThreeCorner67.k4_degenerate_identity
#print axioms RankThreeCorner67.quadratic_to_line
#print axioms RankThreeCorner67.pinwheel_polynomial
#print axioms RankThreeCorner67.pinwheel_v
#print axioms RankThreeCorner67.pinwheel_center
#print axioms RankThreeCorner67.pinwheel_outer
#print axioms RankThreeCorner67.six_central_double
#print axioms RankThreeCorner67.six_outer_double
#print axioms RankThreeCorner67.six_outer_C
#print axioms RankThreeCorner67.six_outer_D
#print axioms RankThreeCorner67.six_outer_E
#print axioms RankThreeCorner67.six_outer_F
