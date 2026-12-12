import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace DaviesEulerRouting10

def doubled (xs : List Nat) : List Nat := xs.flatMap fun x => [x,x]

theorem pair_balance (xs : List Nat) (a : Nat) :
    (doubled xs).foldl Nat.xor a = a := by
  induction xs generalizing a with
  | nil => rfl
  | cons x xs ih =>
    change (x :: x :: doubled xs).foldl Nat.xor a = a
    simp only [List.foldl_cons]
    have h : Nat.xor (Nat.xor a x) x = a := by
      change (a ^^^ x) ^^^ x = a
      rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
    rw [h]
    exact ih a

theorem zero_rest (xs : List Nat) (a : Nat)
    (h : forall x, x ∈ xs → x = 0) : xs.foldl Nat.xor a = a := by
  induction xs generalizing a with
  | nil => rfl
  | cons x xs ih =>
    have hx : x = 0 := h x (by simp)
    have ht : forall y, y ∈ xs → y = 0 := fun y hy => h y (by simp [hy])
    simp [hx, ih a ht]

theorem private_anchor (xs : List Nat) (a : Nat)
    (h : forall x, x ∈ xs → x = 0) (hz : xs.foldl Nat.xor a = 0) : a = 0 :=
  (zero_rest xs a h).symm.trans hz

def colours : List Nat := [1,2,3]
def allTriples : List (List Nat) :=
  colours.flatMap fun x => colours.flatMap fun y => colours.map fun z => [x,y,z]
def idx : List Nat := [0,1,2]
def unequal (t : List Nat) (i j : Nat) : Bool := t[i]! != t[j]!
def good (t : List Nat) : Bool := !(unequal t 0 1 && unequal t 0 2 && unequal t 1 2)
def goodRepairCheck : Bool := allTriples.all fun t => idx.all fun i => idx.all fun j =>
  idx.all fun k => !(i != j && unequal t i j) || colours.any fun c =>
    let t' := t.set k c
    unequal t' i j && good t'

theorem good_A_single_slot : goodRepairCheck = true := by decide

def noAllExactCheck : Bool := allTriples.all fun t => colours.all fun p =>
  !(unequal t 0 1 && unequal t 0 2 && unequal t 1 2) ||
    (t.foldl Nat.xor p != 0)

theorem deficient_triple_requires_exception : noAllExactCheck = true := by decide

-- Literal port lists. Port 0 is the parent, all children BC and prefer slots 0,1.
def ports1 : List (List Nat) :=
  [[0,1,2],[0,1,8],[1,2,9],[2,0,10],[0,6,3],[0,9,4],[0,6,12],
   [0,3,7],[0,13,11],[1,5,11],[1,12,8],[1,8,6],[1,4,9],[1,5,12],
   [2,10,7],[2,7,13],[2,13,11],[2,5,3],[2,10,4]]
def ports2 : List (List Nat) :=
  [[0,1,2],[0,3,7],[0,3,8],[0,3,5],[1,4,9],[1,4,10],[1,9,10],
   [1,12,6],[1,4,7],[2,12,7],[2,11,12],[2,5,9],[2,5,8],[2,6,10],
   [2,11,6],[2,8,11]]
def occs (p : List (List Nat)) (g : Nat) : Nat := (p.filter fun row => row.contains g).length
def multiplicities (p : List (List Nat)) (n : Nat) : List Nat := (List.range n).map (occs p)

theorem example_multiplicities :
    multiplicities ports1 14 = [8,8,8,3,3,3,3,3,3,3,3,3,3,3] ∧
    multiplicities ports2 13 = [4,6,8,3,3,3,3,3,3,3,3,3,3] := by decide

def delSets (n : Nat) : List (List Nat) :=
  let r := List.range n
  [[]] ++ r.map (fun i => [i]) ++
  r.flatMap (fun i => (r.filter (fun j => i < j)).map (fun j => [i,j])) ++
  r.flatMap (fun i => r.flatMap (fun j => if i < j then
    (r.filter (fun k => j < k)).map (fun k => [i,j,k]) else []))
def gmask (p : List (List Nat)) (g : Nat) : Nat :=
  (List.range p.length).foldl (fun m i => if (p[i]!).contains g then m ||| (1 <<< i) else m) 0
def grow (ms : List (Nat × Nat)) (removed : List Nat) (s : Nat) : Nat :=
  ms.foldl (fun a (g,m) => if !removed.contains g && (a &&& m != 0) then a ||| m else a) s
def growN (ms : List (Nat × Nat)) (removed : List Nat) : Nat → Nat → Nat
  | 0, s => s
  | k+1, s => growN ms removed k (grow ms removed s)
def bits (n m : Nat) : Nat := ((List.range n).filter (fun i => m.testBit i)).length
def irreducibilityCheck (p : List (List Nat)) (ng rounds : Nat) : Bool :=
  let ms := (List.range ng).map (fun g => (g,gmask p g))
  (delSets ng).all fun d =>
    max (bits p.length (growN ms d rounds 1)) (bits p.length (growN ms d rounds 2)) >= p.length - 1

theorem example1_irreducible : (delSets 14).length = 470 ∧ irreducibilityCheck ports1 14 4 = true := by decide

theorem example2_irreducible : (delSets 13).length = 378 ∧ irreducibilityCheck ports2 13 2 = true := by decide

-- The high preference network, with parent dummy terminal S = ng.
def net (p : List (List Nat)) (ng : Nat) : List (Nat × Nat) :=
  (p.drop 1).map (fun r => (r[0]!,r[1]!)) ++ [(0,ng),(1,ng),(2,ng)]
def degree (e : List (Nat × Nat)) (t : Nat) : Nat :=
  (e.filter fun (u,v) => u == t || v == t).length
def cut (e : List (Nat × Nat)) (s : List Nat) : Nat :=
  (e.filter fun (u,v) => s.contains u != s.contains v).length
def innerSet (m : Nat) : List Nat := (List.range 3).filter fun i => m.testBit i
def isolatingCut (e : List (Nat × Nat)) (t : Nat) : Nat :=
  (List.range 8).foldl (fun c m => min c (cut e (t :: innerSet m))) e.length

theorem example1_all_terminal_saturated :
    (List.range 12).all (fun i => let t := i+3; isolatingCut (net ports1 14) t == degree (net ports1 14) t) = true := by decide

theorem example2_special_saturated_low_deficient :
    isolatingCut (net ports2 13) 13 = 3 ∧ degree (net ports2 13) 13 = 3 ∧
    isolatingCut (net ports2 13) 3 = 1 ∧ degree (net ports2 13) 3 = 3 := by decide

def l1 : List (List (List Nat)) := [
 [[1,2,3],[1,1,1],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[2,2,1],[1,1,1],[2,2,1],[1,1,2],[2,2,3],[2,2,3],[1,1,3],[2,2,3],[3,3,2],[3,3,3],[1,1,3],[3,3,3],[1,1,3]],
 [[1,1,2],[1,1,2],[1,1,2],[1,1,3],[1,1,2],[1,1,2],[2,2,1],[1,1,1],[2,2,1],[1,1,2],[2,2,3],[1,1,3],[1,1,3],[2,2,3],[2,2,2],[3,3,3],[1,1,3],[3,3,3],[1,1,3]],
 [[1,2,1],[1,1,1],[2,2,2],[1,1,3],[1,1,2],[1,1,1],[2,2,1],[1,1,1],[2,2,1],[1,1,2],[2,2,3],[2,2,3],[2,2,3],[2,2,3],[1,1,2],[3,3,3],[1,1,3],[3,3,3],[2,2,3]],
 [[1,2,2],[1,1,1],[1,1,2],[1,1,3],[1,1,2],[1,1,2],[2,2,1],[1,1,1],[2,2,1],[1,1,2],[2,2,3],[2,2,3],[1,1,3],[2,2,3],[2,2,2],[3,3,3],[1,1,3],[3,3,3],[1,1,3]]]
def l2 : List (List (List Nat)) := [
 [[1,2,3],[3,2,1],[3,3,1],[1,1,3],[1,1,2],[3,3,1],[1,1,2],[3,3,2],[2,2,2],[1,1,3],[1,1,2],[1,1,3],[2,2,2],[1,1,3],[2,2,3],[3,3,3]],
 [[1,1,2],[3,2,1],[3,3,1],[1,1,3],[2,2,1],[3,3,1],[2,2,2],[3,3,2],[1,1,2],[1,1,3],[1,1,2],[1,1,3],[2,2,3],[1,1,3],[2,2,3],[2,2,3]],
 [[1,2,1],[3,2,1],[3,3,2],[1,1,3],[1,1,2],[3,3,1],[1,1,2],[3,3,2],[2,2,2],[1,1,3],[1,1,2],[1,1,3],[2,2,3],[1,1,3],[2,2,3],[1,1,3]],
 [[1,2,2],[3,2,1],[3,3,1],[1,1,3],[1,1,2],[3,3,1],[1,1,2],[3,3,2],[2,2,2],[1,1,3],[1,1,2],[1,1,3],[2,2,3],[1,1,3],[2,2,3],[2,2,3]]]
def shapes : List (List Nat) := [[1,2,3],[1,1,2],[1,2,1],[1,2,2]]
def balanced (p l : List (List Nat)) (ng : Nat) : Bool :=
  p.length == l.length && l.all (fun r => r.length == 3 && r.all colours.contains) &&
  let z := (p.zip l).flatMap fun (g,c) => g.zip c
  (List.range ng).all fun g => ((z.filter fun (h,_) => h == g).map Prod.snd).foldl Nat.xor 0 == 0
def exceptions (l : List (List Nat)) : List Nat :=
  (List.range l.length).filter fun i => i != 0 && unequal l[i]! 0 1
def witnesses (p : List (List Nat)) (ls : List (List (List Nat))) (ng : Nat) (exc : List Nat) : Bool :=
  ls.map (fun l => l[0]!) == shapes && ls.all fun l => balanced p l ng && exceptions l == exc

theorem example1_all_shapes : witnesses ports1 l1 14 [] = true := by decide

theorem example2_all_shapes_one_exception : witnesses ports2 l2 13 [1] = true := by decide

#print axioms pair_balance
#print axioms private_anchor
#print axioms good_A_single_slot
#print axioms deficient_triple_requires_exception
#print axioms example_multiplicities
#print axioms example1_irreducible
#print axioms example2_irreducible
#print axioms example1_all_terminal_saturated
#print axioms example2_special_saturated_low_deficient
#print axioms example1_all_shapes
#print axioms example2_all_shapes_one_exception

end DaviesEulerRouting10
