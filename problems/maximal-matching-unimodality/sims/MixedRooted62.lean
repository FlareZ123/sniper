import Std

namespace MixedRooted62

/-- Root 0 in each of the three literal four-vertex graphs. -/
inductive Gadget where
  | path | paw | diamond
  deriving DecidableEq, Repr

def edges : Gadget → List (Nat × Nat)
  | .path => [(0,1),(1,2),(2,3)]
  | .paw => [(0,1),(1,2),(1,3),(2,3)]
  | .diamond => [(0,1),(0,2),(1,2),(1,3),(2,3)]

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let s := subsets xs; s ++ s.map (x :: ·)

def endpoints (m : List (Nat × Nat)) : List Nat :=
  m.flatMap fun e => [e.1,e.2]

def covered (m : List (Nat × Nat)) (v : Nat) : Bool :=
  (endpoints m).contains v

def matching (m : List (Nat × Nat)) : Bool :=
  (endpoints m).all fun v => (endpoints m).count v == 1

def maximal (es m : List (Nat × Nat)) : Bool :=
  es.all fun e => covered m e.1 || covered m e.2

def maximalMatchings (es : List (Nat × Nat)) :=
  (subsets es).filter fun m => matching m && maximal es m

def M (g : Gadget) := (maximalMatchings (edges g)).filter (fun m => covered m 0)
def U (g : Gadget) := (maximalMatchings (edges g)).filter (fun m => !(covered m 0))
def Q (g : Gadget) := maximalMatchings ((edges g).filter fun e => e.1 != 0 && e.2 != 0)

theorem local_counts :
  (M .path).length = 1 ∧ (U .path).length = 1 ∧ (Q .path).length = 2 ∧
  (M .paw).length = 1 ∧ (U .paw).length = 2 ∧ (Q .paw).length = 3 ∧
  (M .diamond).length = 2 ∧ (U .diamond).length = 1 ∧ (Q .diamond).length = 3 := by decide

theorem local_sizes :
  ([Gadget.path,.paw,.diamond].all fun g =>
    (M g).all (fun m => m.length == 2) &&
    (U g).all (fun m => m.length == 1) &&
    (Q g).all (fun m => m.length == 1)) = true := by decide

/-- A coefficient of the product of the M + Q*y + U*z factors. -/
def coefficient : List Gadget → Nat → Nat → Nat
  | [], c, j => if c = 0 ∧ j = 0 then 1 else 0
  | g :: gs, c, j => (M g).length * coefficient gs c j +
      (if c = 0 then 0 else (Q g).length * coefficient gs (c-1) j) +
      (if j = 0 then 0 else (U g).length * coefficient gs c (j-1))

-- Efficient dense prefix dynamic program, with columns c = 0,...,a and
-- rows j = 0,1,2. Out-of-range queries are zero.
def entry (t : List (List Nat)) (c j : Nat) : Nat :=
  (t[j]?.getD [])[c]?.getD 0

def step (a : Nat) (t : List (List Nat)) (g : Gadget) : List (List Nat) :=
  (List.range 3).map fun j =>
    (List.range (a+1)).map fun c =>
      (M g).length * entry t c j +
      (if c = 0 then 0 else (Q g).length * entry t (c-1) j) +
      (if j = 0 then 0 else (U g).length * entry t c (j-1))

def table (a : Nat) (gs : List Gadget) : List (List Nat) :=
  gs.foldl (step a) ((List.range 3).map fun j =>
    (List.range (a+1)).map fun c => if c = 0 ∧ j = 0 then 1 else 0)

def falling (a c : Nat) : Nat :=
  (List.range c).foldl (fun p i => p * (a-i)) 1

def fact (a : Nat) := falling a a

def values (a : Nat) (gs : List Gadget) : Nat × Nat × Nat :=
  let t := table a gs
  (fact a * entry t a 2, fact a * entry t a 1,
    (List.range (a+1)).foldl (fun s c => s + falling a c * entry t c 0) 0)

def witness66 := [Gadget.path,.path,.paw,.paw] ++ List.replicate 10 Gadget.diamond

def witness96 := List.replicate 20 Gadget.path

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact66 : values 10 witness66 = (2712318407769600,2649749520499200,2678089149910784) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact96 : values 16 witness96 = (39860666501966069760000,26573777667977379840000,26646545538461012312321) := by decide

theorem valley66 : 2649749520499200 < 2712318407769600 ∧ 2649749520499200 < 2678089149910784 := by decide

theorem valley96 : 26573777667977379840000 < 39860666501966069760000 ∧ 26573777667977379840000 < 26646545538461012312321 := by decide

#print axioms local_counts
#print axioms local_sizes
#print axioms exact66
#print axioms exact96
#print axioms valley66
#print axioms valley96

end MixedRooted62
