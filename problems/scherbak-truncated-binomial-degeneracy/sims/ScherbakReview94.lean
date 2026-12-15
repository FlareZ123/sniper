import Lean

/- Independent finite certificate for Scherbak (2005), section 6.1.
   Coefficients of unnormalized ordinary derivatives over Z.
   The general complex-polynomial / flag bridge is proved in the review. -/
namespace ScherbakReview94

abbrev Poly := List Int
def coeff (p : Poly) (i : Nat) : Int := p[i]?.getD 0

def add (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)

def neg (p : Poly) : Poly := p.map (fun x => -x)
def mul (p q : Poly) : Poly :=
  if p.isEmpty || q.isEmpty then [] else
  (List.range (p.length + q.length - 1)).map fun i =>
    ((List.range (i+1)).map fun j => coeff p j * coeff q (i-j)).foldl (· + ·) 0

def deriv (p : Poly) : Poly :=
  (List.range (p.length - 1)).map (fun i => (Int.ofNat (i+1)) * coeff p (i+1))
def iterDeriv : Nat → Poly → Poly
  | 0, p => p
  | n+1, p => iterDeriv n (deriv p)

-- Pascal recursion, not a pre-entered list of polynomial coefficients.
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => binom n k + binom n (k+1)

def trunc (d m : Nat) : Poly := (List.range (m+1)).map fun j => Int.ofNat (binom d j)

def eraseIndex (j : Nat) (xs : List α) : List α := xs.take j ++ xs.drop (j+1)

-- Laplace expansion. Fuel equals matrix dimension.
def det : Nat → List (List Poly) → Poly
  | 0, _ => [1]
  | _n+1, [] => []
  | n+1, row::rest =>
    (List.range (n+1)).foldl (fun acc j =>
      let term := mul (row[j]?.getD []) (det n (rest.map (eraseIndex j)))
      add acc (if j % 2 = 0 then term else neg term)) []

def wronskian (d : Nat) (degrees : List Nat) : Poly :=
  det degrees.length ((List.range degrees.length).map fun i =>
    degrees.map fun m => iterDeriv i (trunc d m))

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def scale (c : Int) (p : Poly) : Poly := p.map (c * ·)
def monomial (i : Nat) : Poly := List.replicate i 0 ++ [1]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem degrees_valid : 0 ≤ (1 : Nat) ∧ 1 < 2 ∧ 2 < 3 ∧ 3 < 5 ∧ 5 < 9 := by decide

theorem w3_identity : trim (wronskian 9 [1,2,3]) =
    scale 18144 (mul (monomial 2) [1,3]) := by decide

theorem w4_identity : trim (wronskian 9 [1,2,3,5]) =
    scale 18289152 (mul (monomial 3) (mul [1,3] [1,3])) := by decide

theorem w5_identity : trim (wronskian 9 [1,2,3,5,9]) =
    scale 221225582592 (mul (monomial 5) (trunc 5 5)) := by decide

-- Homogenized polynomial value: b^(length-1) p(a/b).
def scaledEval (p : Poly) (a b : Int) : Int :=
  ((List.range p.length).map fun j => coeff p j * a^j * b^(p.length-1-j)).foldl (· + ·) 0

theorem explicit_bad_point :
    scaledEval (trim (wronskian 9 [1,2,3])) (-1) 3 = 0 ∧
    scaledEval (trim (wronskian 9 [1,2,3,5])) (-1) 3 = 0 ∧
    scaledEval (deriv (trim (wronskian 9 [1,2,3,5]))) (-1) 3 = 0 ∧
    scaledEval (trim (wronskian 9 [1,2,3,5,9])) (-1) 3 ≠ 0 := by decide

theorem nonsingular_coordinate : (3 : Int) ≠ 0 ∧ (-1 : Int) ≠ 0 ∧ (-1 : Int) ≠ -3 := by decide

#print axioms degrees_valid
#print axioms w3_identity
#print axioms w4_identity
#print axioms w5_identity
#print axioms explicit_bad_point
#print axioms nonsingular_coordinate
end ScherbakReview94
