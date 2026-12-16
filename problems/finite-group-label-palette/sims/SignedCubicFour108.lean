import Lean

/-! Scalar certificate for the connectivity-four cubic signed factor.
    No graph-order bound is imposed: |Cpin| <= 12, free correction >= 3,
    so negative witnesses use at most two free roots. -/

namespace SignedCubicFour108

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Types := List Nat
abbrev Loc := List Nat
abbrev Spin := List Int

def triples : List Types := (List.range 4).flatMap fun i =>
  (List.range 4).flatMap fun j =>
  (List.range 4).filterMap fun k => if i ≤ j ∧ j ≤ k then some [i,j,k] else none

def locs : List Loc := (List.range 3).flatMap fun i =>
  (List.range 3).flatMap fun j =>
  (List.range 3).flatMap fun k =>
  (List.range 3).map fun l => [i,j,k,l]

def spins (t : Types) (a : Nat) : Spin :=
  (if a = 0 then 1 else -3) :: t.map (fun k => if (a+k/2+k%2)%2=1 then 3 else -1)

def star : List (Nat × Nat) := [(0,1),(0,2),(0,3)]
def extra : List (Nat × Nat) := [(1,2),(1,3),(2,3)]

def χ (t : Types) (l : Loc) (i : Nat) : Nat :=
  ((if i=0 then 0 else t[i-1]!/2)+(if l[i]! != 2 then 1 else 0))%2
-- Complementing every χ simultaneously is immaterial. The expression above
-- uses the Boolean test l[i] != 2, i.e. χ is the complemented transformed side.
-- For absent vertices χ is irrelevant.

def included (l : Loc) (i : Nat) : Bool := l[i]! != 0

def bound (t : Types) (sp : Spin) (l : Loc) (F : Nat) (mask : Option Nat) : Int := Id.run do
  let I := (List.range 4).filter (included l)
  let z := I.length + F
  let C : Int := (I.map fun i => sp[i]! * (3 - 2 * Int.ofNat (l[i]!))).foldl (·+·) 0 + 3 * Int.ofNat F
  if C > -4 then return C
  let n0 := (I.filter fun i => i != 0 && χ t l i == 0).length
  let n1 := (I.filter fun i => i != 0 && χ t l i == 1).length
  let edges := star ++ match mask with
    | none => []
    | some m => (List.range 3).filterMap fun j => if m / (2^j) % 2 = 1 then some extra[j]! else none
  let internal := edges.filter fun e => included l e.1 && included l e.2
  let eg := (internal.filter fun e => χ t l e.1 == χ t l e.2).length
  let eb0 := internal.length - eg
  let cross := ((List.range (F+1)).map fun k => (n0+k)*(n1+F-k)).foldl max 0
  let eb := eb0 + cross - (if mask.isSome then n0*n1 else 0)
  let L : Nat := max 4 (3*z-2*eb-2*eg)
  let d := L + ((z+L)%2)
  let proper : Int := C + 2 * Int.ofNat eg + Int.ofNat d - 2 * Int.ofNat (d/4)
  if I.length=4 && z%2=0 then
    return min proper (C+2*Int.ofNat (max eg ((3*z+1)/2-eb)))
  return proper

def bad (t : Types) (sp : Spin) (mask : Option Nat := none) : List (Loc × Nat × Int) :=
  locs.flatMap fun l => (List.range 3).filterMap fun f =>
    let b := bound t sp l f mask
    if b ≤ -4 then some (l,f,b) else none

def A : Types := [3,2,2]
def B : Types := [0,2,2]
def C : Types := [0,1,2]
def D : Types := [0,1,1]

def marks (ls : List Loc) : List (Loc × Nat × Int) := ls.map fun l => (l,0,-4)

theorem ordinaryTypes : triples.filter (fun t => !(bad t (spins t 0)).isEmpty && !(bad t (spins t 1)).isEmpty)
    = [[0,1,1],[0,1,2],[0,2,2],[2,2,3]] := by decide

theorem ordinaryA0 : bad A (spins A 0) = marks [[0,1,2,2],[2,0,2,2],[2,1,2,2]] := by decide
theorem ordinaryA1 : bad A (spins A 1) = marks [[1,2,1,1]] := by decide
theorem ordinaryB0 : bad B (spins B 0) = marks [[2,0,2,2],[2,1,2,2]] := by decide
theorem ordinaryB1 : bad B (spins B 1) = marks [[1,2,0,0],[1,2,0,1],[1,2,1,0],[1,2,1,1]] := by decide
theorem ordinaryC0 : bad C (spins C 0) = marks [[0,0,2,2],[0,1,2,2],[2,1,2,2]] := by decide
theorem ordinaryC1 : bad C (spins C 1) = marks [[1,2,0,0],[1,2,0,1],[1,2,1,1]] := by decide
theorem ordinaryD0 : bad D (spins D 0) = marks [[0,1,2,2]] := by decide
theorem ordinaryD1 : bad D (spins D 1) = marks [[1,2,0,0]] := by decide

def alt : Spin := [5,3,-1,-1]
theorem shiftedB : (List.range 8).all (fun m => bad B alt (some m) == marks [[2,2,0,0]]) = true := by decide
theorem shiftedC : bad C alt (some 5) = marks [[2,0,1,0],[2,2,0,0],[2,2,1,0],[2,2,1,1]] := by decide

-- Exact monotonicity on a fixed parity, used to minimize d-2 floor(d/4).
theorem slackStep (d : Nat) :
  d-2*(d/4) ≤ d+2-2*((d+2)/4) ∧
  d+2-2*((d+2)/4) ≤ d-2*(d/4)+2 := by omega

theorem freeBound (Cpin : Int) (F : Nat) (h : -12 ≤ Cpin) (bad : Cpin+3*F ≤ -4) : F ≤ 2 := by omega

theorem boundaryEven (d : Nat) (τ : Nat) (h : 4 ≤ d) (ht : 4*τ ≤ d) (hp : d%2=0) (hs : d-2*τ≤2) : d=4 ∧ τ=1 := by omega

theorem boundaryOdd (d : Nat) (τ : Nat) (h : 4 ≤ d) (ht : 4*τ ≤ d) (hp : d%2=1) (hs : d-2*τ≤3) : d=5 ∧ τ=1 := by omega

#print axioms ordinaryTypes
#print axioms ordinaryA0
#print axioms ordinaryA1
#print axioms ordinaryB0
#print axioms ordinaryB1
#print axioms ordinaryC0
#print axioms ordinaryC1
#print axioms ordinaryD0
#print axioms ordinaryD1
#print axioms shiftedB
#print axioms shiftedC
#print axioms slackStep
#print axioms freeBound
#print axioms boundaryEven
#print axioms boundaryOdd
end SignedCubicFour108
