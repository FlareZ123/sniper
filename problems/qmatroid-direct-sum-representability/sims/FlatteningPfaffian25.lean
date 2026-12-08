import Lean
open Lean.Grind

/-! Polynomial identities underlying the exact quadratic-pencil test for
    four-way determinant tensors; over arbitrary commutative rings. -/
namespace FlatteningPfaffian25
variable {F : Type} [CommRing F]
abbrev V (F : Type) := F × F × F × F
abbrev B (F : Type) := F × F × F × F × F × F

def wedge (a b : V F) : B F :=
  (a.1*b.2.1-a.2.1*b.1, a.1*b.2.2.1-a.2.2.1*b.1,
   a.1*b.2.2.2-a.2.2.2*b.1, a.2.1*b.2.2.1-a.2.2.1*b.2.1,
   a.2.1*b.2.2.2-a.2.2.2*b.2.1, a.2.2.1*b.2.2.2-a.2.2.2*b.2.2.1)

def pf (a : B F) : F :=
  a.1*a.2.2.2.2.2 - a.2.1*a.2.2.2.2.1 + a.2.2.1*a.2.2.2.1

def pair (a b : B F) : F :=
  a.1*b.2.2.2.2.2 + a.2.2.2.2.2*b.1 - a.2.1*b.2.2.2.2.1 - a.2.2.2.2.1*b.2.1 +
  a.2.2.1*b.2.2.2.1 + a.2.2.2.1*b.2.2.1

def badd (a b : B F) : B F :=
  (a.1+b.1, a.2.1+b.2.1, a.2.2.1+b.2.2.1, a.2.2.2.1+b.2.2.2.1,
   a.2.2.2.2.1+b.2.2.2.2.1, a.2.2.2.2.2+b.2.2.2.2.2)

def bscale (x : F) (a : B F) : B F :=
  (x*a.1, x*a.2.1, x*a.2.2.1, x*a.2.2.2.1, x*a.2.2.2.2.1, x*a.2.2.2.2.2)

def mixed (a b c d : V F) (x y z w : F) : B F :=
  badd (badd (bscale x (wedge a c)) (bscale y (wedge b c)))
       (badd (bscale z (wedge a d)) (bscale w (wedge b d)))

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 20000 in
theorem mixedDet (a b c d : V F) (v : B F) :
  pair (wedge a c) v * pair (wedge b d) v - pair (wedge b c) v * pair (wedge a d) v =
  pair (wedge a b) v * pair (wedge c d) v - pair (wedge a b) (wedge c d) * pf v := by
  simp [pair,wedge,pf]
  <;> grind

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 20000 in
theorem pfMixed (a b c d : V F) (x y z w : F) :
  pf (mixed a b c d x y z w) = -(pair (wedge a b) (wedge c d))*(x*w-y*z) := by
  simp [pf,mixed,badd,bscale,pair,wedge]
  <;> grind

set_option maxHeartbeats 10000000 in
theorem factorIdentity (a b c d e f g h : V F) (x y z w : F) :
  let v := mixed e f g h x y z w
  pair (wedge a c) v * pair (wedge b d) v - pair (wedge b c) v * pair (wedge a d) v -
      pair (wedge a b) (wedge c d) * pair (wedge e f) (wedge g h) * (x*w-y*z) =
    pair (wedge a b) v * pair (wedge c d) v := by
  dsimp
  rw [mixedDet,pfMixed]
  grind

#print axioms mixedDet
#print axioms pfMixed
#print axioms factorIdentity
end FlatteningPfaffian25
