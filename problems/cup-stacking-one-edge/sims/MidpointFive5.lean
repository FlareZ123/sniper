import Std
namespace MidpointFive5
abbrev V := Fin 16
abbrev Edge := V × V
abbrev State := Array Nat

def vertices : List V := List.finRange 16
def adjacent (es : List Edge) (x y : V) : Bool := es.contains (x,y) || es.contains (y,x)
def G : List Edge := [(0,1), (0,2), (0,6), (1,3), (1,5), (2,4), (2,10), (3,8), (3,12), (4,11), (5,7), (6,9), (7,13), (9,14), (14,15)]
def H : List Edge := G ++ [(0,3)]
def matG : Array (Array Nat) := #[#[0, 1, 1, 2, 2, 2, 1, 3, 3, 2, 2, 3, 3, 4, 3, 4], #[1, 0, 2, 1, 3, 1, 2, 2, 2, 3, 3, 4, 2, 3, 4, 5], #[1, 2, 0, 3, 1, 3, 2, 4, 4, 3, 1, 2, 4, 5, 4, 5], #[2, 1, 3, 0, 4, 2, 3, 3, 1, 4, 4, 5, 1, 4, 5, 6], #[2, 3, 1, 4, 0, 4, 3, 5, 5, 4, 2, 1, 5, 6, 5, 6], #[2, 1, 3, 2, 4, 0, 3, 1, 3, 4, 4, 5, 3, 2, 5, 6], #[1, 2, 2, 3, 3, 3, 0, 4, 4, 1, 3, 4, 4, 5, 2, 3], #[3, 2, 4, 3, 5, 1, 4, 0, 4, 5, 5, 6, 4, 1, 6, 7], #[3, 2, 4, 1, 5, 3, 4, 4, 0, 5, 5, 6, 2, 5, 6, 7], #[2, 3, 3, 4, 4, 4, 1, 5, 5, 0, 4, 5, 5, 6, 1, 2], #[2, 3, 1, 4, 2, 4, 3, 5, 5, 4, 0, 3, 5, 6, 5, 6], #[3, 4, 2, 5, 1, 5, 4, 6, 6, 5, 3, 0, 6, 7, 6, 7], #[3, 2, 4, 1, 5, 3, 4, 4, 2, 5, 5, 6, 0, 5, 6, 7], #[4, 3, 5, 4, 6, 2, 5, 1, 5, 6, 6, 7, 5, 0, 7, 8], #[3, 4, 4, 5, 5, 5, 2, 6, 6, 1, 5, 6, 6, 7, 0, 1], #[4, 5, 5, 6, 6, 6, 3, 7, 7, 2, 6, 7, 7, 8, 1, 0]]
def matH : Array (Array Nat) := #[#[0, 1, 1, 1, 2, 2, 1, 3, 2, 2, 2, 3, 2, 4, 3, 4], #[1, 0, 2, 1, 3, 1, 2, 2, 2, 3, 3, 4, 2, 3, 4, 5], #[1, 2, 0, 2, 1, 3, 2, 4, 3, 3, 1, 2, 3, 5, 4, 5], #[1, 1, 2, 0, 3, 2, 2, 3, 1, 3, 3, 4, 1, 4, 4, 5], #[2, 3, 1, 3, 0, 4, 3, 5, 4, 4, 2, 1, 4, 6, 5, 6], #[2, 1, 3, 2, 4, 0, 3, 1, 3, 4, 4, 5, 3, 2, 5, 6], #[1, 2, 2, 2, 3, 3, 0, 4, 3, 1, 3, 4, 3, 5, 2, 3], #[3, 2, 4, 3, 5, 1, 4, 0, 4, 5, 5, 6, 4, 1, 6, 7], #[2, 2, 3, 1, 4, 3, 3, 4, 0, 4, 4, 5, 2, 5, 5, 6], #[2, 3, 3, 3, 4, 4, 1, 5, 4, 0, 4, 5, 4, 6, 1, 2], #[2, 3, 1, 3, 2, 4, 3, 5, 4, 4, 0, 3, 4, 6, 5, 6], #[3, 4, 2, 4, 1, 5, 4, 6, 5, 5, 3, 0, 5, 7, 6, 7], #[2, 2, 3, 1, 4, 3, 3, 4, 2, 4, 4, 5, 0, 5, 5, 6], #[4, 3, 5, 4, 6, 2, 5, 1, 5, 6, 6, 7, 5, 0, 7, 8], #[3, 4, 4, 4, 5, 5, 2, 6, 5, 1, 5, 6, 5, 7, 0, 1], #[4, 5, 5, 5, 6, 6, 3, 7, 6, 2, 6, 7, 6, 8, 1, 0]]
def dG (x y : V) : Nat := matG[x.val]![y.val]!
def dH (x y : V) : Nat := matH[x.val]![y.val]!

def oldPlays : Array (List Edge) := #[
  [(11,4), (4,0), (10,2), (2,1), (1,13), (13,0), (9,14), (14,6), (6,15), (15,0), (7,5), (5,0), (3,8), (8,12), (12,0)],
  [(7,5), (5,13), (13,1), (3,8), (8,12), (12,0), (0,15), (15,1), (6,9), (14,9), (9,1), (2,4), (4,10), (10,11), (11,1)],
  [(10,2), (11,4), (6,0), (4,0), (0,13), (13,2), (14,15), (15,9), (9,2), (8,3), (12,3), (3,7), (7,2), (5,1), (1,2)],
  [(6,9), (9,0), (0,8), (8,2), (2,15), (15,3), (12,3), (5,7), (13,7), (7,3), (11,4), (4,10), (10,1), (1,14), (14,3)],
  [(1,0), (0,10), (10,11), (11,6), (6,13), (13,4), (14,15), (15,9), (9,2), (2,7), (7,4), (3,8), (8,12), (12,5), (5,4)],
  [(13,7), (0,1), (7,1), (1,11), (11,5), (8,3), (12,3), (4,2), (3,2), (2,15), (15,5), (9,14), (14,6), (6,10), (10,5)],
  [(9,14), (15,14), (14,0), (0,13), (13,6), (2,4), (4,10), (10,11), (11,6), (8,3), (12,3), (3,7), (7,6), (5,1), (1,6)],
  [(13,7), (0,1), (1,2), (4,2), (2,8), (8,10), (10,15), (15,7), (9,14), (14,6), (12,3), (6,3), (3,11), (11,7), (5,7)],
  [(13,7), (7,1), (2,0), (0,4), (1,4), (4,15), (15,8), (3,12), (12,8), (9,14), (14,6), (6,10), (10,5), (5,11), (11,8)],
  [(15,14), (0,1), (1,6), (14,6), (6,13), (13,9), (4,11), (10,2), (11,2), (2,7), (7,9), (3,8), (8,12), (12,5), (5,9)],
  [(4,11), (0,1), (1,2), (11,2), (2,13), (13,10), (15,14), (9,6), (14,6), (6,7), (7,10), (3,8), (8,12), (12,5), (5,10)],
  [(1,0), (0,3), (3,7), (7,8), (8,4), (4,13), (13,11), (15,14), (14,6), (6,5), (5,9), (9,12), (12,11), (10,2), (2,11)],
  [(13,7), (7,1), (2,0), (0,4), (1,4), (4,15), (15,12), (3,8), (8,12), (9,14), (14,6), (6,10), (10,5), (5,11), (11,12)],
  [(2,4), (4,0), (0,7), (3,1), (1,8), (7,8), (8,15), (15,13), (9,14), (14,6), (6,5), (5,10), (10,12), (12,11), (11,13)],
  [(15,14), (0,1), (1,6), (2,4), (6,4), (11,4), (4,13), (13,14), (7,5), (5,3), (8,3), (3,10), (10,12), (12,14), (9,14)],
  [(3,8), (8,1), (2,0), (0,4), (1,4), (7,13), (4,13), (13,15), (9,14), (14,6), (6,10), (10,5), (5,11), (11,12), (12,15)]
]
def newPlays : Array (List Edge) := #[
  [],
  [],
  [(10,2), (11,4), (6,0), (4,0), (0,13), (13,2), (8,3), (12,3), (3,7), (7,2), (14,15), (15,9), (9,2), (5,1), (1,2)],
  [(8,3), (12,3), (5,7), (13,7), (7,0), (0,15), (15,3), (6,9), (14,9), (9,3), (2,4), (4,10), (10,11), (11,3), (1,3)],
  [(1,0), (0,10), (10,11), (11,6), (6,13), (13,4), (14,15), (15,9), (9,2), (2,7), (7,4), (8,3), (3,5), (5,12), (12,4)],
  [(13,7), (4,2), (2,1), (7,1), (1,15), (15,5), (0,3), (8,3), (12,3), (3,11), (11,5), (9,14), (14,6), (6,10), (10,5)],
  [(9,14), (15,14), (14,0), (0,13), (13,6), (8,3), (12,3), (3,7), (7,6), (2,4), (4,10), (10,11), (11,6), (5,1), (1,6)],
  [(2,4), (3,0), (4,0), (0,13), (13,8), (8,15), (15,7), (9,14), (14,6), (6,10), (10,12), (12,11), (11,7), (5,1), (1,7)],
  [(0,1), (1,12), (4,2), (12,2), (2,15), (15,8), (5,7), (13,7), (7,3), (3,11), (11,8), (9,14), (14,6), (6,10), (10,8)],
  [(15,14), (0,1), (1,6), (14,6), (6,13), (13,9), (7,5), (5,3), (8,3), (3,11), (11,9), (4,2), (10,2), (2,12), (12,9)],
  [(4,11), (0,1), (1,2), (11,2), (2,13), (13,10), (15,14), (9,6), (14,6), (6,7), (7,10), (8,3), (3,5), (5,12), (12,10)],
  [(0,2), (2,3), (8,3), (1,5), (5,13), (3,13), (13,11), (9,14), (14,6), (6,12), (12,7), (7,10), (10,15), (15,11), (4,11)],
  [(0,1), (1,8), (4,2), (8,2), (2,15), (15,12), (5,7), (13,7), (7,3), (3,11), (11,12), (9,14), (14,6), (6,10), (10,12)],
  [(0,3), (3,2), (2,8), (5,1), (1,7), (8,7), (7,15), (15,13), (9,14), (14,6), (6,10), (10,12), (4,11), (12,11), (11,13)],
  [(15,14), (4,2), (2,6), (1,0), (0,10), (6,10), (10,13), (13,14), (3,8), (8,12), (7,5), (12,5), (5,11), (11,14), (9,14)],
  [(0,2), (2,3), (3,4), (4,8), (1,5), (5,13), (8,13), (13,15), (9,14), (14,6), (6,12), (12,10), (10,7), (7,11), (11,15)]
]
def w0 : Array Int := #[0, 0, 1, 1, 0, 0, 0, 0, -1, 0, -1, 0, -1, 0, 0, 0]
def w1 : Array Int := #[0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0]
def B0 : Array (Array Int) := #[#[999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999], #[999, 0, 1, 1, 0, 0, 0, 0, -1, 0, -1, 0, -1, 0, 0, 0], #[999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[999, 0, -1, -1, 0, 0, 0, 0, -1, 0, -1, 0, -1, 0, 0, 0], #[999, -1, -2, -2, -1, -1, -1, -1, -2, -1, -2, -1, -2, 0, 0, 0]]
def B1 : Array (Array Int) := #[#[999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999, 999], #[0, 999, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0], #[0, 999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 999, 0, -1, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0], #[0, 999, -1, -2, -1, -1, -1, -1, -1, -1, -1, 0, -1, 0, 0, 0], #[0, 999, -1, -3, -1, -1, -1, -1, -2, -1, -1, -2, -2, -2, -2, 0]]
def target (i : Fin 2) : V := ⟨i.val, by omega⟩
def weight (i : Fin 2) (v : V) : Int := (if i=0 then w0 else w1)[v.val]!
def bound (i : Fin 2) (m : Nat) (v : V) : Int := (if i=0 then B0 else B1)[m]![v.val]!
def ecc (i : Fin 2) : Nat := if i=0 then 4 else 5

-- A finite metric certificate: every edge has length one; the table is a
-- metric; and a strictly descending neighbor realizes each positive distance.
structure MetricCert (es : List Edge) (d : V → V → Nat) : Prop where
  diag : ∀ x : V, d x x = 0
  pos : ∀ x y : V, x ≠ y → 0 < d x y
  edge : ∀ x y : V, adjacent es x y = true → d x y = 1
  tri : ∀ x y z : V, d x z ≤ d x y + d y z
  step : ∀ x y : V, x ≠ y → ∃ z : V, adjacent es x z = true ∧ d x y = d z y + 1

inductive Walk (es : List Edge) : V → V → Nat → Prop where
  | nil (x : V) : Walk es x x 0
  | cons {x y z : V} {k : Nat} : adjacent es x y = true → Walk es y z k → Walk es x z (k+1)

theorem lower {es d} (h : MetricCert es d) {x y k} (hw : Walk es x y k) : d x y ≤ k := by
  induction hw with
  | nil x => rw [h.diag]; omega
  | @cons x y z k ha hw ih =>
    have he := h.edge x y ha
    have ht := h.tri x y z
    omega

theorem realize {es d} (h : MetricCert es d) (x y : V) : Walk es x y (d x y) := by
  by_cases he : x=y
  · subst y
    rw [h.diag]
    exact .nil x
  · obtain ⟨z,hz,hk⟩ := h.step x y he
    rw [hk]
    exact .cons hz (realize h z y)
termination_by d x y
decreasing_by omega

def Shortest (es : List Edge) (d : V → V → Nat) : Prop :=
  ∀ x y, Walk es x y (d x y) ∧ ∀ k, Walk es x y k → d x y ≤ k

theorem cert_shortest {es d} (h : MetricCert es d) : Shortest es d :=
  fun x y => ⟨realize h x y, fun _ hw => lower h hw⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem certG : MetricCert G dG := by
  constructor <;> decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem certH : MetricCert H dH := by
  constructor <;> decide +kernel

def move (d : V → V → Nat) (s : State) (e : Edge) : Option State :=
  let (x,y) := e
  let a := s[x.val]!
  let b := s[y.val]!
  if x ≠ y ∧ a > 0 ∧ b > 0 ∧ a = d x y then
    some ((s.set! x.val 0).set! y.val (a+b))
  else none

def play (d : V → V → Nat) (s : State) (es : List Edge) : Option State :=
  match es with
  | [] => some s
  | e::rest => (move d s e).bind (fun s' => play d s' rest)
def start : State := Array.replicate 16 1
def finish (t : V) : State := (Array.replicate 16 0).set! t.val 16
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem old_success : ∀ t : V, play dG start oldPlays[t.val]! = some (finish t) := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem new_success : ∀ t : V, t ≠ 0 → t ≠ 1 → play dH start newPlays[t.val]! = some (finish t) := by decide +kernel

-- All final groups are trees built by moving an entire source pile into a
-- destination pile. We allow repeated labels, strengthening the obstruction.
inductive Tree where
  | leaf (v : V)
  | join (a b : Tree)
def root : Tree → V
  | .leaf x => x
  | .join _ b => root b
def size : Tree → Nat
  | .leaf _ => 1
  | .join a b => size a + size b
def labels : Tree → List V
  | .leaf x => [x]
  | .join a b => labels a ++ labels b
def Good (d : V → V → Nat) : Tree → Prop
  | .leaf _ => True
  | .join a b => Good d a ∧ Good d b ∧ d (root a) (root b) = size a

def value (i : Fin 2) (vs : List V) : Int := (vs.map (weight i)).sum

theorem size_pos (g : Tree) : 0 < size g := by
  induction g with
  | leaf => simp [size]
  | join a b ia ib => simp only [size]; omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem leaf_bound : ∀ (i : Fin 2) (v : V), v ≠ target i → bound i 1 v ≤ weight i v := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem join_bound : ∀ (i : Fin 2) (p q : Fin 6) (x y : V),
    0 < p.val → 0 < q.val → p.val+q.val ≤ ecc i → dH x y = p.val →
    bound i (p.val+q.val) y ≤ bound i p.val x + bound i q.val y := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem final_bound : ∀ (i : Fin 2) (v : V), v ≠ target i →
    dH v (target i) ≤ ecc i ∧ 0 ≤ bound i (dH v (target i)) v := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negative_total : ∀ i : Fin 2, value i vertices < 0 ∧ weight i (target i) = 0 := by decide +kernel

theorem tree_bound (i : Fin 2) (g : Tree) (hg : Good dH g) (hs : size g ≤ ecc i)
    (ht : target i ∉ labels g) : bound i (size g) (root g) ≤ value i (labels g) := by
  induction g with
  | leaf v =>
    have hn : v ≠ target i := by simpa [labels,ne_comm] using ht
    simpa [size,root,labels,value] using leaf_bound i v hn
  | join a b ia ib =>
    obtain ⟨ha,hb,hd⟩ := hg
    have hpa := size_pos a
    have hpb := size_pos b
    simp only [size] at hs
    simp only [labels,List.mem_append,not_or] at ht
    have h1 := ia ha (by omega) ht.1
    have h2 := ib hb (by omega) ht.2
    have he : ecc i ≤ 5 := by unfold ecc; split <;> omega
    have h3 := join_bound i ⟨size a,by omega⟩ ⟨size b,by omega⟩ (root a) (root b) hpa hpb hs hd
    change bound i (size a + size b) (root b) ≤ bound i (size a) (root a) + bound i (size b) (root b) at h3
    simp only [size,root,labels,value,List.map_append,List.sum_append] at h1 h2 ⊢
    omega

def Final (i : Fin 2) (g : Tree) : Prop := Good dH g ∧ root g ≠ target i ∧
  dH (root g) (target i) = size g

theorem final_nonnegative (i : Fin 2) (g : Tree) (hg : Final i g) (ht : target i ∉ labels g) :
    0 ≤ value i (labels g) := by
  obtain ⟨hgood,hne,hd⟩ := hg
  obtain ⟨he,hb⟩ := final_bound i (root g) hne
  rw [hd] at he hb
  have h := tree_bound i g hgood he ht
  omega

theorem value_perm (i : Fin 2) {a b : List V} (h : a.Perm b) : value i a = value i b := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [value] at ih ⊢; omega
  | swap x y l => simp [value]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem all_nonnegative (i : Fin 2) (gs : List Tree) (hg : ∀ g ∈ gs, Final i g)
    (ht : target i ∉ gs.flatMap labels) : 0 ≤ value i (gs.flatMap labels) := by
  induction gs with
  | nil => simp [value]
  | cons g gs ih =>
    simp only [List.flatMap_cons,List.mem_append,not_or] at ht
    have h1 := final_nonnegative i g (hg g (by simp)) ht.1
    have h2 := ih (fun z hz => hg z (by simp [hz])) ht.2
    simp only [List.flatMap_cons,value,List.map_append,List.sum_append] at h1 h2 ⊢
    omega

-- Every successful play gives such a partition: each merge joins its two
-- current disjoint label trees; read off the final tree's target spine.
theorem no_final_partition (i : Fin 2) : ¬ ∃ gs : List Tree,
    vertices.Perm (gs.flatMap labels ++ [target i]) ∧ (∀ g ∈ gs, Final i g) := by
  intro h
  obtain ⟨gs,hp,hg⟩ := h
  have hn := hp.nodup_iff.mp (List.nodup_finRange 16)
  have ht : target i ∉ gs.flatMap labels := by
    intro h
    exact (List.nodup_append.mp hn).2.2 (target i) h (target i) (by simp) rfl
  have hnon := all_nonnegative i gs hg ht
  have hsum := value_perm i hp
  obtain ⟨hneg,hzero⟩ := negative_total i
  simp [value,hzero] at hsum
  change (List.map (weight i) vertices).sum < 0 at hneg
  change 0 ≤ (List.map (weight i) (gs.flatMap labels)).sum at hnon
  omega

-- The counterexample has an old midpoint of eccentricity exactly five.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem midpoint_data : dG 0 3 = 2 ∧ dG 0 1 = 1 ∧ dG 1 3 = 1 ∧
    (∀ v : V, dG v 1 = dH v 1 ∧ dH v 1 ≤ 5) ∧ dH 15 1 = 5 ∧
    G.length = 15 ∧ (0,3) ∉ G ∧ G.Nodup ∧ (∀ e ∈ G, e.1 < e.2) := by decide +kernel

#print axioms certG
#print axioms certH
#print axioms cert_shortest
#print axioms old_success
#print axioms new_success
#print axioms no_final_partition
#print axioms midpoint_data
end MidpointFive5
