import Lean

/-! Cleared scalar identities for omitted-degree cubics and the infinite
    generalized-pentagonal triple-root construction. This file checks the
    algebraic core; the divided-difference/Wronskian bridge is proved in
    the accompanying mathematical note. -/
namespace ScherbakTriple18
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def p (a b c j : Int) : Int := (a-j)*(b-j)*(c-j)
def u (a b c : Int) : Int := a+b+c-3
def v (a b c : Int) : Int := a*b+a*c+b*c-a-b-c+1
def w (a b c : Int) : Int := a*b*c

theorem diff1 (a b c : Int) : p a b c 0-p a b c 1=v a b c := by unfold p v; grind
theorem diff2 (a b c : Int) : p a b c 0-2*p a b c 1+p a b c 2=2*u a b c := by unfold p u; grind
theorem diff3 (a b c : Int) : p a b c 0-3*p a b c 1+3*p a b c 2-p a b c 3=6 := by unfold p; grind

def R (a b c h z : Int) : Int := h*(h+1)*(h+2)+u a b c*h*(h+1)*z+v a b c*h*z^2+w a b c*z^3

theorem centerCoeffs (a b c : Int) (hs : a+c=2*b+3) (hp : a*c=(b-1)*(b-2)) :
  u a b c=3*b ∧ v a b c=3*b*(b-1) ∧ w a b c=b*(b-1)*(b-2) := by
  unfold u v w
  have h1 : a*b+b*c=b*(a+c) := by grind
  have h2 : a*b*c=b*(a*c) := by grind
  grind

theorem centerTriple (a b c z : Int) (hs : a+c=2*b+3) (hp : a*c=(b-1)*(b-2)) :
  R a b c (b-2) z=b*(b-1)*(b-2)*(1+z)^3 := by
  rcases centerCoeffs a b c hs hp with ⟨hu,hv,hw⟩
  unfold R
  rw [hu,hv,hw]
  grind

-- Converse: matching cubic coefficients for a triple root at z=-1
-- forces h=b-2 when b is the middle omitted-distance root.
theorem centerMissingFactor (a b c h t : Int)
  (hu : u a b c=3*(h+2)) (hv : v a b c=3*(h+1)*(h+2))
  (hw : w a b c=h*(h+1)*(h+2)) :
  (t-a)*(t-b)*(t-c)=(t-(h+2))*(t^2-(2*h+7)*t+h*(h+1)) := by
  unfold u v w at *
  have he : a*b+a*c+b*c=3*(h+1)*(h+2)+a+b+c-1 := by omega
  grind

theorem centerDiscriminant (b : Int) : (2*b+3)^2-4*(b-1)*(b-2)=24*b+1 := by grind

def P2 (n e : Int) : Int := n*(3*n+e)
def P (n e : Int) : Int := P2 n e/2

theorem P2even (n e : Int) (he : e = -1 ∨ e=1) : P2 n e%2=0 := by
  unfold P2
  rw [Int.mul_emod,Int.add_emod,Int.mul_emod]
  have hn : n%2=0 ∨ n%2=1 := by omega
  rcases he with rfl|rfl <;> rcases hn with hh|hh <;> simp [hh] <;> omega

theorem Pdouble (n e : Int) (he : e=-1 ∨ e=1) : 2*P n e=P2 n e := by
  have h := P2even n e he
  unfold P
  omega

theorem Psum (n e : Int) : P2 n e+P2 (n-2) e=2*P2 (n-1) e+6 := by unfold P2; grind

theorem Pprod (n e : Int) (he : e=-1 ∨ e=1) :
  P2 n e * P2 (n-2) e=(P2 (n-1) e-2)*(P2 (n-1) e-4) := by
  rcases he with rfl|rfl <;> unfold P2 <;> grind

theorem pentagonalIdentities (n e : Int) (he : e=-1 ∨ e=1) :
  P n e + P (n-2) e=2*P (n-1) e+3 ∧
  P n e * P (n-2) e=(P (n-1) e-1)*(P (n-1) e-2) := by
  have ha := Pdouble n e he
  have hb := Pdouble (n-1) e he
  have hc := Pdouble (n-2) e he
  have hs := Psum n e
  have hp := Pprod n e he
  constructor
  · omega
  · rw [← ha,← hb,← hc] at hp
    grind

theorem pentagonalTriple (n e z : Int) (he : e=-1 ∨ e=1) :
  R (P n e) (P (n-1) e) (P (n-2) e) (P (n-1) e-2) z =
  P (n-1) e*(P (n-1) e-1)*(P (n-1) e-2)*(1+z)^3 := by
  rcases pentagonalIdentities n e he with ⟨hs,hp⟩
  exact centerTriple _ _ _ _ hs hp

theorem Pstep (n e : Int) (he : e=-1 ∨ e=1) :
  2*(P n e-P (n-1) e)=6*n+e-3 := by
  have ha := Pdouble n e he
  have hb := Pdouble (n-1) e he
  unfold P2 at *
  grind

theorem pentagonalValid (n e : Int) (hn : n>=3) (he : e=-1 ∨ e=1) :
  0<P (n-2) e ∧ P (n-2) e<P (n-1) e ∧ P (n-1) e<P n e ∧ 0<P (n-1) e-2 := by
  have he1 : -1<=e := by omega
  have hc := Pdouble (n-2) e he
  have hb := Pdouble (n-1) e he
  have hs1 := Pstep (n-1) e he
  have hs1' : 2*(P (n-1) e-P (n-2) e)=6*(n-1)+e-3 := by
    simpa [show n-1-1=n-2 by omega] using hs1
  have hs2 := Pstep n e he
  have hp := Int.mul_pos (show 0<n-2 by omega) (show 0<3*(n-2)+e by omega)
  have hq : 2*5 <= (n-1)*5 := Int.mul_le_mul_of_nonneg_right (by omega) (by decide)
  have hr : (n-1)*5 <= (n-1)*(3*(n-1)+e) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  unfold P2 at hc hb
  omega

theorem example15 (z : Int) : R 12 5 1 3 z=60*(1+z)^3 := by
  exact centerTriple 12 5 1 z (by decide) (by decide)

-- Separation of the two consecutive-binomial-ratio annuli in the
-- coprimality argument; denominators are positive for d>=k+2.
theorem annulusGap (d k : Int) (hd : d>=k+2) (hk : k>=1) :
  (k+2)*(d-k+1)-k*(d-k-1)=2*(d+1) ∧
  k*(d-k-1)<(k+2)*(d-k+1) := by
  have h : (k+2)*(d-k+1)-k*(d-k-1)=2*(d+1) := by grind
  exact ⟨h,by omega⟩

#print axioms diff1
#print axioms diff2
#print axioms diff3
#print axioms centerCoeffs
#print axioms centerTriple
#print axioms centerMissingFactor
#print axioms centerDiscriminant
#print axioms P2even
#print axioms Pdouble
#print axioms Psum
#print axioms Pprod
#print axioms pentagonalIdentities
#print axioms pentagonalTriple
#print axioms Pstep
#print axioms pentagonalValid
#print axioms example15
#print axioms annulusGap
end ScherbakTriple18
