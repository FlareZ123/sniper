import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SignReserve107

/-- Weak compositions of s into n labelled parts. -/
def compositions : Nat → Nat → List (List Nat)
  | 0, s => if s = 0 then [[]] else []
  | n+1, s => (List.range (s+1)).flatMap fun k =>
      (compositions n (s-k)).map (fun xs => k :: xs)

def parityDot (a b : Nat) : Nat :=
  ((List.range 4).map (fun i => ((a / 2^i) % 2) * ((b / 2^i) % 2))).sum % 2

def support (es : List Nat) : List Nat :=
  (List.range es.length).filter (fun i => es[i]! != 0)

def oddXor (es : List Nat) : Nat :=
  ((List.range es.length).filter (fun i => es[i]! % 2 == 1)).foldl Nat.xor 0

def hCoeff (es : List Nat) : Nat :=
  (es.map (fun e => e * (e-1))).sum

def constantMaskCount (es : List Nat) : Nat :=
  ((List.range 15).map (·+1)).countP (fun ell =>
    let ss := support es
    ss.all (fun a => parityDot ell a == 0) ||
    ss.all (fun a => parityDot ell a == 1))

/-- Literal coefficient test on every degree-six monomial in eight labels
    contained in the three-dimensional affine hyperplane of F_2^4. -/
def rankThreeCheck : Bool :=
  (compositions 8 6).all (fun es =>
    oddXor es != 0 || (hCoeff es == 2 * constantMaskCount es && hCoeff es >= 2))

theorem rankThreeCoefficients : rankThreeCheck = true := by decide

/-- Three nonzero annihilating functionals remain for rank two. -/
def rankTwoCheck : Bool :=
  (compositions 4 6).all (fun es =>
    oddXor es != 0 || (hCoeff es == 2 * constantMaskCount es && hCoeff es >= 6))

theorem rankTwoCoefficients : rankTwoCheck = true := by decide

/-- The projective four-, eight-, and sixteen-direction sparse costs. -/
theorem reserveCosts :
    16 = 4 * (3+1) ∧ 16 = 8 * (1+1) ∧ 16 = 16 * (0+1) := by decide

theorem projectionCapacity (m : Nat) (h : m ≤ 6) : m*(m-1)/2 ≤ 15 := by
  have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 := by omega
  rcases hm with h0|h1|h2|h3|h4|h5|h6 <;> subst m <;> decide

theorem projectionCapacityFour (m : Nat) (h : m ≤ 4) : m*(m-1)/2 < 7 := by
  have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases hm with h0|h1|h2|h3|h4 <;> subst m <;> decide

/-- Two shape groups each with effective cost at most eight fit the budget. -/
theorem twoGroups (a b : Nat) (ha : a ≤ 8) (hb : b ≤ 8) : a+b ≤ 16 := by omega

#print axioms rankThreeCoefficients
#print axioms rankTwoCoefficients
#print axioms reserveCosts
#print axioms projectionCapacity
#print axioms projectionCapacityFour
#print axioms twoGroups

end SignReserve107
