import Std

namespace FiveWall105

abbrev Perm := List Nat

def I : List Nat := [0,1,2,3,4]
def J : List Nat := [0,1,2,3,4,5]
def evenPerms : List Perm := [
  [0, 1, 2, 3, 4],
  [0, 1, 3, 4, 2],
  [0, 1, 4, 2, 3],
  [0, 2, 1, 4, 3],
  [0, 2, 3, 1, 4],
  [0, 2, 4, 3, 1],
  [0, 3, 1, 2, 4],
  [0, 3, 2, 4, 1],
  [0, 3, 4, 1, 2],
  [0, 4, 1, 3, 2],
  [0, 4, 2, 1, 3],
  [0, 4, 3, 2, 1],
  [1, 0, 2, 4, 3],
  [1, 0, 3, 2, 4],
  [1, 0, 4, 3, 2],
  [1, 2, 0, 3, 4],
  [1, 2, 3, 4, 0],
  [1, 2, 4, 0, 3],
  [1, 3, 0, 4, 2],
  [1, 3, 2, 0, 4],
  [1, 3, 4, 2, 0],
  [1, 4, 0, 2, 3],
  [1, 4, 2, 3, 0],
  [1, 4, 3, 0, 2],
  [2, 0, 1, 3, 4],
  [2, 0, 3, 4, 1],
  [2, 0, 4, 1, 3],
  [2, 1, 0, 4, 3],
  [2, 1, 3, 0, 4],
  [2, 1, 4, 3, 0],
  [2, 3, 0, 1, 4],
  [2, 3, 1, 4, 0],
  [2, 3, 4, 0, 1],
  [2, 4, 0, 3, 1],
  [2, 4, 1, 0, 3],
  [2, 4, 3, 1, 0],
  [3, 0, 1, 4, 2],
  [3, 0, 2, 1, 4],
  [3, 0, 4, 2, 1],
  [3, 1, 0, 2, 4],
  [3, 1, 2, 4, 0],
  [3, 1, 4, 0, 2],
  [3, 2, 0, 4, 1],
  [3, 2, 1, 0, 4],
  [3, 2, 4, 1, 0],
  [3, 4, 0, 1, 2],
  [3, 4, 1, 2, 0],
  [3, 4, 2, 0, 1],
  [4, 0, 1, 2, 3],
  [4, 0, 2, 3, 1],
  [4, 0, 3, 1, 2],
  [4, 1, 0, 3, 2],
  [4, 1, 2, 0, 3],
  [4, 1, 3, 2, 0],
  [4, 2, 0, 1, 3],
  [4, 2, 1, 3, 0],
  [4, 2, 3, 0, 1],
  [4, 3, 0, 2, 1],
  [4, 3, 1, 0, 2],
  [4, 3, 2, 1, 0]
]
def sylowReps : List Perm := [
  [1, 2, 3, 4, 0],
  [1, 2, 4, 0, 3],
  [1, 3, 0, 4, 2],
  [1, 3, 4, 2, 0],
  [1, 4, 0, 2, 3],
  [1, 4, 3, 0, 2]
]

def value (p : Perm) (i : Nat) : Nat := p.getD i 5
def comp (p q : Perm) : Perm := I.map (fun i => value p (value q i))
def inv (p : Perm) : Perm := I.map (fun i => p.idxOf i)
def pow (p : Perm) : Nat → Perm
  | 0 => I
  | n+1 => comp p (pow p n)
def even (p : Perm) : Bool :=
  (((I.flatMap fun i => I.filter fun j => i < j && value p i > value p j).length) % 2 == 0)
def allPerms : List Perm :=
  I.flatMap fun a => I.flatMap fun b => I.flatMap fun c =>
  I.flatMap fun d => I.filterMap fun e =>
    let p := [a,b,c,d,e]
    if p.eraseDups.length == 5 then some p else none

def inSylow (p q : Perm) : Bool := (List.range 5).any (fun n => pow p n == q)
def conj (g p : Perm) : Perm := comp (comp g p) (inv g)
def act (g : Perm) (s : Nat) : Nat :=
  (J.find? (fun t => inSylow (sylowReps.getD t I) (conj g (sylowReps.getD s I)))).getD 6

def order5 (p : Perm) : Bool := p != I && pow p 5 == I

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem even_enumeration : allPerms.filter even = evenPerms := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sylow_partition : (evenPerms.filter order5).all
  (fun p => (sylowReps.filter fun r => inSylow r p).length == 1) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sylow_rep_orders : sylowReps.all order5 = true := by decide

-- Directly checked finite table of the induced conjugation permutations.
def conjugationTable : List Perm := evenPerms.map fun g => J.map (act g)
def checkedTable : List Perm := [
  [0, 1, 2, 3, 4, 5],
  [2, 3, 5, 4, 1, 0],
  [5, 4, 0, 1, 3, 2],
  [3, 5, 2, 0, 4, 1],
  [1, 4, 3, 5, 0, 2],
  [2, 0, 1, 4, 5, 3],
  [4, 0, 5, 2, 1, 3],
  [5, 2, 3, 1, 0, 4],
  [3, 1, 4, 0, 2, 5],
  [1, 2, 0, 5, 3, 4],
  [4, 3, 1, 2, 5, 0],
  [0, 5, 4, 3, 2, 1],
  [2, 4, 0, 3, 1, 5],
  [5, 1, 2, 4, 3, 0],
  [0, 3, 5, 1, 4, 2],
  [3, 5, 0, 2, 1, 4],
  [0, 2, 4, 1, 5, 3],
  [4, 1, 3, 5, 2, 0],
  [4, 0, 2, 5, 3, 1],
  [1, 3, 4, 0, 5, 2],
  [2, 5, 1, 3, 0, 4],
  [1, 2, 5, 0, 4, 3],
  [5, 0, 3, 4, 2, 1],
  [3, 4, 1, 2, 0, 5],
  [2, 4, 3, 0, 5, 1],
  [3, 0, 1, 5, 4, 2],
  [1, 5, 2, 4, 0, 3],
  [0, 1, 3, 2, 5, 4],
  [4, 5, 0, 1, 2, 3],
  [3, 2, 4, 5, 1, 0],
  [5, 2, 1, 3, 4, 0],
  [1, 3, 0, 4, 2, 5],
  [0, 4, 5, 2, 3, 1],
  [4, 3, 2, 1, 0, 5],
  [5, 0, 4, 3, 1, 2],
  [2, 1, 5, 0, 3, 4],
  [5, 1, 4, 2, 0, 3],
  [3, 0, 5, 1, 2, 4],
  [4, 2, 3, 0, 1, 5],
  [2, 3, 4, 5, 0, 1],
  [4, 5, 1, 0, 3, 2],
  [1, 0, 2, 3, 5, 4],
  [1, 4, 5, 3, 2, 0],
  [0, 2, 1, 4, 3, 5],
  [5, 3, 0, 2, 4, 1],
  [0, 5, 3, 4, 1, 2],
  [3, 4, 2, 1, 5, 0],
  [2, 1, 0, 5, 4, 3],
  [0, 3, 1, 5, 2, 4],
  [1, 5, 4, 2, 3, 0],
  [4, 2, 0, 3, 5, 1],
  [5, 4, 1, 0, 2, 3],
  [3, 2, 5, 4, 0, 1],
  [1, 0, 3, 2, 4, 5],
  [2, 0, 4, 1, 3, 5],
  [4, 1, 5, 3, 0, 2],
  [5, 3, 2, 0, 1, 4],
  [3, 1, 0, 4, 5, 2],
  [2, 5, 3, 1, 4, 0],
  [0, 4, 2, 5, 1, 3]
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_exact : conjugationTable = checkedTable := by decide

-- Transitivity of A4 point stabilizers, and two-transitivity on the six Sylows.
def pointStabilizerTransitive : Bool := I.all fun i => J.all fun s => J.all fun t =>
  (evenPerms.zip checkedTable).any fun (g,a) => value g i == i && value a s == t

def twoTransitive : Bool := J.all fun s => J.all fun t => J.all fun u => J.all fun v =>
  if s == t || u == v then true else checkedTable.any fun a => value a s == u && value a t == v

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem point_stabilizers_transitive : pointStabilizerTransitive = true := by decide

-- Two-transitivity by checking only the stabilizer of 0; overall transitivity
-- follows from point_stabilizers_transitive.
def zeroStabilizerTransitive : Bool := (List.range 5).all fun i => (List.range 5).all fun j =>
  checkedTable.any fun a => value a 0 == 0 && value a (i+1) == j+1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem zero_stabilizer_transitive : zeroStabilizerTransitive = true := by decide

-- The profile Boolean algebra is represented by five-bit masks. The cyclic
-- subgroup suffices: for every nontrivial mask, intersect all its rotations
-- that contain coordinate zero, obtaining the singleton {0}.
def rot (m : Nat) : Nat := (2*m)%32 + m/16
def rotations (m : Nat) : List Nat := [m, rot m, rot (rot m), rot (rot (rot m)), rot (rot (rot (rot m)))]
def retain0 (m : Nat) : List Nat := (rotations m).filter (fun x => x.testBit 0)
def intersection0 (m : Nat) : Nat := (retain0 m).foldl Nat.land 31

theorem intersection_check : (List.range 30).all (fun n => intersection0 (n+1) == 1) = true := by decide

theorem intersection_proper (m : Nat) (h0 : 0 < m) (h31 : m < 31) : intersection0 m = 1 := by
  have h : m-1 ∈ List.range 30 := List.mem_range.mpr (by omega)
  have he := List.all_eq_true.mp intersection_check (m-1) h
  have hm : m-1+1=m := by omega
  simpa [hm] using he

theorem fold_land_closed {P : Nat → Prop} (hland : ∀ a b, P a → P b → P (Nat.land a b))
    (xs : List Nat) (hxs : ∀ x ∈ xs, P x) (a : Nat) (ha : P a) : P (xs.foldl Nat.land a) := by
  induction xs generalizing a with
  | nil => exact ha
  | cons x xs ih =>
    simp only [List.foldl_cons]
    apply ih
    · intro y hy
      exact hxs y (List.mem_cons_of_mem _ hy)
    · exact hland a x ha (hxs x (by simp))

theorem proper_profile_forces_singleton {P : Nat → Prop}
    (hfull : P 31) (hrot : ∀ a, P a → P (rot a))
    (hland : ∀ a b, P a → P b → P (Nat.land a b))
    (m : Nat) (hm : P m) (h0 : 0 < m) (h31 : m < 31) : P 1 := by
  rw [← intersection_proper m h0 h31]
  unfold intersection0
  apply fold_land_closed hland
  · intro x hx
    have hx' := (List.mem_filter.mp hx).1
    simp only [rotations, List.mem_cons, List.not_mem_nil, or_false] at hx'
    rcases hx' with h|h|h|h|h
    · exact h ▸ hm
    · exact h ▸ hrot m hm
    · exact h ▸ hrot _ (hrot m hm)
    · exact h ▸ hrot _ (hrot _ (hrot m hm))
    · exact h ▸ hrot _ (hrot _ (hrot _ (hrot m hm)))
  · exact hfull

theorem all_singletons {P : Nat → Prop}
    (hfull : P 31) (hrot : ∀ a, P a → P (rot a))
    (hland : ∀ a b, P a → P b → P (Nat.land a b))
    (m : Nat) (hm : P m) (h0 : 0 < m) (h31 : m < 31) :
    P 1 ∧ P 2 ∧ P 4 ∧ P 8 ∧ P 16 := by
  have h1 := proper_profile_forces_singleton hfull hrot hland m hm h0 h31
  have h2 : P 2 := hrot 1 h1
  have h4 : P 4 := hrot 2 h2
  have h8 : P 8 := hrot 4 h4
  have h16 : P 16 := hrot 8 h8
  exact ⟨h1,h2,h4,h8,h16⟩

#print axioms even_enumeration
#print axioms sylow_partition
#print axioms sylow_rep_orders
#print axioms table_exact
#print axioms point_stabilizers_transitive
#print axioms zero_stabilizer_transitive
#print axioms intersection_check
#print axioms intersection_proper
#print axioms proper_profile_forces_singleton
#print axioms all_singletons
end FiveWall105
