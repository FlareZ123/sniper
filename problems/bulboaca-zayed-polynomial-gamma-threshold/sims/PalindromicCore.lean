import Lean

/-! Independent algebraic core for the Bulboaca--Zayed threshold review.
    Rational variables test the cleared polynomial identities/inequalities.
    Digamma, real derivatives and asymptotics are proved in the note. -/
namespace GammaReview18
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The arbitrary-real coefficient obstruction at s=1+t.
def Q (s t : Rat) : Rat := (s-1)^2+t^2*s
def Qprime (s t : Rat) : Rat := 2*(s-1)+t^2

theorem obstruction (t : Rat) : Q (1+t) t=t^2*(2+t) ∧ Qprime (1+t) t=t*(2+t) := by
  unfold Q Qprime
  constructor <;> grind

theorem obstruction_pos (s t : Rat) (hs : s>=1) (ht : t>0) : Q s t>0 := by
  unfold Q
  have h1 : (s-1)^2>=0 := by
    have h := Rat.mul_nonneg (show s-1>=0 by grind) (show s-1>=0 by grind)
    grind
  have h2 : t^2*s>0 := Rat.mul_pos (Rat.pow_pos ht) (by grind)
  grind

-- Pairwise comparison for the log derivative of symmetric monomial pairs.
theorem pair_gap (l L u v : Rat) :
  L*(v-1)*(u+1)-l*(u-1)*(v+1)=2*L*(v-u)+(L-l)*(u-1)*(v+1) := by grind

theorem pair_order (l L u v : Rat) (hl : 0<=l) (hL : l<=L) (hu : 1<=u) (hv : u<=v) :
  l*(u-1)*(v+1)<=L*(v-1)*(u+1) := by
  have h1 : 0<=2*L*(v-u) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0<=(L-l)*(u-1)*(v+1) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h := pair_gap l L u v
  grind

theorem pair_strict (l L u v : Rat) (hl : 0<=l) (hL : l<L) (hu : 1<=u) (hv : u<v) :
  l*(u-1)*(v+1)<L*(v-1)*(u+1) := by
  have h1 : 0<2*L*(v-u) := Rat.mul_pos (by grind) (by grind)
  have h2 : 0<=(L-l)*(u-1)*(v+1) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h := pair_gap l L u v
  grind

-- Scaled derivatives of q=m*v/s, v=s^m/(1+s^m).
def A (m v : Rat) : Rat := m*v*(m-1-m*v)
def Ap (m v : Rat) : Rat := m*(m-1-2*m*v)
def B (m v : Rat) : Rat := Ap m v*m*v*(1-v)-2*A m v

theorem Ap_bound (m v : Rat) (hm : 0<m) (hv : 1/2<=v) : Ap m v<= -m := by
  unfold Ap
  have h : m*(2*v-1)>=0 := Rat.mul_nonneg (by grind) (by grind)
  have h' : m*(m*(2*v-1))>=0 := Rat.mul_nonneg (by grind) h
  grind

theorem curvature (m v : Rat) (hm : 0<m) (hv : 1/2<=v) (hv1 : v<1) : B m v+2*A m v<0 := by
  have h := Ap_bound m v hm hv
  have hn : 0< -(Ap m v) := by grind
  have hp : 0< (-(Ap m v))*m*v*(1-v) := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hn hm) (by grind)) (by grind)
  unfold B
  grind

-- At a zero of D=q'-psi'(s)-psi'(T) with T>s, these are the
-- cleared inequality inputs from the termwise trigamma estimates.
theorem crossing (s T U V q2 g1 g2 : Rat)
  (hs : 0<s) (hT : s<T) (_hU : 0<U) (hV : 0<V)
  (hq : s*q2 < -2*(U+V)) (hg1 : s*g1 < 2*U) (hg2 : T*g2 < 2*V) :
  q2+g1+g2<0 := by
  by_cases hn : g2<=0
  · have hh : s*g2<=0 := Rat.mul_nonneg (show 0<=s by grind) (show 0<= -g2 by grind) |> fun h => by grind
    have hv : s*(q2+g1+g2)<0 := by grind
    by_cases h : q2+g1+g2<0
    · exact h
    · have h' : 0<=s*(q2+g1+g2) := Rat.mul_nonneg (by grind) (by grind)
      grind
  · have hh : s*g2<T*g2 := Rat.mul_lt_mul_of_pos_right hT (by grind)
    have hv : s*(q2+g1+g2)<0 := by grind
    by_cases h : q2+g1+g2<0
    · exact h
    · have h' : 0<=s*(q2+g1+g2) := Rat.mul_nonneg (by grind) (by grind)
      grind

-- Degree m>=4 endpoint inequality: q'(1)>=2 while the sum of
-- trigamma upper bounds is strictly less than 2.
theorem degree_endpoint (m : Rat) (hm : 4<=m) : m*(m-2)>=8 := by
  have h : (m-4)*(m+2)>=0 := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem trigamma_rational : (2:Rat)*(5/3)-(1+1/4+1/9)<2 := by grind

#print axioms obstruction
#print axioms obstruction_pos
#print axioms pair_gap
#print axioms pair_order
#print axioms pair_strict
#print axioms Ap_bound
#print axioms curvature
#print axioms crossing
#print axioms degree_endpoint
#print axioms trigamma_rational
end GammaReview18
