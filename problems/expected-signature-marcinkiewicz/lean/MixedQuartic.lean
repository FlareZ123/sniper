import Std

/-! Exact matrix and characteristic-polynomial certificate for the mixed
    (3,1) leading component in tensor degree four. No analytic/spectral
    or probability theorem is asserted by this module. -/
namespace SignatureMixedQuartic
abbrev Mat := List (List Int)
def ent (A : Mat) (i j : Nat) : Int := (A.getD i []).getD j 0
def tab (n : Nat) (f : Nat → Nat → Int) : Mat :=
  (List.range n).map fun i => (List.range n).map fun j => f i j
def add (n : Nat) (A B : Mat) : Mat := tab n fun i j => ent A i j + ent B i j
def sub (n : Nat) (A B : Mat) : Mat := tab n fun i j => ent A i j - ent B i j
def mul (n : Nat) (A B : Mat) : Mat := tab n fun i j =>
  ((List.range n).map fun k => ent A i k * ent B k j).foldl (· + ·) 0
def comm (n : Nat) (A B : Mat) : Mat := sub n (mul n A B) (mul n B A)
-- Column-major: I tensor A + A tensor I.
def dRep (A : Mat) : Mat :=
  let a := ent A 0 0; let b := ent A 0 1
  let c := ent A 1 0; let d := ent A 1 1
  [[2*a,b,b,0],[c,a+d,0,b],[c,0,a+d,b],[0,c,c,2*d]]

def components (n : Nat) (X Y : Mat) : Mat × Mat × Mat :=
  let Z := comm n X Y
  let U := comm n X Z
  let W := comm n X U
  let S := add n (add n (mul n (mul n X X) Z) (mul n (mul n X Z) X)) (mul n Z (mul n X X))
  let T := add n (mul n X U) (mul n U X)
  (S,T,W)

def M : Mat := [[1,-3],[1,1]]
def N : Mat := [[1,0],[0,-1]]
def Bparts := components 2 M N
def Cparts := components 4 (dRep M) (dRep N)

theorem Bparts_exact : Bparts =
  ([[0,0],[0,0]],[[-24,0],[0,24]],[[0,-72],[-24,0]]) := by decide

theorem Cparts_exact : Cparts =
  ([[0,0,0,-432],[0,0,0,0],[0,0,0,0],[48,0,0,0]],
   [[-96,72,72,0],[-24,0,0,-72],[-24,0,0,-72],[0,24,24,96]],
   [[0,-72,-72,0],[-24,0,0,-72],[-24,0,0,-72],[0,-24,-24,0]]) := by decide

-- Same polynomial evaluated at arbitrary integer parameters. The formulas
-- are polynomial identities, and therefore also hold over R or C.
def lin (n : Nat) (a b c : Int) (P : Mat × Mat × Mat) : Mat :=
  tab n fun i j => a*ent P.1 i j + b*ent P.2.1 i j + c*ent P.2.2 i j

def det2 (a b c d : Int) : Int := a*d-b*c
def det3 (a b c d e f g h i : Int) : Int :=
  a*det2 e f h i - b*det2 d f g i + c*det2 d e g h

def det4 (A : Mat) : Int :=
  let v := ent A
  v 0 0 * det3 (v 1 1) (v 1 2) (v 1 3) (v 2 1) (v 2 2) (v 2 3) (v 3 1) (v 3 2) (v 3 3)
  - v 0 1 * det3 (v 1 0) (v 1 2) (v 1 3) (v 2 0) (v 2 2) (v 2 3) (v 3 0) (v 3 2) (v 3 3)
  + v 0 2 * det3 (v 1 0) (v 1 1) (v 1 3) (v 2 0) (v 2 1) (v 2 3) (v 3 0) (v 3 1) (v 3 3)
  - v 0 3 * det3 (v 1 0) (v 1 1) (v 1 2) (v 2 0) (v 2 1) (v 2 2) (v 3 0) (v 3 1) (v 3 2)

def shift (n : Nat) (l : Int) (A : Mat) : Mat :=
  tab n fun i j => (if i = j then l else 0) - ent A i j

def char2 (l : Int) (A : Mat) : Int :=
  let S := shift 2 l A
  det2 (ent S 0 0) (ent S 0 1) (ent S 1 0) (ent S 1 1)
def char4 (l : Int) (A : Mat) : Int := det4 (shift 4 l A)

set_option maxHeartbeats 1000000 in
theorem B_char (a b c l : Int) :
  char2 l (lin 2 a b c Bparts) = l*l - 576*b*b - 1728*c*c := by
  rw [Bparts_exact]
  simp [char2, shift, tab, lin, ent, det2, List.range, List.range.loop]
  grind

set_option maxHeartbeats 3000000 in
theorem C_char (a b c l : Int) :
  char4 l (lin 4 a b c Cparts) =
    l*l*(l*l + 20736*a*a - 2304*b*b - 6912*c*c) := by
  rw [Cparts_exact]
  simp [char4, shift, tab, lin, ent, det4, det3, det2, List.range, List.range.loop]
  grind

-- Pure case b=c=0 uses a second integer representation.
def M0 : Mat := [[1,-1],[1,1]]
def B0parts := components 2 M0 N
def C0parts := components 4 (dRep M0) (dRep N)
theorem B0_exact : B0parts.1 = [[0,4],[4,0]] := by decide
theorem C0_exact : C0parts.1 = [[0,16,16,-48],[16,0,0,16],[16,0,0,16],[48,16,16,0]] := by decide
-- For the pure case the unscaled matrices suffice; scaling by nonzero a
-- multiplies both spectra by a, and the eigenvalues occur in opposite pairs.
theorem B0_char (l : Int) : char2 l B0parts.1 = l*l - 16 := by
  rw [B0_exact]
  simp [char2, shift, tab, ent, det2, List.range, List.range.loop]
set_option maxHeartbeats 1000000 in
theorem C0_char (l : Int) : char4 l C0parts.1 = l*l*(l*l+1280) := by
  rw [C0_exact]
  simp [char4, shift, tab, ent, det4, det3, det2, List.range, List.range.loop]
  grind

#print axioms Bparts_exact
#print axioms Cparts_exact
#print axioms B_char
#print axioms C_char
#print axioms B0_exact
#print axioms C0_exact
#print axioms B0_char
#print axioms C0_char
end SignatureMixedQuartic
