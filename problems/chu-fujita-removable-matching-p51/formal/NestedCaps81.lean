import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace NestedCaps81

structure State where
  mask : Nat
  blocks : List Nat
  deriving DecidableEq, Repr, Inhabited

def states : List State := [
  ⟨1,[1]⟩, ⟨2,[2]⟩, ⟨3,[3]⟩, ⟨3,[1,2]⟩, ⟨4,[4]⟩,
  ⟨5,[5]⟩, ⟨5,[1,4]⟩, ⟨6,[6]⟩, ⟨6,[2,4]⟩, ⟨7,[7]⟩,
  ⟨7,[1,6]⟩, ⟨7,[2,5]⟩, ⟨7,[3,4]⟩, ⟨7,[1,2,4]⟩]

def pairs : List (Nat × Nat) := [
  (0,0),(1,1),(2,3),(3,2),(4,4),(5,6),(6,5),(7,8),(8,7),
  (9,13),(10,11),(10,12),(11,10),(11,12),(12,10),(12,11),(13,9)]

def glueEdges (a b : State) : List (Nat × Nat) :=
  ([0,1,2] : List Nat).filterMap fun j =>
    if a.mask.testBit j then
      some (a.blocks.findIdx (fun x => x.testBit j),
        a.blocks.length + b.blocks.findIdx (fun x => x.testBit j))
    else none

def cutConnected (n : Nat) (es : List (Nat × Nat)) : Bool :=
  (List.range (2^n)).all fun x =>
    x == 0 || x == 2^n-1 || es.any (fun (u,v) => x.testBit u != x.testBit v)

def glueValid (a b : State) : Bool :=
  a.mask == b.mask &&
  (glueEdges a b).length + 1 == a.blocks.length + b.blocks.length &&
  cutConnected (a.blocks.length+b.blocks.length) (glueEdges a b)

def validPairs : List (Nat × Nat) :=
  (List.range 14).flatMap fun i => (List.range 14).filterMap fun j =>
    if glueValid states[i]! states[j]! then some (i,j) else none

theorem glue_classification : validPairs = pairs := by decide

def minWith (b : Nat) : List Nat → Nat
  | [] => b
  | x :: xs => min x (minWith b xs)

theorem minWith_mono {α : Type} (xs : List α) (f g : α → Nat) (b : Nat)
    (h : ∀ a ∈ xs, f a ≤ g a) : minWith b (xs.map f) ≤ minWith b (xs.map g) := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    simp only [List.map_cons, minWith]
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    omega

theorem minWith_shift (b c : Nat) (xs : List Nat) :
    minWith (b+c) (xs.map (fun x => x+c)) = minWith b xs + c := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, minWith, ih]
    omega

theorem bound_monotone (a b : Nat) (h : a ≤ b) :
    max 2 ((a+23)/16) ≤ max 2 ((b+23)/16) := by omega

end NestedCaps81
#print axioms NestedCaps81.glue_classification
#print axioms NestedCaps81.minWith_mono
#print axioms NestedCaps81.minWith_shift
#print axioms NestedCaps81.bound_monotone
