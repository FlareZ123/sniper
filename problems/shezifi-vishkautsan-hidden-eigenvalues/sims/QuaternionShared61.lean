import Std

namespace QuaternionShared61

structure V where
  x : Rat
  y : Rat
  z : Rat
  deriving DecidableEq

def dot (a b : V) : Rat := a.x*b.x+a.y*b.y+a.z*b.z
def cross (a b : V) : V := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def smul (r : Rat) (a : V) : V := ⟨r*a.x,r*a.y,r*a.z⟩
def add (a b : V) : V := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩

-- Cramer's dual-frame expansion, with no division.
theorem dualFrame (w u v x : V) :
    smul (dot w (cross u v)) x =
      add (add (smul (dot w x) (cross u v))
        (smul (dot u x) (cross v w))) (smul (dot v x) (cross w u)) := by
  cases w; cases u; cases v; cases x
  simp [dot,cross,smul,add,V.mk.injEq]
  refine ⟨?_,?_,?_⟩ <;> grind

-- The two complex zero conditions (z* b=0 and z^t b=0) force
-- both real parts of z to be orthogonal to both independent columns.
theorem commonZeroOrthogonal (xu xv yu yv : Rat)
    (h1 : xu+yv=0) (h2 : xv-yu=0) (h3 : xu-yv=0) (h4 : xv+yu=0) :
    xu=0 ∧ xv=0 ∧ yu=0 ∧ yv=0 := by grind

-- Both real and imaginary parts lie in the same real line, in cleared form.
theorem commonZeroLine (w u v x y : V)
    (h1 : dot u x=0) (h2 : dot v x=0)
    (h3 : dot u y=0) (h4 : dot v y=0) :
    smul (dot w (cross u v)) x = smul (dot w x) (cross u v) ∧
    smul (dot w (cross u v)) y = smul (dot w y) (cross u v) := by
  constructor
  · rw [dualFrame, h1, h2]
    cases w; cases u; cases v; cases x
    simp [dot,cross,smul,add]
    grind
  · rw [dualFrame, h3, h4]
    cases w; cases u; cases v; cases y
    simp [dot,cross,smul,add]
    grind

-- In the two-dimensional complement the adjugate numerator has imaginary
-- cross term -2 theta (theta=w*det of the two perpendicular columns).
theorem adjugateNumerator (B C w u1 u2 v1 v2 : Rat) :
    u1*(C*u1-w*v2) + v1*(C*v1+w*u2) +
    u2*(B*u2+w*v1) + v2*(B*v2-w*u1) =
    C*(u1*u1+v1*v1)+B*(u2*u2+v2*v2)-2*w*(u1*v2-u2*v1) := by grind

-- Vanishing one of the two outside masses cannot give positive radius.
theorem oneMassSquare (p q z : Rat) :
    4*(p*z+p*q)-(p+q+z)*(p+q+z) = -(z+q-p)*(z+q-p) := by grind

theorem oneMassNonpositive (p q z : Rat) :
    4*(p*z+p*q)-(p+q+z)*(p+q+z) <= 0 := by
  rw [oneMassSquare]
  have h : 0 <= (z+q-p)*(z+q-p) := by
    rcases (Rat.le_total : 0 ≤ (z+q-p) ∨ (z+q-p) ≤ 0) with hn | hn
    · exact Rat.mul_nonneg hn hn
    · have hp : 0 ≤ -(z+q-p) := by grind
      have hm := Rat.mul_nonneg hp hp
      grind
  grind

-- The two real parts differ by 2 theta / Delta, so cannot be equal.
theorem realPartGap (D a B C M theta tp tm : Rat)
    (hp : 2*D*(tp-a)=D*(B+C)-M+2*theta)
    (hm : 2*D*(tm-a)=D*(B+C)-M-2*theta) :
    D*(tp-tm)=2*theta := by grind

theorem noCommonValue (D a B C M theta tp tm : Rat)
    (hp : 2*D*(tp-a)=D*(B+C)-M+2*theta)
    (hm : 2*D*(tm-a)=D*(B+C)-M-2*theta)
    (hne : theta ≠ 0) : tp ≠ tm := by
  intro h
  have hh := realPartGap D a B C M theta tp tm hp hm
  rw [h] at hh
  grind

-- In a repeated joint eigenspace the two radii are zero. Clearing the
-- square relation by the strictly positive joint G eigenvalue avoids sqrt.
theorem planeRadiusZero (g h theta r : Rat)
    (hg : g ≠ 0) (hr : g*r=theta)
    (ht : theta*theta=g*g*h) : (g+h)-g-r*r=0 := by
  have he : g*g*(r*r-h)=0 := by grind
  grind

-- Sharp six common directions witness; S=diag(0,2,4), W=diag(4,1,4).
def Delta (a b c g : Rat) : Rat := g-(b-a)*(c-a)
def halfL (a b c g1 g2 g3 : Rat) : Rat :=
  ((b-a)+(c-a)-((c-a)*g2+(b-a)*g3)/Delta a b c g1)/2
def radius (a b c g1 g2 g3 theta : Rat) : Rat :=
  g2+g3-Delta a b c g1-
    (halfL a b c g1 g2 g3+theta/Delta a b c g1)^2

theorem sharpDeltas : Delta 0 2 4 16=8 ∧ Delta 2 4 0 1=5 ∧ Delta 4 0 2 16=8 := by decide +kernel

theorem sharpRadii :
    radius 0 2 4 16 1 16 16=23/16 ∧
    radius 0 2 4 16 1 16 (-16)=119/16 ∧
    radius 2 4 0 1 16 16 16=419/25 ∧
    radius 2 4 0 1 16 16 (-16)=419/25 ∧
    radius 4 0 2 16 16 1 16=119/16 ∧
    radius 4 0 2 16 16 1 (-16)=23/16 := by decide +kernel

theorem sharpPositive :
    0 < radius 0 2 4 16 1 16 16 ∧
    0 < radius 0 2 4 16 1 16 (-16) ∧
    0 < radius 2 4 0 1 16 16 16 ∧
    0 < radius 2 4 0 1 16 16 (-16) ∧
    0 < radius 4 0 2 16 16 1 16 ∧
    0 < radius 4 0 2 16 16 1 (-16) := by decide +kernel

end QuaternionShared61
#print axioms QuaternionShared61.dualFrame
#print axioms QuaternionShared61.commonZeroOrthogonal
#print axioms QuaternionShared61.commonZeroLine
#print axioms QuaternionShared61.adjugateNumerator
#print axioms QuaternionShared61.oneMassSquare
#print axioms QuaternionShared61.oneMassNonpositive
#print axioms QuaternionShared61.realPartGap
#print axioms QuaternionShared61.noCommonValue
#print axioms QuaternionShared61.planeRadiusZero
#print axioms QuaternionShared61.sharpDeltas
#print axioms QuaternionShared61.sharpRadii
#print axioms QuaternionShared61.sharpPositive
