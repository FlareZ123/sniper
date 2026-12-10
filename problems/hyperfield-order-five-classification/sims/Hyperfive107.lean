import Std

namespace Hyperfive107
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- The nonzero elements have labels 0,1,2,3; label 4 is additive zero.
def mul (cyc : Bool) (x y : Nat) : Nat := if cyc then (x+y)%4 else x ^^^ y
def inv (cyc : Bool) (x : Nat) : Nat := if cyc then (4-x)%4 else x
def xs := List.range 4
def ys := List.range 5

def sortKey (a b c : Nat) : Nat :=
  let lo := min a (min b c)
  let hi := max a (max b c)
  16*lo + 4*(a+b+c-lo-hi) + hi

def orbitKey (cyc : Bool) (a b c : Nat) : Nat :=
  xs.foldl (fun k g => min k (sortKey (mul cyc a g) (mul cyc b g) (mul cyc c g))) 64

def orbitBit (cyc : Bool) (a b c : Nat) : Nat :=
  match orbitKey cyc a b c with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 6 => 4 | _ => 5

def mask (es : List Nat) : Nat := es.foldl (fun s i => s ||| (1 <<< i)) 0

def add (cyc : Bool) (e m a b : Nat) : Nat :=
  if a == 4 then 1 <<< b else if b == 4 then 1 <<< a else
  mask (xs.filter (fun c => m.testBit (orbitBit cyc a b (mul cyc e c)))) |||
  (if b == mul cyc e a then 16 else 0)

def addSet (cyc : Bool) (e m s b : Nat) : Nat :=
  ys.foldl (fun t a => if s.testBit a then t ||| add cyc e m a b else t) 0

def admissible (cyc : Bool) (e m : Nat) : Bool :=
  xs.all (fun a => xs.all (fun b => add cyc e m a b != 0)) &&
  xs.all (fun b => xs.all (fun c =>
    addSet cyc e m (add cyc e m 0 b) c == addSet cyc e m (add cyc e m b c) 0))

-- Automorphisms fixing epsilon, after epsilon has been normalized.
def auts (cyc : Bool) (e : Nat) : List (List Nat) :=
  if cyc then [[0,1,2,3],[0,3,2,1]]
  else if e == 0 then [[0,1,2,3],[0,1,3,2],[0,2,1,3],[0,2,3,1],[0,3,1,2],[0,3,2,1]]
  else [[0,1,2,3],[0,1,3,2]]

def perm (p : List Nat) (i : Nat) : Nat := if i==4 then 4 else p[i]!
def relabel (p : List Nat) (s : Nat) : Nat := mask (ys.filter (fun i => s.testBit i) |>.map (perm p))
def row (cyc : Bool) (e m : Nat) : List Nat := xs.map (add cyc e m 0)
def rowCode (r : List Nat) : Nat := r.foldl (fun a b => 32*a+b) 0

def permRow (p r : List Nat) : List Nat :=
  xs.map (fun b => relabel p r[(xs.find? (fun i => perm p i == b)).getD 0]!)
def canon (cyc : Bool) (e : Nat) (r : List Nat) : Nat :=
  (auts cyc e).foldl (fun s p => min s (rowCode (permRow p r))) (rowCode r)

def enumerate (cyc : Bool) (e : Nat) : List Nat :=
  ((List.range 32).filter (admissible cyc e)).map (fun m => canon cyc e (row cyc e m))

def c0 : List (List Nat) := [[17,12,10,6],[22,13,15,14],[23,13,15,14],[30,3,5,9],[30,15,15,15],[31,3,5,9],[31,15,15,15]]
def c2 : List (List Nat) := [[1,3,31,9],[2,8,16,4],[3,11,31,13],[5,3,31,9],[6,11,26,13],[7,11,31,13],[11,15,31,15],[14,15,26,15],[15,15,31,15]]
def v0 : List (List Nat) := [[17,12,10,6],[30,3,5,9],[30,15,15,15],[31,3,5,9],[31,15,15,15]]
def v1 : List (List Nat) := [[1,31,5,9],[3,31,5,9],[5,31,5,15],[13,31,15,15],[14,28,15,15],[15,31,15,15]]

theorem five_orbits : ([true,false].all (fun cyc =>
  xs.all (fun a => xs.all (fun b => xs.all (fun c => orbitBit cyc a b c < 5))))) = true := by decide

def sameElems (a b : List Nat) : Bool := a.all (fun x => b.contains x) && b.all (fun x => a.contains x)

theorem cyclic_trivial : sameElems (enumerate true 0) (c0.map rowCode) = true := by decide
theorem cyclic_nontrivial : sameElems (enumerate true 2) (c2.map rowCode) = true := by decide
theorem klein_trivial : sameElems (enumerate false 0) (v0.map rowCode) = true := by decide
theorem klein_nontrivial : sameElems (enumerate false 1) (v1.map rowCode) = true := by decide

-- Finite fields: degree 1 or 2; elements a+bX are encoded a+p*b,
-- and X^2=d in degree 2. A primitive generator is checked explicitly.
structure Spec where
  p : Nat
  degree : Nat
  d : Nat
  g : Nat
  deriving Repr

def Spec.q (s : Spec) : Nat := s.p ^ s.degree

def fmul (s : Spec) (x y : Nat) : Nat :=
  let p:=s.p
  if s.degree == 1 then (x*y)%p else
  let a:=x%p; let b:=x/p; let c:=y%p; let f:=y/p
  (a*c+s.d*b*f)%p + p*((a*f+b*c)%p)

def plusOne (s : Spec) (x : Nat) : Nat := (x% s.p + 1)%s.p + s.p*(x/s.p)
def powers (s : Spec) : List Nat :=
  ((List.range (s.q-1)).foldl (fun (t : List Nat) _ => fmul s t.head! s.g :: t) [1]).reverse

def label (s : Spec) (x : Nat) : Nat := if x == 0 then 4 else
  ((powers s).idxOf x)%4

def finiteRow (s : Spec) : List Nat :=
  xs.map (fun b => mask ((List.range s.q).filter (fun x => x != 0 && label s x == b) |>.map (fun x => label s (plusOne s x))))

def specs : List Spec := [⟨5,1,0,2⟩,⟨3,2,2,4⟩,⟨13,1,0,2⟩,⟨17,1,0,3⟩,⟨5,2,2,7⟩,⟨29,1,0,2⟩,⟨37,1,0,2⟩,⟨41,1,0,6⟩,⟨7,2,3,8⟩,⟨53,1,0,2⟩]

def finiteRows := [[2,8,16,4],[17,12,10,6],[6,11,26,13],[22,13,15,14],[23,13,15,14],[11,15,31,15],[15,15,31,15],[30,15,15,15],[31,15,15,15],[15,15,31,15]]

theorem primitive_gens : specs.all (fun s =>
  let ps := powers s
  ps.length == s.q && ps.getLast! == 1 && (ps.take (s.q-1)).eraseDups.length == s.q-1 &&
  (ps.take (s.q-1)).all (fun x => 0 < x && x < s.q)) = true := by decide

theorem finite_tables : (specs.zip finiteRows).all (fun (s,r) => canon true ((s.q-1)/2%4) (finiteRow s) == rowCode r) = true := by decide

def augmented (e : Nat) (r : List Nat) : List Nat := xs.map (fun b => if b == e then 31 else r[b]! ||| 1 ||| (1 <<< b))
theorem finite_augmentations :
  sameElems (specs.map (fun s => let e := (s.q-1)/2%4; canon true e (augmented e (finiteRow s))))
  ([rowCode [31,15,15,15],rowCode [3,11,31,13],rowCode [7,11,31,13],rowCode [11,15,31,15],rowCode [15,15,31,15]]) = true := by decide

#print axioms five_orbits
#print axioms cyclic_trivial
#print axioms cyclic_nontrivial
#print axioms klein_trivial
#print axioms klein_nontrivial
#print axioms primitive_gens
#print axioms finite_tables
#print axioms finite_augmentations
end Hyperfive107
