import Std

/-! Rational polynomial cores for the global directional pencil of a
3-by-3 Hermitian quaternionic matrix. These are polynomial identities,
so clearing denominators transfers the identities to real coefficients.
Spectral and quaternionic matrix arguments are in the manuscript. -/
namespace QuaternionGlobal29

structure V where
  x : Rat
  y : Rat
  z : Rat

structure Sym where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  e : Rat
  f : Rat
  -- [a d e; d b f; e f c]

def add (u v : V) : V := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def sub (u v : V) : V := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩
def smul (a : Rat) (u : V) : V := ⟨a*u.x,a*u.y,a*u.z⟩
def dot (u v : V) : Rat := u.x*v.x+u.y*v.y+u.z*v.z
def normSq (u : V) : Rat := dot u u
def cross (u v : V) : V := ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩
def applyS (L : Sym) (u : V) : V := ⟨L.a*u.x+L.d*u.y+L.e*u.z,L.d*u.x+L.b*u.y+L.f*u.z,L.e*u.x+L.f*u.y+L.c*u.z⟩
def tr (L : Sym) : Rat := L.a+L.b+L.c
def trSq (L : Sym) : Rat := L.a^2+L.b^2+L.c^2+2*(L.d^2+L.e^2+L.f^2)
def e2 (L : Sym) : Rat := L.a*L.b+L.a*L.c+L.b*L.c-L.d^2-L.e^2-L.f^2
def det (L : Sym) : Rat := L.a*L.b*L.c+2*L.d*L.e*L.f-L.a*L.f^2-L.b*L.e^2-L.c*L.d^2

def theta (w u v : V) : Rat := dot w (cross u v)
def eta (L : Sym) (w u v : V) : Rat := dot (cross u v) (applyS L w)

-- The skew matrix K(w) acts on v as v cross w.
theorem crossNorm (u v : V) : normSq (cross u v) = normSq u * normSq v - (dot u v)^2 := by
  cases u; cases v
  simp [normSq, dot, cross]
  grind

theorem tripleCycle (w u v : V) : dot u (cross v w) = theta w u v := by
  cases w; cases u; cases v
  simp [theta, dot, cross]
  grind

theorem symTraceIdentity (L : Sym) : (tr L)^2-2*e2 L=trSq L := by
  cases L
  simp [tr,e2,trSq]
  grind

theorem mixedSkew (L : Sym) (w u v : V) :
    dot (applyS L u) (cross v w) - dot (applyS L v) (cross u w) = tr L * theta w u v - eta L w u v := by
  cases L; cases w; cases u; cases v
  simp [dot,cross,applyS,tr,theta,eta]
  grind

-- q1 and q2 are b* (L - iK(w)) b and b* (L - iK(w))^2 b.
def q1 (L : Sym) (w u v : V) : Rat := dot u (applyS L u)+dot v (applyS L v)+2*dot u (cross v w)
def q2 (L : Sym) (w u v : V) : Rat := normSq (add (applyS L u) (cross v w)) + normSq (sub (applyS L v) (cross u w))

theorem normAdd (u v : V) : normSq (add u v)=normSq u+normSq v+2*dot u v := by
  cases u; cases v; simp [normSq,add,dot]; grind

theorem normSub (u v : V) : normSq (sub u v)=normSq u+normSq v-2*dot u v := by
  cases u; cases v; simp [normSq,sub,dot]; grind

theorem q1Simplify (L : Sym) (w u v : V) : q1 L w u v =
    (dot w (applyS L w)+dot u (applyS L u)+dot v (applyS L v))-dot w (applyS L w)+2*theta w u v := by
  unfold q1
  rw [tripleCycle]
  grind

theorem q2Simplify (L : Sym) (w u v : V) : q2 L w u v =
    (normSq (applyS L w)+normSq (applyS L u)+normSq (applyS L v)) +2*tr L*theta w u v
    - (normSq (applyS L w) - (normSq w+normSq u+normSq v)*normSq w
        +(dot w w)^2+(dot u w)^2+(dot v w)^2+2*eta L w u v) := by
  unfold q2
  rw [normAdd,normSub,crossNorm,crossNorm]
  have h := mixedSkew L w u v
  have hw : dot w w = normSq w := rfl
  rw [hw]
  grind

-- Columns of a 3x3 matrix W; the cofactor columns are their cyclic crosses.
def matVec (a b c x : V) : V := add (add (smul x.x a) (smul x.y b)) (smul x.z c)
def cofVec (a b c x : V) : V := matVec (cross b c) (cross c a) (cross a b) x

theorem cofactorCross (a b c f g : V) :
    cross (matVec a b c f) (matVec a b c g) = cofVec a b c (cross f g) := by
  cases a; cases b; cases c; cases f; cases g
  simp [cross,matVec,cofVec,add,smul]
  congr 1 <;> grind

-- Diagonal-basis Cauchy--Binet expansion and its scalar coefficients.
def cauchyBinet (x y z a b c s : Rat) : Rat :=
  (x^2+s)*(y^2+s)*(z^2+s)
  -2*(a*(x^2+s)*(y*z+s)+b*(y^2+s)*(x*z+s)+c*(z^2+s)*(x*y+s))
  +(a*x+b*y+c*z)^2+s*(a+b+c)^2

theorem cubicExpand (x y z a b c s : Rat) : cauchyBinet x y z a b c s =
    s^3+((x+y+z)^2-2*(x*y+x*z+y*z)-2*(a+b+c))*s^2
    +((x*y+x*z+y*z-(a+b+c))^2-2*(x+y+z)*(x*y*z-(a*x+b*y+c*z))
      -4*(a*x^2+b*y^2+c*z^2))*s+(x*y*z-(a*x+b*y+c*z))^2 := by
  unfold cauchyBinet
  grind

-- The full pencil coefficient cancellation once the directional scalar
-- identities e2 = E2-h, Q = T-h, e3-q1 = R, q2 = B-J are known.
theorem directionalCancellation (s e1 E2 T h R B J : Rat) :
    s^3+(e1^2-2*(E2-h)-2*(T-h))*s^2
    +((E2-h-(T-h))^2-2*e1*R-4*(B-J))*s+R^2 =
    s^3+(e1^2-2*E2-2*T)*s^2+((E2-T)^2-2*e1*R-4*B)*s+R^2+4*s*(s*h+J) := by
  grind

-- Symmetric diagonal entries and Hermitian off-diagonal entries:
-- det(L+i K(w)) is the real part of its ordinary determinant.
def complexHermDet (L : Sym) (w : V) : Rat :=
  L.a*L.b*L.c-L.a*(L.f^2+w.x^2)-L.b*(L.e^2+w.y^2)-L.c*(L.d^2+w.z^2)
  +2*((L.d*L.f-w.z*w.x)*L.e-(L.d*w.x+w.z*L.f)*w.y)

theorem complexHermDetSimplify (L : Sym) (w : V) :
    complexHermDet L w = det L - dot w (applyS L w) := by
  cases L; cases w
  simp [complexHermDet,det,dot,applyS]
  grind

-- A rational analogue of the PSD-kernel observation: if a symmetric
-- quadratic restriction q(z+t v) is nonnegative for every t and q(z)=0,
-- its linear coefficient vanishes. Works over Q; the same proof is
-- elementary over R.
theorem nonnegativeQuadraticNoLinear (a b : Rat) (h : ∀ t : Rat, 0 <= a*t*t+2*b*t) : b=0 := by
  by_cases hb : b=0
  · exact hb
  have hab : 0 <= a := by
    have h1 := h 1
    have h2 := h (-1)
    grind
  have hd : 0 < a+1 := by grind
  have hne : a+1 != 0 := by grind
  have hden : 0 < (a+1)^2 := by
    have hprod := Rat.mul_pos hd hd
    have heq : (a+1)^2=(a+1)*(a+1) := by grind
    rwa [heq]
  have hval := h (-b/(a+1))
  have hm := Rat.mul_nonneg hval (Rat.le_of_lt hden)
  have he : (a*(-b/(a+1))*(-b/(a+1))+2*b*(-b/(a+1)))*(a+1)^2 = -(a+2)*b^2 := by grind
  rw [he] at hm
  have hb2 : 0 < b^2 := by
    have hh : b^2=b*b := by grind
    rw [hh]
    by_cases hbp : 0<b
    · exact Rat.mul_pos hbp hbp
    · have hbn : 0 < -b := by grind
      have hp := Rat.mul_pos hbn hbn
      grind
  have hprod := Rat.mul_pos (show 0<a+2 by grind) hb2
  grind

-- Numerators of the stereographic oriented orthonormal frame.
def den (x y : Rat) : Rat := 1+x^2+y^2
def stF (x y : Rat) : V := ⟨1-x^2+y^2,-2*x*y,2*x⟩
def stG (x y : Rat) : V := ⟨-2*x*y,1+x^2-y^2,2*y⟩
def stE (x y : Rat) : V := ⟨-2*x,-2*y,1-x^2-y^2⟩

theorem stereoFrame (x y : Rat) :
    normSq (stF x y) = (den x y)^2 ∧
    normSq (stG x y) = (den x y)^2 ∧
    normSq (stE x y) = (den x y)^2 ∧
    dot (stF x y) (stG x y)=0 ∧
    dot (stF x y) (stE x y)=0 ∧
    dot (stG x y) (stE x y)=0 := by
  simp [normSq,dot,stF,stG,stE,den]
  grind

theorem stereoCross (x y : Rat) :
    cross (stF x y) (stG x y) = smul (den x y) (stE x y) ∧
    cross (stG x y) (stE x y) = smul (den x y) (stF x y) ∧
    cross (stE x y) (stF x y) = smul (den x y) (stG x y) := by
  simp [cross,smul,stF,stG,stE,den]
  grind

#print axioms stereoFrame
#print axioms stereoCross
#print axioms crossNorm
#print axioms tripleCycle
#print axioms symTraceIdentity
#print axioms mixedSkew
#print axioms normAdd
#print axioms normSub
#print axioms q1Simplify
#print axioms q2Simplify
#print axioms cofactorCross
#print axioms cubicExpand
#print axioms directionalCancellation
#print axioms complexHermDetSimplify
#print axioms nonnegativeQuadraticNoLinear
end QuaternionGlobal29
