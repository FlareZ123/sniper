import Std

/- Finite arithmetic certificates for the exact cup-stacking formula.
   Coordinates are relative to the parent of a forest, which is not a label.
   For the unrestricted census every rooted group of size k is a translate of
   a forest of size k-1 plus the root at +k or -k. Disjoint unions give forests.
   The tight census uses the one-sidedness of every tight group. -/
namespace CupExact4

abbrev Support := List Int
abbrev State := Support × Nat

def ins (x : Int) : Support → Support
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins x ys

def canonical : Support → Support
  | [] => []
  | x :: xs => ins x (canonical xs)
def disjoint (a b : Support) : Bool := a.all (fun x => !b.contains x)
def shift (r : Int) (a : Support) : Support := a.map (r + ·)
def reflectedShift (r : Int) (a : Support) : Support := a.map (r - ·)

def w (x : Int) : Nat :=
  let d := x.natAbs
  if d = 0 then 0 else if d ≤ 1 then 2 else if d ≤ 3 then 3
  else if d ≤ 8 then 4 else if d ≤ 20 then 5 else if d ≤ 49 then 6 else 7

def phi (a : Support) : Nat := (a.map w).sum

def groups (k : Nat) (prev : List State) : List State :=
  prev.flatMap fun s => [Int.ofNat k, -(Int.ofNat k)].filterMap fun r =>
    let a := r :: shift r s.1
    if a.contains 0 then none else some (a,s.2+k)

def combine (a b : List State) : List State :=
  a.flatMap fun x => b.filterMap fun y =>
    if disjoint x.1 y.1 then some (x.1 ++ y.1, x.2+y.2) else none

def addLevel (F : Array (List State)) (k : Nat) : Array (List State) :=
  let g := groups k F[k-1]!
  let f := g ++ ((List.range (k/2)).flatMap fun j =>
    combine F[j+1]! F[k-j-1]!)
  F.push f

def unrestricted (K : Nat) : Array (List State) :=
  (List.range K).foldl (fun F j => addLevel F (j+1)) #[[([],0)]]

def lowCrossing (k : Nat) (s : State) : Bool :=
  s.1.head? == some (Int.ofNat k) && s.1.any (· < 0) && 2*s.2 ≤ phi s.1 + 4

def mixedCandidates : List (Nat × State) :=
  let F := unrestricted 6
  (List.range 5).flatMap fun j =>
    let k := j+3
    ((groups k F[k-1]!).filter (lowCrossing k)).map (k, ·)

-- To exclude crossings in arbitrary length paths, the integer-line census has
-- no artificial boundary. For k ≤ 7 its coordinates and all distances are
-- at most 28, so the displayed finite W formula agrees with the Pell W.
#eval (unrestricted 6).map List.length
#eval mixedCandidates

-- Tight root groups on one side, within distances 1,...,M.
def inRange (M : Nat) (a : Support) : Bool :=
  a.all (fun x => 0 < x && x ≤ Int.ofNat M)

def tightGroups (M k : Nat) (F : Array (List Support)) : List Support :=
  let r := Int.ofNat k
  ((List.range k).flatMap fun j =>
    F[j]!.flatMap fun a => F[k-1-j]!.filterMap fun b =>
      let A := canonical (r :: reflectedShift r a ++ shift r b)
      if inRange M A && phi A == 2*k + phi (shift (-r) A) then some A else none).eraseDups

def combineTight (a b : List Support) : List Support :=
  a.flatMap fun x => b.filterMap fun y =>
    if disjoint x y then some (canonical (x ++ y)) else none

def addTightLevel (M : Nat) (F : Array (List Support)) (k : Nat) : Array (List Support) :=
  let g := tightGroups M k F
  let f := (g ++ ((List.range (k/2)).flatMap fun j =>
    combineTight F[j+1]! F[k-j-1]!)).eraseDups
  F.push f

def tightForests (M : Nat) : Array (List Support) :=
  (List.range M).foldl (fun F j => addTightLevel M F (j+1)) #[[[]]]

def initialPrefix (m : Nat) : Support := (List.range m).map fun i => Int.ofNat (i+1)

#eval (tightForests 14).map List.length
#eval (tightForests 14)[14]!.contains (initialPrefix 14)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem no_small_crossing : mixedCandidates = [] := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem no_tight_fourteen : (tightForests 14)[14]!.contains (initialPrefix 14) = false := by decide +kernel

-- Scalar part of the crossing argument. p = number of labels opposite the
-- root. d = absolute position of the negative source of the internal crossing.
-- q = number of wrong-side labels for that internal edge. Its size requires
-- p + q >= d+1. The root edge charges p, plus its W-increase at the source.
theorem crossing_charge (p q d z rootD innerD : Nat)
    (hcount : d+1 ≤ p+q) (hroot : p+z ≤ rootD) (hinner : q ≤ innerD) :
    d+1+z ≤ rootD+innerD := by omega

theorem crossing_small_cases (d k z : Nat) (hd : 1 ≤ d)
    (hk : d+2 ≤ k) (hD : d+1+z ≤ 4)
    (hz1 : d=1 → 2 ≤ z) (hz2 : d=2 → 1 ≤ z)
    (hz3 : d=3 → 1 ≤ z) (hlarge1 : d=1 → 8 ≤ k → 3 ≤ z)
    (hlarge2 : d=2 → 7 ≤ k → 2 ≤ z) :
    3 ≤ k ∧ k ≤ 7 ∧ (d=1 ∨ d=2) := by omega

-- Every signed square has the parity of its length. Sum this over moves
-- after telescoping the signed displacement of all labelled cups.
theorem square_parity (k : Int) : (k*k)%2 = k%2 := by
  rw [Int.mul_emod]
  have h0 := Int.emod_nonneg k (by decide : (2:Int) ≠ 0)
  have h2 := Int.emod_lt_of_pos k (by decide : (0:Int) < 2)
  have h : k%2=0 ∨ k%2=1 := by omega
  rcases h with h | h <;> simp [h]

theorem signed_square_parity (k : Int) (positive : Bool) :
    (if positive then k*k else -(k*k))%2 = k%2 := by
  cases positive
  · simp only [Bool.false_eq_true, if_false]
    have h := square_parity k
    omega
  · exact square_parity k

theorem signed_displacement_parity (moves : List (Int × Bool)) :
    ((moves.map fun e => if e.2 then e.1*e.1 else -(e.1*e.1)).sum)%2 =
      ((moves.map Prod.fst).sum)%2 := by
  induction moves with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Int.add_emod, Int.add_emod (a.1), signed_square_parity, ih]

-- An improvement over an attainable upper U reduces defect by at least 4
-- if all costs share U's parity.
theorem parity_defect (U C B : Nat) (hpar : U%2 = C%2)
    (hC : C < U) (hlo : B ≤ 2*C) (hhi : 2*U ≤ B+8) :
    2*C ≤ B+4 := by omega

theorem endpoint_parity (U C B : Nat) (hpar : U%2 = C%2)
    (hC : C < U) (hlo : B ≤ 2*C) (hhi : 2*U ≤ B+2) : False := by omega

theorem exceptional_parity (C : Nat) (hpar : C%2=31%2)
    (hlo : 58 ≤ 2*C) (hC : C < 31) : C=29 := by omega

#print axioms no_small_crossing
#print axioms no_tight_fourteen
#print axioms crossing_charge
#print axioms crossing_small_cases
#print axioms signed_square_parity
#print axioms signed_displacement_parity
#print axioms parity_defect
#print axioms endpoint_parity
#print axioms exceptional_parity
end CupExact4
