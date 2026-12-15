import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace PrimeNoFrozen25

def masks : List Nat := [222,28,248,208,128,219,146,2]
def verts : List Nat := List.range 8
def adj (i j : Nat) : Bool := (masks.getD i 0).testBit j
def has (s i : Nat) : Bool := s.testBit i
def bit (i : Nat) : Nat := 1 <<< i
def cyc (a b c : Nat) : Bool := (adj a b && adj b c && adj c a) || (adj b a && adj c b && adj a c)
def tris : List Nat := verts.flatMap fun a => verts.flatMap fun b => verts.filterMap fun c =>
  if a < b && b < c && cyc a b c then some (bit a + bit b + bit c) else none
def legal (s : Nat) : Bool := tris.all fun t => (s &&& t) != t
def size (s : Nat) : Nat := (verts.filter fun i => has s i).length
def states (k : Nat) : List Nat := (List.range 256).filter fun s => size s == k && legal s
def nbr (s : Nat) : List Nat := verts.flatMap fun i => verts.filterMap fun j =>
  let t := (s ^^^ bit i) ^^^ bit j
  if has s i && !has s j && adj i j && legal t then some t else none
def pred (s : Nat) : List Nat := verts.flatMap fun i => verts.filterMap fun j =>
  let t := (s ^^^ bit i) ^^^ bit j
  if has s i && !has s j && adj j i && legal t then some t else none
def ext (s : Nat) : Bool := verts.any fun j => !has s j && legal (s ||| bit j)
def grow (rev : Bool) : List Nat → List Nat := fun L => L ++ L.flatMap (fun s => if rev then pred s else nbr s)
def reachableExt (rev : Bool) (s : Nat) : Bool := (grow rev (grow rev (grow rev [s]))).any ext

def module (s : Nat) : Bool := verts.all fun v => has s v ||
  (verts.all (fun u => !has s u || adj v u)) || (verts.all (fun u => !has s u || adj u v))
def properModule (s : Nat) : Bool := size s > 1 && size s < 8 && module s

def color (i : Nat) : Nat := if i < 2 then 0 else if i < 5 then 1 else 2

theorem tournament : verts.all (fun i => verts.all (fun j => if i == j then !adj i j else adj i j != adj j i)) = true := by decide
theorem cyclic_triples : tris = [37,38,70,134,74,138,146] := by decide
theorem rainbow : verts.all (fun i => verts.all (fun j => verts.all (fun k =>
    if cyc i j k then color i != color j && color j != color k && color i != color k else true))) = true := by decide
theorem prime : (List.range 256).all (fun s => !properModule s) = true := by decide
theorem rank5 : states 5 = [31,59,93,115,121,124,157,185,188,205,213,217,220,227,233,236,241,244,248] := by decide
theorem rank6 : states 6 = [221,249,252] := by decide
theorem rank7 : states 7 = [] := by decide
theorem rank8 : states 8 = [] := by decide
theorem closed_cycle : nbr 217 = [220] ∧ nbr 220 = [248] ∧ nbr 248 = [217] := by decide
theorem no_frozen : (states 5).all (fun s => !(nbr s).isEmpty && !(pred s).isEmpty) = true := by decide
theorem augmentation_both : (states 5).all (fun s => reachableExt false s && reachableExt true s) = true := by decide

#print axioms prime
#print axioms closed_cycle
#print axioms no_frozen
#print axioms augmentation_both
end PrimeNoFrozen25
