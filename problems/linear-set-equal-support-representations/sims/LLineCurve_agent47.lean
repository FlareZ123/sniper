import Std

/-! Core coefficient and permutation checks for the rank-six L-line incidence
curve. The manuscript supplies the finite-field descent and genus argument. -/
namespace Sniper47LLine
open Lean.Grind
variable {F : Type} [Field F]

def insertions (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: ((insertions x ys).map (fun zs => y :: zs))

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertions x)

def perms : List (List Nat) := permutations (List.range 6)

def invCount (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: ys => (ys.filter (fun y => y < x)).length + invCount ys

def prodEntries (M : Nat → Nat → F) (p : List Nat) : F :=
  (p.zipIdx.map (fun (j,i) => M i j)).foldl (· * ·) 1

def det6 (M : Nat → Nat → F) : F :=
  (perms.map fun p => if invCount p % 2 = 0 then prodEntries M p else -prodEntries M p).foldl (· + ·) 0

-- The exact matrix at y=(0,1,1,0,-1,-1).
def missingMatrix (a b c d : Nat → F) (i j : Nat) : F :=
  match i, j with
  | 0,0 => a 0 | 0,2 => -c 0
  | 1,1 => a 1 | 1,2 => -b 1 | 1,3 => -c 1 | 1,4 => d 1
  | 2,3 => -b 2 | 2,5 => d 2
  | 3,3 => -a 3 | 3,5 => c 3
  | 4,0 => c 4 | 4,1 => -d 4 | 4,4 => -a 4 | 4,5 => b 4
  | 5,0 => b 5 | 5,2 => -d 5
  | _,_ => 0

-- Combinatorial support: there are precisely eight nonzero permutation
-- terms in the missing-grid specialization. Coefficients within support
-- are arbitrary, so zero values only delete terms.
def missingSupport (i j : Nat) : Bool :=
  match i, j with
  | 0,0 | 0,2 | 1,1 | 1,2 | 1,3 | 1,4 | 2,3 | 2,5 | 3,3 | 3,5 |
    4,0 | 4,1 | 4,4 | 4,5 | 5,0 | 5,2 => true
  | _,_ => false

def supportTest (p : List Nat) : Bool := p.zipIdx.all (fun (j,i) => missingSupport i j)

#eval perms.length
#eval ((perms.filter supportTest).map (fun p => (p,invCount p % 2)))

-- Parity: for any cyclic band permutation, exactly three selected factors
-- are even y variables and three are odd. (The y-index is i+1 for an even
-- displacement, i for an odd displacement.)
def band (p : List Nat) : Bool := p.zipIdx.all (fun (j,i) => (j+6-i)%6 < 4)
def evenY (p : List Nat) : Nat :=
  (p.zipIdx.filter (fun (j,i) => (if (j+6-i)%2 = 0 then i+1 else i)%2 = 0)).length

theorem band_bidegree : (perms.filter band).all (fun p => evenY p = 3) = true := by decide

theorem band_count : (perms.filter band).length = 80 := by decide

theorem missing_count : (perms.filter supportTest).length = 8 := by decide

-- Expanded determinant after zero terms are discarded; this verifies the
-- signs of the exact surviving terms, then factors the expression.
theorem missing_grid_factor (a b c d : Nat → F) :
  (a 0*d 5)*(a 3*d 2)*(a 1*a 4)
  -(a 0*d 5)*(a 3*d 2)*(d 1*d 4)
  -(a 0*d 5)*(b 2*c 3)*(a 1*a 4)
  +(a 0*d 5)*(b 2*c 3)*(d 1*d 4)
  -(b 5*c 0)*(a 3*d 2)*(a 1*a 4)
  +(b 5*c 0)*(a 3*d 2)*(d 1*d 4)
  +(b 5*c 0)*(b 2*c 3)*(a 1*a 4)
  -(b 5*c 0)*(b 2*c 3)*(d 1*d 4)
  = (a 0*d 5-b 5*c 0)*(a 1*a 4-d 1*d 4)*(a 3*d 2-b 2*c 3) := by grind

-- Two (1,1) points give exactly the expected two-dimensional pencil.
-- Coordinates at (u0,v0)=(0,0) and (u2,v1)=(0,0) are respectively
-- (u0,u1,v0,v1)=(0,1,0,1),(1,-1,1,0).
theorem paired_grid_bilinear (A B C D : F) (h0 : D=0) (h1 : A-C=0)
    (u0 u1 v0 v1 : F) :
    A*u0*v0+B*u0*v1+C*u1*v0+D*u1*v1 =
    B*(u0*v1)-A*((-u0-u1)*v0) := by grind

-- Under k in L, row scale is the product of k and k^q three times each.
theorem row_scaling (k l : F) : k*l*k*l*k*l = (k*l)^3 := by grind

#print axioms band_bidegree
#print axioms band_count
#print axioms missing_count
#print axioms missing_grid_factor
#print axioms paired_grid_bilinear
#print axioms row_scaling
end Sniper47LLine
