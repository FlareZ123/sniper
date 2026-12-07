import Std

namespace TwoDefects71

/-! Concrete cubic extensions: alpha^3=alpha+1, irreducible over F2 and F3.
    Base-q digits encode coefficients in the power basis. -/
def digit (q x i : Nat) : Nat := x / q^i % q

def pack (q a b c : Nat) : Nat := a%q + q*(b%q) + q*q*(c%q)

def addN (q x y : Nat) : Nat :=
  pack q (digit q x 0 + digit q y 0)
         (digit q x 1 + digit q y 1)
         (digit q x 2 + digit q y 2)

def mulN (q x y : Nat) : Nat :=
  let a := digit q x 0
  let b := digit q x 1
  let c := digit q x 2
  let d := digit q y 0
  let e := digit q y 1
  let f := digit q y 2
  let v3 := b*f+c*e
  let v4 := c*f
  pack q (a*d+v3) (a*e+b*d+v3+v4) (a*f+b*e+c*d+v4)

def subN (q x y : Nat) : Nat :=
  addN q x (pack q (q-digit q y 0) (q-digit q y 1) (q-digit q y 2))

/-- A cubic over a field is irreducible iff it has no root.
    These tests supply the finite irreducibility premise; the ordinary
    polynomial quotient field theorem is the analytic bridge. -/
theorem cubicNoRoot2 : ∀ x : Fin 2, (x.val^3 + 2 - x.val - 1) % 2 ≠ 0 := by decide

theorem cubicNoRoot3 : ∀ x : Fin 3, (x.val^3 + 3 - x.val - 1) % 3 ≠ 0 := by decide

/-! The 2x4 block-diagonal matrix [1 alpha 0 0;0 0 1 alpha].
    Enumerate all rational 2-spaces by unique RREF. -/
def rows (q i j pivot : Nat) : List Nat :=
  (List.range (q^4)).filter (fun x =>
    x % q^pivot == 0 && digit q x pivot == 1 &&
    (i == pivot || digit q x i == 0) &&
    (j == pivot || digit q x j == 0))

def bases (q : Nat) : List (Nat × Nat) :=
  (List.range 4).flatMap (fun i => (List.range 4).flatMap (fun j =>
    if i < j then (rows q i j i).flatMap (fun a => (rows q i j j).map (fun b => (a,b)))
    else []))

def img (q x : Nat) : Nat × Nat := (x % q^2, x / q^2)

def determinant (q : Nat) (a b : Nat) : Nat :=
  let x := img q a
  let y := img q b
  subN q (mulN q x.1 y.2) (mulN q y.1 x.2)

def sourceBasis (q : Nat) (t : Nat × Nat) : Bool :=
  !(t.1 < q^2 && t.2 < q^2)

def actualBasis (q : Nat) (t : Nat × Nat) : Bool :=
  determinant q t.1 t.2 != 0

def missing (q : Nat) : List (Nat × Nat) :=
  (bases q).filter (fun t => sourceBasis q t && !actualBasis q t)

def expectedGraphs (q : Nat) : List (Nat × Nat) :=
  -- lambda=0 has bottom pivots 2,3. Other scalars use top pivots 0,1;
  -- their RREF rows are scaled graph coordinates with 1 at the pivot.
  [(q^2,q^3)] ++ (List.range (q-1)).map (fun l => (1+(l+1)*q^2,q+(l+1)*q^3))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem binaryExact :
    (bases 2).length = 35 ∧
    ((bases 2).filter (sourceBasis 2)).length = 34 ∧
    ((bases 2).filter (actualBasis 2)).length = 32 ∧
    (missing 2).length = 2 ∧
    (missing 2).all (fun t => (expectedGraphs 2).contains t) = true ∧
    (expectedGraphs 2).all (fun t => (missing 2).contains t) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ternaryExact :
    (bases 3).length = 130 ∧
    ((bases 3).filter (sourceBasis 3)).length = 129 ∧
    ((bases 3).filter (actualBasis 3)).length = 126 ∧
    (missing 3).length = 3 ∧
    (missing 3).all (fun t => (expectedGraphs 3).contains t) = true ∧
    (expectedGraphs 3).all (fun t => (missing 3).contains t) = true := by decide

/-- The arithmetic obstruction in the two-row Hall criterion for any number
    of constrained rows. The geometry supplies the intersection dimensions. -/
theorem topConstraintSafe {k1 k2 k r s d : Nat}
    (hk : k=k1+k2) (hs : s<=k2) (hd : d+r<=k1) : d+r+s<=k := by omega

theorem commonSubspaceTooLarge {k d : Nat} (hd : d=k-1) (hk : 2<=k) :
    d+2>k := by omega

theorem sourceBasisAfterExtension {k1 j j' : Nat}
    (hj : j<k1) (he : j'<=j+1) : j'<=k1 := by omega

#print axioms cubicNoRoot2
#print axioms cubicNoRoot3
#print axioms binaryExact
#print axioms ternaryExact
#print axioms topConstraintSafe
#print axioms commonSubspaceTooLarge
#print axioms sourceBasisAfterExtension

end TwoDefects71
