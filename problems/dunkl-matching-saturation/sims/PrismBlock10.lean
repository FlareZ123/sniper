import Std
namespace PrismBlock10
variable {R : Type} [Lean.Grind.CommRing R]
structure Vec (R : Type) where
  x : R
  y : R
def br (u v : Vec R) : R := u.x*v.y-u.y*v.x
def u1 : Vec R := ⟨1,0⟩
def u2 : Vec R := ⟨0,1⟩
def u3 : Vec R := ⟨1,1⟩
def v1 (x : R) : Vec R := ⟨1+x,1⟩
def v2 (y : R) : Vec R := ⟨-1,y⟩
def v3 (z : R) : Vec R := ⟨z,1+z⟩
theorem verticals (x y z : R) :
    br u1 (v1 x)=1 ∧ br u2 (v2 y)=1 ∧ br u3 (v3 z)=1 := by
  simp [u1,u2,u3,v1,v2,v3,br]
  constructor <;> grind
theorem q12 (x y : R) :
    br (u1 : Vec R) u2 * br (v1 x) (v2 y) = 1+y+x*y := by
  simp [u1,u2,v1,v2,br]
  grind
theorem q13 (x z : R) :
    br (u1 : Vec R) u3 * br (v1 x) (v3 z) = 1+x+x*z := by
  simp [u1,u3,v1,v3,br]
  grind
theorem q23 (y z : R) :
    br (u2 : Vec R) u3 * br (v2 y) (v3 z) = 1+z+y*z := by
  simp [u2,u3,v2,v3,br]
  grind

/-- The diagonal-bilinear forms vanish on a decomposable column. -/
def q (u v : Vec R) (u' v' : Vec R) : R := br u u' * br v v'
theorem decomposableNull (u v : Vec R) : q u v u v = 0 := by
  cases u; cases v
  simp [q,br]
  grind

/-- The graded determinant multiplicity is an interlacing count;
    a single color-3 determinant requires all three colors. -/
theorem threeColorFeasible (m1 m2 m3 e12 e13 e23 : Nat) :
    (∃ r1 r2 r3 : Nat,
      r1+e12+e13+1=m1 ∧ r2+e12+e23+1=m2 ∧ r3+e13+e23+1=m3) ↔
      e12+e13<m1 ∧ e12+e23<m2 ∧ e13+e23<m3 := by
  constructor
  · rintro ⟨r1,r2,r3,h1,h2,h3⟩
    omega
  · intro h
    exact ⟨m1-(e12+e13+1),m2-(e12+e23+1),m3-(e13+e23+1),by omega,by omega,by omega⟩
#print axioms verticals
#print axioms q12
#print axioms q13
#print axioms q23
#print axioms decomposableNull
#print axioms threeColorFeasible
end PrismBlock10
