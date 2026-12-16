import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AffineBasisReview72

/- Independent finite model of a matroid by its exact basis family. Unlike the
   author's submask-XOR independence predicate, here independence is defined
   by containment in a basis and circuits by deleting a single element. -/
def points : List Nat := List.range 8
def masks : List Nat := List.range 256
def selected (m : Nat) : List Nat := points.filter (fun i => m.testBit i)
def weight (m : Nat) : Nat := (selected m).length
def sumVector (m : Nat) : Nat := (selected m).foldl (fun x i => x ^^^ (8+i)) 0
def isBasis (m : Nat) : Bool := weight m == 4 && sumVector m != 0
def bases : List Nat := masks.filter isBasis
def submask (a b : Nat) : Bool := (a &&& b) == a
def independent (m : Nat) : Bool := bases.any (fun b => submask m b)
def erase (m i : Nat) : Nat := m ^^^ (1 <<< i)
def insert (m i : Nat) : Nat := m ||| (1 <<< i)
def exchange (b c : Nat) : Bool := points.all (fun e =>
  !b.testBit e || c.testBit e || points.any (fun f =>
    c.testBit f && !b.testBit f && isBasis (insert (erase b e) f)))
def circuit (m : Nat) : Bool :=
  !independent m && (selected m).all (fun e => independent (erase m e))

theorem exactBasisCount : bases.length = 56 := by decide
theorem allBasesRankFour : bases.all (fun b => weight b == 4) = true := by decide
theorem basisExchangeAxiom : bases.all (fun b => bases.all (exchange b)) = true := by decide
theorem exactCircuitCount : (masks.filter circuit).length = 14 := by decide
theorem everyCircuitFour : masks.all (fun m => !circuit m || weight m == 4) = true := by decide
theorem allFiveContainDependentFour : masks.all (fun m => weight m != 5 ||
    (selected m).any (fun e => !independent (erase m e))) = true := by decide

theorem divisibilityAndStrictGap :
  (12 : Nat) % 3 = 0 ∧ 24 % (12/3) = 0 ∧
  (56 : Nat)^3 = 175616 ∧ (20 : Nat)^4 = 160000 ∧ 56^3 > 20^4 := by decide

-- For every positive integer h, the exact integral direct-sum bound fails.
theorem allPositiveMultiples (h : Nat) (hh : 0 < h) :
    (20 : Nat)^(4*h) < 56^(3*h) := by
  rw [Nat.pow_mul, Nat.pow_mul]
  exact Nat.pow_lt_pow_left (by decide : (20 : Nat)^4 < 56^3) (by omega)

#print axioms exactBasisCount
#print axioms allBasesRankFour
#print axioms basisExchangeAxiom
#print axioms exactCircuitCount
#print axioms everyCircuitFour
#print axioms allFiveContainDependentFour
#print axioms divisibilityAndStrictGap
#print axioms allPositiveMultiples
end AffineBasisReview72
