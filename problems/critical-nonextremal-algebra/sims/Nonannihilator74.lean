import Std
open Lean.Grind
set_option linter.unusedSectionVars false

namespace Nonannihilator74

variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  u : R
  z : R
  deriving DecidableEq

-- A single surviving idempotent block, with arbitrary scalar actions.
theorem V.ext' {v w : V R} (hx : v.x=w.x) (hu : v.u=w.u) (hz : v.z=w.z) : v=w := by
  cases v; cases w; simp_all
def mul (k a b c eta gam del l r : R) (v w : V R) : V R :=
  ⟨k*v.x*w.x,
   a*v.x*w.x+b*v.x*w.u+c*v.u*w.x+v.u*w.u,
   eta*v.x*w.x+gam*v.x*w.u+del*v.u*w.x+l*v.x*w.z+r*v.z*w.x⟩

def sub (v w : V R) : V R := ⟨v.x-w.x,v.u-w.u,v.z-w.z⟩

def qform (k a b c : R) (v : V R) : R :=
  a*v.x*v.x+(b+c-k)*v.x*v.u+v.u*v.u

-- Exact quotient coefficient of the cubic commutator.
theorem cubic (k a b c eta gam del l r : R) (v : V R) :
    let m := mul k a b c eta gam del l r
    let w := sub (m v (m v v)) (m (m v v) v)
    w.x = 0 ∧ w.u = (b-c)*v.x*qform k a b c v := by
  dsimp [mul,sub,qform]
  constructor <;> grind

-- Commutative quotient after shifting the common e-coordinate.
theorem quartic (k a eta gam del l r : R) (v : V R) :
    let m := mul k a 0 0 eta gam del l r
    let w := sub (m (m v v) (m v v)) (m v (m v (m v v)))
    w.x = 0 ∧ w.u = a*v.x*v.x*qform k a 0 0 v := by
  dsimp [mul,sub,qform]
  constructor <;> grind

-- The zero-action block has idempotent basis u, and its z-coordinate
-- disappears after multiplying any two zero-action elements.
theorem zeroAction_mul (k a b c eta gam del l r u v z w : R) :
    mul k a b c eta gam del l r (⟨0,u,z⟩ : V R) ⟨0,v,w⟩ = ⟨0,u*v,0⟩ := by
  apply V.ext' <;> dsimp [mul] <;> grind

-- Once H extracts an idempotent (or zero), subtract the pure u part.
theorem extract_left (k a b c eta gam del l r h : R) (v : V R) :
    sub (mul k a b c eta gam del l r v ⟨0,h,0⟩)
        ⟨0,(b*v.x+v.u)*h,0⟩ = ⟨0,0,gam*v.x*h⟩ := by
  apply V.ext' <;> dsimp [mul,sub] <;> grind

theorem extract_right (k a b c eta gam del l r h : R) (v : V R) :
    sub (mul k a b c eta gam del l r ⟨0,h,0⟩ v)
        ⟨0,(c*v.x+v.u)*h,0⟩ = ⟨0,0,del*v.x*h⟩ := by
  apply V.ext' <;> dsimp [mul,sub] <;> grind

-- Left-associated nonempty powers, indexed by exponent minus one.
def power (m : V R → V R → V R) (v : V R) : Nat → V R
  | 0 => v
  | n+1 => m (power m v n) v

theorem power_zero (k a b c eta gam del l r u z : R) (n : Nat) :
    power (mul k a b c eta gam del l r) ⟨0,u,z⟩ (n+1) = ⟨0,u^(n+2),0⟩ := by
  induction n with
  | zero =>
    simp [power, zeroAction_mul, Semiring.pow_two]
  | succ n ih =>
    rw [power,ih,zeroAction_mul]
    simp [Semiring.pow_succ]

structure V2 (R : Type) where
  x : R
  u : R
  v : R
  z : R

 theorem V2.ext' {x y : V2 R} (h1 : x.x=y.x) (h2 : x.u=y.u)
    (h3 : x.v=y.v) (h4 : x.z=y.z) : x=y := by
  cases x; cases y; simp_all

def mul2 (k a b c eta gam del l r s t : R) (v w : V2 R) : V2 R :=
  ⟨k*v.x*w.x,
   a*v.x*w.x+b*v.x*w.u+c*v.u*w.x+v.u*w.u,
   a*v.x*w.x+b*v.x*w.v+c*v.v*w.x+v.v*w.v,
   eta*v.x*w.x+s*(gam*v.x*w.u+del*v.u*w.x)+t*(gam*v.x*w.v+del*v.v*w.x)+l*v.x*w.z+r*v.z*w.x⟩

def sub2 (v w : V2 R) : V2 R := ⟨v.x-w.x,v.u-w.u,v.v-w.v,v.z-w.z⟩

theorem cubic2 (k a b c eta gam del l r s t : R) (v : V2 R) :
    let m := mul2 k a b c eta gam del l r s t
    let w := sub2 (m v (m v v)) (m (m v v) v)
    w.x = 0 ∧ w.u = (b-c)*v.x*qform k a b c ⟨v.x,v.u,0⟩ ∧
      w.v = (b-c)*v.x*qform k a b c ⟨v.x,v.v,0⟩ := by
  dsimp [mul2,sub2,qform]
  refine ⟨?_,?_,?_⟩ <;> grind

theorem quartic2 (k a eta gam del l r s t : R) (v : V2 R) :
    let m := mul2 k a 0 0 eta gam del l r s t
    let w := sub2 (m (m v v) (m v v)) (m v (m v (m v v)))
    w.x = 0 ∧ w.u = a*v.x*v.x*qform k a 0 0 ⟨v.x,v.u,0⟩ ∧
      w.v = a*v.x*v.x*qform k a 0 0 ⟨v.x,v.v,0⟩ := by
  dsimp [mul2,sub2,qform]
  refine ⟨?_,?_,?_⟩ <;> grind

theorem zeroAction_mul2 (k a b c eta gam del l r s t u v z u' v' z' : R) :
    mul2 k a b c eta gam del l r s t ⟨0,u,v,z⟩ ⟨0,u',v',z'⟩ = ⟨0,u*u',v*v',0⟩ := by
  apply V2.ext' <;> dsimp [mul2] <;> grind

def power2 (m : V2 R → V2 R → V2 R) (v : V2 R) : Nat → V2 R
  | 0 => v
  | n+1 => m (power2 m v n) v

theorem power_zero2 (k a b c eta gam del l r s t u v z : R) (n : Nat) :
    power2 (mul2 k a b c eta gam del l r s t) ⟨0,u,v,z⟩ (n+1) = ⟨0,u^(n+2),v^(n+2),0⟩ := by
  induction n with
  | zero => simp [power2, zeroAction_mul2, Semiring.pow_two]
  | succ n ih =>
    rw [power2,ih,zeroAction_mul2]
    simp [Semiring.pow_succ]

-- The central coefficient of the field-power extraction is the sum of weights.
theorem extract_left2 (k a b c eta gam del l r s t h : R) (v : V2 R) :
    sub2 (mul2 k a b c eta gam del l r s t v ⟨0,h,h,0⟩)
        ⟨0,(b*v.x+v.u)*h,(b*v.x+v.v)*h,0⟩ = ⟨0,0,0,(s+t)*gam*v.x*h⟩ := by
  apply V2.ext' <;> dsimp [mul2,sub2] <;> grind

theorem extract_right2 (k a b c eta gam del l r s t h : R) (v : V2 R) :
    sub2 (mul2 k a b c eta gam del l r s t ⟨0,h,h,0⟩ v)
        ⟨0,(c*v.x+v.u)*h,(c*v.x+v.v)*h,0⟩ = ⟨0,0,0,(s+t)*del*v.x*h⟩ := by
  apply V2.ext' <;> dsimp [mul2,sub2] <;> grind

-- Literal inclusion-exclusion map for proper subalgebras, in the complement case.
def join (x y z : V2 R) : V2 R := ⟨x.x+y.x-z.x,x.u+y.u-z.u,x.v+y.v-z.v,x.z+y.z-z.z⟩
def b1 (h x u z : R) : V2 R := ⟨x,u,h*x,z⟩
def b2 (h x v z : R) : V2 R := ⟨x,h*x,v,z⟩
def b0 (h x z : R) : V2 R := ⟨x,h*x,h*x,z⟩

theorem join_coordinates (h x u v z1 z2 z0 : R) :
    join (b1 h x u z1) (b2 h x v z2) (b0 h x z0) = ⟨x,u,v,z1+z2-z0⟩ := by
  apply V2.ext' <;> dsimp [join,b1,b2,b0] <;> grind

theorem join_mul (k a b c eta gam del l r s t h x y u v u' v' z1 z2 z0 w1 w2 w0 : R) :
    let m := mul2 k a b c eta gam del l r s t
    m (join (b1 h x u z1) (b2 h x v z2) (b0 h x z0))
      (join (b1 h y u' w1) (b2 h y v' w2) (b0 h y w0)) =
    join (m (b1 h x u z1) (b1 h y u' w1))
         (m (b2 h x v z2) (b2 h y v' w2))
         (m (b0 h x z0) (b0 h y w0)) := by
  dsimp only
  rw [join_coordinates,join_coordinates]
  apply V2.ext' <;> dsimp [mul2,join,b1,b2,b0] <;> grind

theorem complement_closed (k a b c eta gam del l r s t h x y u u' z w : R)
    (root : a+(b+c-k)*h+h*h=0) :
    let p := mul2 k a b c eta gam del l r s t (b1 h x u z) (b1 h y u' w)
    p.v = h*p.x := by
  dsimp [mul2,b1]
  grind

#print axioms cubic
#print axioms quartic
#print axioms zeroAction_mul
#print axioms extract_left
#print axioms extract_right
#print axioms power_zero
#print axioms cubic2
#print axioms quartic2
#print axioms zeroAction_mul2
#print axioms power_zero2
#print axioms extract_left2
#print axioms extract_right2
#print axioms join_coordinates
#print axioms join_mul
#print axioms complement_closed

end Nonannihilator74
