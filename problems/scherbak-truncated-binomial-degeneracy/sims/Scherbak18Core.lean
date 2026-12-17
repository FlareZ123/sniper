import Lean

/-! Independent Scherbak truncated-binomial certificate.
    No Mathlib, no sorry, no native_decide. The finite computations use
    integer coefficients of the successive-binomial-block Wronskians.
    The accompanying paper explains the passage to complex roots. -/
namespace Scherbak18

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- The degree-defect-two quadratic, with cleared positive normalization.
def linCoeff (d b u : Int) : Int := (2*d-b+1)*u-d*(b+1)
def leadCoeff (d b : Int) : Int := d*(d-b)
def q (d b u x : Int) : Int := u*(u-b) + linCoeff d b u*x + leadCoeff d b*x^2
def key (d b u : Int) : Int := (4*d+(b-1)^2)*u-d*(b+1)^2

theorem quadratic_discriminant (d b u : Int) :
    (linCoeff d b u)^2 - 4*leadCoeff d b*u*(u-b) = (u-d)*key d b u := by
  unfold linCoeff leadCoeff key
  grind

theorem quadratic_at_zero (d b u : Int) : q d b u 0 = u*(u-b) := by
  unfold q linCoeff leadCoeff
  grind

theorem quadratic_at_minus_one (d b u : Int) : q d b u (-1) = (u-d)*(u-d-1) := by
  unfold q linCoeff leadCoeff
  grind

theorem quadratic_step (d b u x : Int) :
    q d b (u+1) x - q d b u x = 2*u+1-b+(2*d-b+1)*x := by
  unfold q linCoeff leadCoeff
  grind

-- Q_u evaluated at the only possible common root of Q_u and Q_(u+1),
-- after clearing (2d-b+1)^2. This equals the next discriminant factor.
theorem adjacent_resultant_factor (d b u : Int) :
    let a := 2*d-b+1
    let v := 2*u+1-b
    a^2*u*(u-b)-a*linCoeff d b u*v+leadCoeff d b*v^2 =
      (d-u)*key d b (u+1) := by
  dsimp [linCoeff, leadCoeff, key]
  grind

-- Q_(b+1) at the preceding linear root -(b-1)/d, multiplied by d^2.
theorem boundary_resultant_factor (d b : Int) :
    d^2*(b+1) - d*linCoeff d b (b+1)*(b-1) + leadCoeff d b*(b-1)^2 =
      d*((b-1)^2-d*(b-3)) := by
  unfold linCoeff leadCoeff
  grind

theorem boundary_key (d b : Int) :
    key d b (b+1) = (b+1)*((b-1)^2-d*(b-3)) := by
  unfold key
  grind

theorem defect_two_example : q 8 5 6 (-1) = 6 ∧ key 8 5 6 = 0 := by decide

-- Pascal recursion and the ordered exponent choices of disjoint blocks.
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)

def exponentChoices (lo : Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | m::ms =>
    (List.range (m+1-lo)).flatMap fun t =>
      (exponentChoices (m+1) ms).map fun tail => (lo+t)::tail

def vandermonde : List Nat → Nat
  | [] => 1
  | a::as => (as.foldl (fun p b => p*(b-a)) 1)*vandermonde as

def nsum (l : List Nat) : Nat := l.foldl (·+·) 0

def residual (d : Nat) (ms : List Nat) : List Int :=
  if ms.isEmpty then [1] else
  let z := nsum ms.dropLast + (ms.length-1)
  let es := exponentChoices 0 ms
  let terms := es.map fun e => (nsum e-z, (vandermonde e)*(e.foldl (fun p j => p*binom d j) 1))
  (List.range (ms.getLast! + 2 - ms.length)).map fun j =>
    Int.ofNat (terms.foldl (fun acc t => if t.1 == j then acc+t.2 else acc) 0)

-- All nonempty sorted subsets are possible intermediate-degree prefixes.
def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => let r := subsets as; r ++ r.map (a::·)

def prefixes (d : Nat) : List (List Nat) := (subsets (List.range d)).filter (!·.isEmpty)

def eval (a : List Int) (x : Int) : Int := a.foldr (fun c z => c+x*z) 0

def derivative (a : List Int) : List Int :=
  (a.zipIdx).drop 1 |>.map (fun (c,i) => c * Int.ofNat i)

-- Homogenized evaluation q^degree f(p/q) for a nonzero polynomial f.
def evalHom (a : List Int) (p q : Int) : Int :=
  (a.zipIdx).foldl (fun v (c,i) => v+c*p^i*q^(a.length-1-i)) 0

-- Direct root and derivative numerators, computed from the actual
-- truncated-binomial coefficient definitions (not supplied Wronskians).
theorem author_witness :
    let a := residual 9 [1,2,3]
    let b := residual 9 [1,2,3,5]
    let full := residual 9 [1,2,3,5,9]
    evalHom a (-1) 3 = 0 ∧ evalHom b (-1) 3 = 0 ∧
      evalHom (derivative b) (-1) 3 = 0 ∧ evalHom full (-1) 3 != 0 := by decide

theorem smaller_witness :
    let a := residual 8 [1,2,3,4]
    let b := residual 8 [1,2,3,4,6]
    let full := residual 8 [1,2,3,4,6,8]
    let full2 := residual 8 [1,2,3,4,6,7,8]
    evalHom a (-1) 2 = 0 ∧ evalHom b (-1) 2 = 0 ∧
      evalHom (derivative b) (-1) 2 = 0 ∧
      evalHom full (-1) 2 != 0 ∧ evalHom full2 (-1) 2 != 0 := by decide

#print axioms quadratic_discriminant
#print axioms quadratic_at_zero
#print axioms quadratic_at_minus_one
#print axioms quadratic_step
#print axioms adjacent_resultant_factor
#print axioms boundary_resultant_factor
#print axioms boundary_key
#print axioms defect_two_example
#print axioms author_witness
#print axioms smaller_witness
end Scherbak18
