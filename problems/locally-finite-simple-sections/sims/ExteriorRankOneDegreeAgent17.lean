import Std
open Lean.Grind

namespace ExteriorRankOneDegreeAgent17
variable {R : Type} [CommRing R]
abbrev P (R : Type) := R × R

def X (a b : R) (u : P R) : P R := (a*u.1+b*u.2,u.1)
def mul (a b : R) (u v : P R) : P R := (0,2*a*u.1*v.1+b*(u.1*v.2+u.2*v.1))
def add (u v : P R) : P R := (u.1+v.1,u.2+v.2)
def sub (u v : P R) : P R := (u.1-v.1,u.2-v.2)
def scale (c : R) (u : P R) : P R := (c*u.1,c*u.2)
def Y : P R := (1,0)

-- All required degree-six and degree-seven extraction identities. The
-- analytic degree proof uses invertibility of 2 in odd characteristic.
theorem base6 (a b : R) :
    let A : P R := (a*a+b,0)
    let B : P R := (0,a)
    let C : P R := (a*b,0)
    let D : P R := (a^3,a*a+b)
    let E : P R := (0,2*a*a+b)
    mul a b Y B = (0,a*b) ∧
    sub (mul a b Y A) (scale 2 (mul a b Y B)) = (0,2*a^3) ∧
    sub (X a b C) (mul a b Y B) = (a*a*b,0) ∧
    sub (X a b E) (2*a*a*b,0) = (b*b,0) ∧
    sub (X a b D) (a*a*b+b*b,a^3) = (a^4,0) := by
  dsimp only
  simp only [mul,Y,X,sub,scale]
  repeat' apply And.intro
  all_goals apply Prod.ext <;> grind

theorem base7 (a b : R) :
    let C : P R := (a*b,0)
    let D : P R := (a^3,a*a+b)
    let E : P R := (0,2*a*a+b)
    mul a b Y C = (0,2*a*a*b) ∧
    sub (mul a b Y E) (mul a b Y C) = (0,b*b) ∧
    sub (mul a b Y D) (0,a*a*b+b*b) = (0,2*a^4) ∧
    X a b (0,a^3) = (a^3*b,0) ∧
    X a b (0,a*b) = (a*b*b,0) ∧
    sub (X a b (a^4,0)) (0,a^4) = (a^5,0) := by
  dsimp only
  simp only [mul,Y,X,sub,scale]
  repeat' apply And.intro
  all_goals apply Prod.ext <;> grind

theorem inductive_steps (a b f g : R) :
    mul a b Y (f,0) = (0,2*a*f) ∧
    mul a b Y (0,g) = (0,b*g) ∧
    X a b (0,g) = (b*g,0) ∧
    sub (X a b (f,0)) (0,f) = (a*f,0) := by
  simp only [mul,Y,X,sub]
  repeat' apply And.intro
  all_goals apply Prod.ext <;> grind

#print axioms base6
#print axioms base7
#print axioms inductive_steps
end ExteriorRankOneDegreeAgent17
