import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PaletteOddCore27
abbrev Pair := Nat × Nat
abbrev Child := Option Pair

def pairs : List Pair := [(0,0),(0,2),(1,1),(1,3),(2,0),(2,2),(3,1),(3,3)]

def suffixes {α : Type} : List α → List (List α)
  | [] => []
  | x::xs => (x::xs) :: suffixes xs

def multisets {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | n+1, xs => (suffixes xs).flatMap fun ys =>
    match ys with
    | [] => []
    | y::_ => (multisets n ys).map (y::·)

def bits : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (bits n).map (0::·) ++ (bits n).map (1::·)

def allowed (A : List Child) (x : List Nat) (b : Nat) : Bool :=
  let s := x.sum
  (A.zip x).all fun (p,i) =>
    match p with
    | none => true
    | some (u,v) => (s+b+4-i)%4 != (if i == 0 then u else v)

def parity (A : List Child) (b c : Nat) : Bool :=
  (bits A.length).any fun x => allowed A x b && (x.sum+b)%2 == c

def commonParity (A : List Child) : Bool :=
  (parity A 0 0 && parity A 1 1) || (parity A 0 1 && parity A 1 0)

-- Cavity parity excludes the prescribed incoming bit b.
theorem odd_tree_pair_invariant :
  ([2,4] : List Nat).all (fun k =>
    (multisets k pairs).all fun A => commonParity (A.map some)) = true := by decide

-- At a core vertex each desired total parity admits a core-red parity
-- whose TWO possible residues modulo four are both usable.
def coreParity (A : List Child) (c : Nat) : Bool :=
  (parity A 0 c && parity A 2 c) || (parity A 1 c && parity A 3 c)

theorem small_core_parity :
  ([0,1,2,3,4] : List Nat).all (fun k =>
    (multisets k pairs).all fun A =>
      coreParity (A.map some) 0 && coreParity (A.map some) 1) = true := by decide

-- A free child has at least two residues for each incoming bit, so
-- comparisons impose no constraint on that child edge bit.
theorem free_child_propagation :
  ([1,2,3,4] : List Nat).all (fun k =>
    (multisets (k-1) pairs).all fun A =>
      ([0,1,2,3] : List Nat).all fun b =>
        parity (none :: A.map some) b 0 && parity (none :: A.map some) b 1) = true := by decide

#print axioms odd_tree_pair_invariant
#print axioms small_core_parity
#print axioms free_child_propagation
end PaletteOddCore27
