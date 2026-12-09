import Std

/-! Five-orbit response on binary graph-labelled split trees.
The three operations are a star with parent center, clique, and star with
parent leaf (first child center).  The manuscript proves graph semantics. -/
namespace Split43
abbrev Vec := Fin 4
abbrev Op := Fin 3

def add (a b : Vec) : Vec := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩
def orbit (p t : Vec) : Nat :=
  if p.val == 0 then (if t.val == 0 then 0 else 2)
  else if t.val == 0 then 1 else if p == t then 3 else 4
def has (m : Nat) (p t : Vec) : Bool := m.testBit (orbit p t)
def vectors : List Vec := [0,1,2,3]
def ops : List Op := [0,1,2]
def reps : List (Vec × Vec) := [(0,0),(1,0),(0,1),(1,1),(1,2)]

def agg (k : Op) (x y : Vec) : Vec := if k == 2 then x else add x y
def leftField (k : Op) (y t : Vec) : Vec := if k == 0 then t else add y t
def rightField (k : Op) (x t : Vec) : Vec :=
  if k == 0 then t else if k == 1 then add x t else x

def responseMerge (k : Op) (a b : Nat) (p t : Vec) : Bool :=
  vectors.any fun x => vectors.any fun y =>
    agg k x y == p && has a x (leftField k y t) && has b y (rightField k x t)
def mergeMask (k : Op) (a b : Nat) : Nat :=
  (reps.zipIdx).foldl (fun m (pt,j) =>
    if responseMerge k a b pt.1 pt.2 then m + 2^j else m) 0

structure State where
  marks : Nat
  mask : Nat
  deriving DecidableEq, Repr

def allowed : List State :=
  [⟨0,7⟩,⟨0,10⟩,⟨0,11⟩,⟨0,13⟩,⟨0,14⟩,⟨0,15⟩,
   ⟨1,16⟩,
   ⟨2,6⟩,⟨2,7⟩,⟨2,10⟩,⟨2,11⟩,⟨2,12⟩,⟨2,13⟩,⟨2,14⟩,⟨2,15⟩]
def merge (k : Op) (a b : State) : State := ⟨a.marks+b.marks, mergeMask k a.mask b.mask⟩
def checkPair (a b : State) : Bool :=
  if a.marks+b.marks ≤ 2 then ops.all fun k => allowed.contains (merge k a b) else true
def closure : Bool := allowed.all fun a => allowed.all (checkPair a)
set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem closure_verified : closure = true := by decide

theorem ops_all (k : Op) : k ∈ ops := by
  have h : ∀ k : Op, k ∈ ops := by decide
  exact h k
theorem vectors_all (x : Vec) : x ∈ vectors := by
  have h : ∀ x : Vec, x ∈ vectors := by decide
  exact h x
theorem merge_allowed (k : Op) (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed)
    (h : a.marks + b.marks ≤ 2) : merge k a b ∈ allowed := by
  have c := List.all_eq_true.mp (List.all_eq_true.mp closure_verified a ha) b hb
  simp only [checkPair, if_pos h] at c
  exact List.contains_iff_mem.mp (List.all_eq_true.mp c k (ops_all k))

def orbitPairCheck (a b : State) : Bool :=
  ops.all fun k => vectors.all fun p => vectors.all fun t =>
    has (mergeMask k a.mask b.mask) p t == responseMerge k a.mask b.mask p t
def orbitCheck : Bool := allowed.all fun a => allowed.all (orbitPairCheck a)
set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem orbitCheck_verified : orbitCheck = true := by decide

theorem merge_semantics (k : Op) (a b : State) (ha : a ∈ allowed) (hb : b ∈ allowed)
    (p t : Vec) : has (mergeMask k a.mask b.mask) p t = responseMerge k a.mask b.mask p t := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp orbitCheck_verified a ha) b hb
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h k (ops_all k)) p (vectors_all p)) t (vectors_all t)
  exact beq_iff_eq.mp h

inductive Tree where
  | leaf (marked : Bool)
  | node (k : Op) (left right : Tree)
def leafState (marked : Bool) : State := if marked then ⟨1,16⟩ else ⟨0,10⟩
def evaluate : Tree → State
  | .leaf m => leafState m
  | .node k l r => merge k (evaluate l) (evaluate r)
def response : Tree → Vec → Vec → Bool
  | .leaf m, p, t => (p.val != 0) && (((t.val != 0) && (p != t)) == m)
  | .node k l r, p, t => vectors.any fun x => vectors.any fun y =>
      agg k x y == p && response l x (leftField k y t) && response r y (rightField k x t)

theorem evaluated_allowed (g : Tree) (h : (evaluate g).marks ≤ 2) : evaluate g ∈ allowed := by
  induction g with
  | leaf m => cases m <;> decide
  | node k l r hl hr =>
    change (evaluate l).marks + (evaluate r).marks ≤ 2 at h
    exact merge_allowed k _ _ (hl (by omega)) (hr (by omega)) h

theorem leaf_semantics (m : Bool) (p t : Vec) : has (leafState m).mask p t = response (.leaf m) p t := by
  have h : ∀ (m : Bool) (p t : Vec), has (leafState m).mask p t = response (.leaf m) p t := by decide
  exact h m p t

theorem evaluated_semantics (g : Tree) (h : (evaluate g).marks ≤ 2) (p t : Vec) :
    has (evaluate g).mask p t = response g p t := by
  induction g generalizing p t with
  | leaf m => exact leaf_semantics m p t
  | node k l r hl hr =>
    change (evaluate l).marks + (evaluate r).marks ≤ 2 at h
    have hl2 : (evaluate l).marks ≤ 2 := by omega
    have hr2 : (evaluate r).marks ≤ 2 := by omega
    change has (mergeMask k (evaluate l).mask (evaluate r).mask) p t = _
    rw [merge_semantics k _ _ (evaluated_allowed l hl2) (evaluated_allowed r hr2)]
    simp only [responseMerge,response]
    simp only [hl hl2, hr hr2]

def oneMarkCheck : Bool := allowed.all fun s => if s.marks == 1 then s.mask == 16 else true
theorem oneMarkCheck_verified : oneMarkCheck = true := by decide

theorem one_mark_mask (g : Tree) (h : (evaluate g).marks = 1) : (evaluate g).mask = 16 := by
  have hh : (evaluate g).marks ≤ 2 := by omega
  have c := List.all_eq_true.mp oneMarkCheck_verified (evaluate g) (evaluated_allowed g hh)
  simpa [h] using c

theorem one_mark_response (g : Tree) (h : (evaluate g).marks = 1) : response g 1 2 = true := by
  have hh : (evaluate g).marks ≤ 2 := by omega
  rw [← evaluated_semantics g hh, one_mark_mask g h]
  decide

#print axioms closure_verified
#print axioms orbitCheck_verified
#print axioms evaluated_allowed
#print axioms evaluated_semantics
#print axioms one_mark_response
end Split43
