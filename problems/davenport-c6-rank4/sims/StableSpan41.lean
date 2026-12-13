import Lean
open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace StableSpan41
variable {R : Type} [CommRing R]

/-- The common-third exchange identity, with no division by a ring factor. -/
theorem commonThird (E x y z : R) :
  (E*(y+z)-E*(x+z))*z = E*(x+z)*y-E*(y+z)*x := by grind

/-- Three independent singleton exchanges give the three-difference product. -/
theorem cubeDifference (E a b c a' b' c' : R) :
    E*a*b*c-E*a'*b*c-E*a*b'*c-E*a*b*c'
      + E*a'*b'*c+E*a'*b*c'+E*a*b'*c'-E*a'*b'*c'
      = E*(a-a')*(b-b')*(c-c') := by grind

/-- A stable mixed derivative annihilating the next chord also kills the
    squared contraction of the previous derivative. -/
theorem squaredTransport (G H d a : R) (h : G*d=H*a) (hz : H*d=0) :
    G*d*d=0 := by
  calc
    G*d*d = H*a*d := by rw [h]
    _ = (H*d)*a := by grind
    _ = 0 := by rw [hz]; grind

/-- Rank-one mixed derivatives are harmless for the original two-chord
    contraction when either paired sum is in the radical. -/
theorem twoChordZero (F G H d e a b : R) (h1 : F*d=G*a)
    (h2 : G*e=H*b) (hz : H*a=0 ∨ H*b=0) : F*d*e=0 := by
  have h : F*d*e = H*b*a := by
    calc
      F*d*e = G*a*e := by rw [h1]
      _ = (G*e)*a := by grind
      _ = H*b*a := by rw [h2]
  rcases hz with hza | hzb
  · have hh : H*b*a=(H*a)*b := by grind
    rw [h,hh,hza]; grind
  · rw [h,hzb]; grind

-- The rank-two tensor with a double geometric root is
-- B(u,v,w)=a(u)a(v)b(w)+a(u)b(v)a(w)+b(u)a(v)a(w).
def dbl (a b c d e f : R) : R := a*c*f+a*d*e+b*c*e

theorem doubleRootTwoZero (b d e f : R) : dbl (0:R) b 0 d e f=0 := by
  unfold dbl; grind

theorem doubleRootThirdZero (a b c d f u v : R)
    (hu : a*u=1) (hv : c*v=1) (h : dbl a b c d 0 f=0) : f=0 := by
  unfold dbl at h
  have hz : a*c*f=0 := by grind
  have hh : (u*v)*(a*c*f)=(a*u)*(c*v)*f := by grind
  rw [hz,hu,hv] at hh
  grind

-- Exact parity relation for a complementary pair of triples in a six-set.
-- We encode intersection parity by sign bits and verify all eight subsets
-- of a three-type derivative, and all memberships of the complementary triple.
def parity (n : Nat) : Nat := n % 2

theorem complementParity :
  (List.range 4).all (fun n => (List.range (n+1)).all fun j =>
    (parity n == 0) == (parity j == parity (n-j))) = true := by decide

theorem oddTripleMembership :
  (List.range 4).all (fun n => parity n == 0 || n == 1 || n == 3) = true := by decide

theorem oddPairMembership :
  (List.range 3).all (fun n => parity n == 0 || n == 1) = true := by decide

-- The four-dimensional, four-independent-chord argument: every degree-three
-- basis monomial has either a factor in a chosen killed pair or repeats a
-- coordinate outside that pair.
def allTriples : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap fun i => (List.range 4).flatMap fun j =>
    (List.range 4).map fun k => (i,j,k)

theorem twoKilledPigeonhole :
  ((List.range 4).all fun a => (List.range 4).all fun b => a == b ||
    allTriples.all (fun (i,j,k) => i == a || i == b || j == a || j == b ||
      k == a || k == b || i == j || i == k || j == k)) = true := by decide

#print axioms commonThird
#print axioms cubeDifference
#print axioms squaredTransport
#print axioms twoChordZero
#print axioms doubleRootTwoZero
#print axioms doubleRootThirdZero
#print axioms complementParity
#print axioms oddTripleMembership
#print axioms oddPairMembership
#print axioms twoKilledPigeonhole
end StableSpan41
