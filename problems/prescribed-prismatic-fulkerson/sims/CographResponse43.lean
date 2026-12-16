import Std

/-! Exact five-orbit boundary response for recursive disjoint unions/joins.
The graph semantics of the response relation are established in the manuscript.
The finite closure and unbounded recursive certificate below use the kernel. -/
namespace Agent43

abbrev Vec := Fin 4

def add (a b : Vec) : Vec := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩
def orbit (p t : Vec) : Nat :=
  if p.val == 0 then (if t.val == 0 then 0 else 2)
  else if t.val == 0 then 1 else if p == t then 3 else 4

def has (m : Nat) (p t : Vec) : Bool := m.testBit (orbit p t)

def vectors : List Vec := [0,1,2,3]
def reps : List (Vec × Vec) := [(0,0),(1,0),(0,1),(1,1),(1,2)]

def responseMerge (j : Bool) (a b : Nat) (p t : Vec) : Bool :=
  vectors.any fun x =>
    let y := add p x
    has a x (if j then add t y else t) &&
      has b y (if j then add t x else t)

def mergeMask (j : Bool) (a b : Nat) : Nat :=
  (reps.zipIdx).foldl (fun m (pt,k) =>
    if responseMerge j a b pt.1 pt.2 then m + 2^k else m) 0

structure State where
  marks : Nat
  odd : Bool
  mask : Nat
  deriving DecidableEq, Repr

def allowed : List State :=
  [⟨0,false,7⟩,⟨0,false,13⟩,⟨0,false,15⟩,
   ⟨0,true,10⟩,⟨0,true,11⟩,⟨0,true,14⟩,⟨0,true,15⟩,
   ⟨1,false,16⟩,⟨1,true,16⟩,
   ⟨2,false,6⟩,⟨2,false,7⟩,⟨2,false,11⟩,⟨2,false,12⟩,
   ⟨2,false,13⟩,⟨2,false,14⟩,⟨2,false,15⟩,
   ⟨2,true,6⟩,⟨2,true,7⟩,⟨2,true,11⟩,⟨2,true,12⟩,
   ⟨2,true,13⟩,⟨2,true,14⟩,⟨2,true,15⟩]

def merge (j : Bool) (a b : State) : State :=
  ⟨a.marks+b.marks, a.odd != b.odd, mergeMask j a.mask b.mask⟩

def pairGood (s : State) : Bool := s.mask.testBit 0 || s.mask.testBit 1

def checkPair (a b : State) : Bool :=
  if a.marks+b.marks ≤ 2 then
    allowed.contains (merge false a b) && allowed.contains (merge true a b) &&
      (if a.marks+b.marks == 2 then pairGood (merge true a b) else true)
  else true

def closure : Bool := allowed.all fun a => allowed.all (checkPair a)

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem closure_verified : closure = true := by decide

theorem checked (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed) : checkPair a b = true :=
  List.all_eq_true.mp (List.all_eq_true.mp closure_verified a ha) b hb

theorem merge_allowed (j : Bool) (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed)
    (h : a.marks + b.marks ≤ 2) : merge j a b ∈ allowed := by
  have c := checked a b ha hb
  simp only [checkPair, if_pos h, Bool.and_eq_true] at c
  cases j
  · exact List.contains_iff_mem.mp c.1.1
  · exact List.contains_iff_mem.mp c.1.2

theorem joined_pair (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed)
    (h : a.marks + b.marks = 2) : pairGood (merge true a b) = true := by
  have c := checked a b ha hb
  simp [checkPair,h] at c
  exact c.2

def orbitPairCheck (a b : State) : Bool :=
  [false,true].all fun j => vectors.all fun p => vectors.all fun t =>
    has (mergeMask j a.mask b.mask) p t == responseMerge j a.mask b.mask p t

def orbitCheck : Bool := allowed.all fun a => allowed.all (orbitPairCheck a)

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem orbitCheck_verified : orbitCheck = true := by decide

theorem vectors_all (x : Vec) : x ∈ vectors := by
  have h : ∀ x : Vec, x ∈ vectors := by decide
  exact h x

theorem merge_semantics (j : Bool) (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed)
    (p t : Vec) : has (mergeMask j a.mask b.mask) p t = responseMerge j a.mask b.mask p t := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp orbitCheck_verified a ha) b hb
  have hj : j ∈ [false,true] := by cases j <;> decide
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h j hj) p (vectors_all p)) t (vectors_all t)
  exact beq_iff_eq.mp h

inductive Cotree where
  | leaf (marked : Bool)
  | node (joined : Bool) (left right : Cotree)

def leafState (marked : Bool) : State := if marked then ⟨1,true,16⟩ else ⟨0,true,10⟩

def evaluate : Cotree → State
  | .leaf m => leafState m
  | .node j l r => merge j (evaluate l) (evaluate r)

def response : Cotree → Vec → Vec → Bool
  | .leaf m, p, t => (p.val != 0) && (((t.val != 0) && (p != t)) == m)
  | .node j l r, p, t => vectors.any fun x =>
    let y := add p x
    response l x (if j then add t y else t) && response r y (if j then add t x else t)

theorem evaluated_allowed (g : Cotree) (h : (evaluate g).marks ≤ 2) : evaluate g ∈ allowed := by
  induction g with
  | leaf m => cases m <;> decide
  | node j l r hl hr =>
    change (evaluate l).marks + (evaluate r).marks ≤ 2 at h
    have h1 := hl (by omega)
    have h2 := hr (by omega)
    exact merge_allowed j _ _ h1 h2 h

theorem leaf_semantics (m : Bool) (p t : Vec) : has (leafState m).mask p t = response (.leaf m) p t := by
  have h : ∀ (m : Bool) (p t : Vec), has (leafState m).mask p t = response (.leaf m) p t := by decide
  exact h m p t

theorem evaluated_semantics (g : Cotree) (h : (evaluate g).marks ≤ 2) (p t : Vec) :
    has (evaluate g).mask p t = response g p t := by
  induction g generalizing p t with
  | leaf m => exact leaf_semantics m p t
  | node j l r hl hr =>
    change (evaluate l).marks + (evaluate r).marks ≤ 2 at h
    have hl2 : (evaluate l).marks ≤ 2 := by omega
    have hr2 : (evaluate r).marks ≤ 2 := by omega
    have a := evaluated_allowed l hl2
    have b := evaluated_allowed r hr2
    change has (mergeMask j (evaluate l).mask (evaluate r).mask) p t = _
    rw [merge_semantics j _ _ a b]
    simp only [responseMerge,response]
    simp only [hl hl2, hr hr2]

theorem root_pair_realizable (l r : Cotree) (h : (evaluate l).marks + (evaluate r).marks = 2) :
    response (.node true l r) 0 0 = true ∨ response (.node true l r) 1 0 = true := by
  have h1 : (evaluate l).marks ≤ 2 := by omega
  have h2 : (evaluate r).marks ≤ 2 := by omega
  have good := joined_pair _ _ (evaluated_allowed l h1) (evaluated_allowed r h2) h
  have hg : (evaluate (.node true l r)).marks ≤ 2 := by
    change (evaluate l).marks + (evaluate r).marks ≤ 2
    omega
  rw [← evaluated_semantics _ hg 0 0, ← evaluated_semantics _ hg 1 0]
  change pairGood (evaluate (.node true l r)) = true at good
  simpa [pairGood,has,orbit] using good

#print axioms closure_verified
#print axioms orbitCheck_verified
#print axioms evaluated_allowed
#print axioms evaluated_semantics
#print axioms root_pair_realizable

end Agent43
