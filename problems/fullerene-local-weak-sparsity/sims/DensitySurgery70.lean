import Std

set_option warningAsError true
set_option autoImplicit false
namespace DensitySurgery70

-- A charge is represented in integral units. No bounded graph-size search.
structure ChargedEdge where
  u : Nat
  v : Nat
  a : Nat
  b : Nat
  deriving DecidableEq, BEq

def slots (e : ChargedEdge) : List Nat :=
  List.replicate e.a e.u ++ List.replicate e.b e.v

def allSlots (es : List ChargedEdge) : List Nat := es.flatMap slots

def load (es : List ChargedEdge) (v : Nat) : Nat := (allSlots es).count v

private theorem partition_length (p : Nat → Bool) (xs : List Nat) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> simp [hp, List.filter] <;> omega

-- A finite collection of slots supported on the selected vertices, at
-- most cap slots per vertex, has at most cap times their number of slots.
theorem slot_capacity (vs xs : List Nat) (cap : Nat)
    (support : ∀ x ∈ xs, x ∈ vs)
    (bounded : ∀ v ∈ vs, xs.count v ≤ cap) :
    xs.length ≤ cap * vs.length := by
  induction vs generalizing xs with
  | nil =>
    cases xs with
    | nil => simp
    | cons x xs => exact False.elim (by simpa using support x (by simp))
  | cons v vs ih =>
    let ys := xs.filter (fun x => !(x == v))
    have hs : ∀ x ∈ ys, x ∈ vs := by
      intro x hx
      obtain ⟨hx', hne⟩ := List.mem_filter.mp hx
      have hm := support x hx'
      simp only [List.mem_cons] at hm
      rcases hm with he | hm
      · subst x; simp at hne
      · exact hm
    have hb : ∀ x ∈ vs, ys.count x ≤ cap := by
      intro x hx
      exact Nat.le_trans (List.filter_sublist.count_le x) (bounded x (by simp [hx]))
    have hy := ih ys hs hb
    have hp := partition_length (fun x => x == v) xs
    have hc := bounded v (by simp)
    rw [List.count_eq_length_filter] at hc
    change (xs.filter (fun x => x == v)).length + ys.length = xs.length at hp
    rw [List.length_cons, Nat.mul_succ]
    omega

theorem slots_length (es : List ChargedEdge) (w : Nat)
    (weight : ∀ e ∈ es, e.a+e.b=w) :
    (allSlots es).length = w * es.length := by
  induction es with
  | nil => simp [allSlots]
  | cons e es ih =>
    have he := weight e (by simp)
    have ht := ih (fun f hf => weight f (by simp [hf]))
    simp [allSlots, slots, List.flatMap_cons, List.length_append, Nat.mul_succ] at ht ⊢
    omega

theorem slots_support (es : List ChargedEdge) (vs : List Nat)
    (endpoints : ∀ e ∈ es, e.u ∈ vs ∧ e.v ∈ vs) :
    ∀ x ∈ allSlots es, x ∈ vs := by
  intro x hx
  simp only [allSlots, List.mem_flatMap] at hx
  obtain ⟨e,he,hx⟩ := hx
  have hv := endpoints e he
  simp only [slots, List.mem_append, List.mem_replicate] at hx
  rcases hx with ⟨_,rfl⟩ | ⟨_,rfl⟩
  · exact hv.1
  · exact hv.2

theorem allSlots_sublist {es fs : List ChargedEdge} (h : es.Sublist fs) :
    (allSlots es).Sublist (allSlots fs) := by
  induction h with
  | slnil => simp [allSlots]
  | cons e h ih =>
    simp only [allSlots, List.flatMap_cons] at ih ⊢
    exact ih.trans (List.sublist_append_right _ _)
  | cons_cons e h ih =>
    simp only [allSlots, List.flatMap_cons] at ih ⊢
    exact (List.Sublist.refl (slots e)).append ih

theorem load_mono {es fs : List ChargedEdge} (h : es.Sublist fs) (v : Nat) :
    load es v ≤ load fs v := (allSlots_sublist h).count_le v

-- This covers arbitrary finite subgraphs by listing each selected edge
-- in inherited order and each selected vertex once. No connectivity needed.
theorem density_bound (es fs : List ChargedEdge) (vs : List Nat) (w cap : Nat)
    (selected : es.Sublist fs) (weight : ∀ e ∈ fs, e.a+e.b=w)
    (endpoints : ∀ e ∈ es, e.u ∈ vs ∧ e.v ∈ vs)
    (bounded : ∀ v ∈ vs, load fs v ≤ cap) :
    w * es.length ≤ cap * vs.length := by
  rw [← slots_length es w (fun e he => weight e (selected.subset he))]
  apply slot_capacity vs (allSlots es) cap (slots_support es vs endpoints)
  intro v hv
  exact Nat.le_trans (load_mono selected v) (bounded v hv)

-- Removing every edge incident to a bad vertex clips the load everywhere.
def clip (bad : Nat → Bool) (es : List ChargedEdge) : List ChargedEdge :=
  es.filter (fun e => !bad e.u && !bad e.v)

theorem clipped_load (bad : Nat → Bool) (es : List ChargedEdge) (cap v : Nat)
    (good : ∀ x, bad x = false → load es x ≤ cap) :
    load (clip bad es) v ≤ cap := by
  cases h : bad v with
  | false => exact Nat.le_trans (load_mono List.filter_sublist v) (good v h)
  | true =>
    have hz : v ∉ allSlots (clip bad es) := by
      intro hv
      simp only [allSlots, List.mem_flatMap] at hv
      obtain ⟨e,he,hv⟩ := hv
      have he' := (List.mem_filter.mp he).2
      simp only [Bool.and_eq_true] at he'
      simp only [slots, List.mem_append, List.mem_replicate] at hv
      rcases hv with ⟨_,heq⟩ | ⟨_,heq⟩
      · rw [← heq, h] at he'; simp at he'
      · rw [← heq, h] at he'; simp at he'
    have hzero := List.count_eq_zero.mpr hz
    simp [load, hzero]

-- Splitting an edge of weight w retains the endpoint charges, with the
-- fresh subdivision vertex receiving exactly w units.
def subdivide (e : ChargedEdge) (z w : Nat) : List ChargedEdge :=
  [⟨e.u,z,e.a,w-e.a⟩, ⟨z,e.v,w-e.b,e.b⟩]

theorem subdivision_weight (e : ChargedEdge) (z w : Nat) (h : e.a+e.b=w) :
    ∀ f ∈ subdivide e z w, f.a+f.b=w := by
  intro f hf
  simp [subdivide] at hf
  rcases hf with rfl | rfl <;> simp <;> omega

theorem subdivision_load (e : ChargedEdge) (z w x : Nat) (h : e.a+e.b=w) :
    load (subdivide e z w) x = load [e] x + (if z == x then w else 0) := by
  simp [subdivide, load, allSlots, slots, List.count_append, List.count_replicate]
  split <;> split <;> split <;> omega

-- A connector with L internal vertices has L+1 edges. With weight L
-- per edge, charge i to its left endpoint on edge i, and L-i to the
-- right endpoint. Both old endpoints get zero, every fresh interior
-- vertex receives L+1 units.
theorem connector_interior (L j : Nat) (h : 1 ≤ j ∧ j ≤ L) :
    (L-(j-1))+j=L+1 := by omega

theorem connector_endpoint (L : Nat) : (0 : Nat) + (L-L)=0 := by omega

theorem connector_weight (L i : Nat) (h : i ≤ L) : i+(L-i)=L := by omega

-- The following all-order list models verify the original 5/4 witness
-- independently by unit charges, rather than the core cardinality cases.
def core : List ChargedEdge :=
  [⟨0,1,2,2⟩,⟨0,2,2,2⟩,⟨0,3,1,3⟩,⟨1,2,1,3⟩,⟨1,3,2,2⟩]

def tail : Nat → List ChargedEdge
  | 0 => []
  | n+1 => tail n ++ [⟨n+3,n+4,0,4⟩]

def diamond (n : Nat) : List ChargedEdge := core ++ tail n

theorem tail_weight (n : Nat) : ∀ e ∈ tail n, e.a+e.b=4 := by
  induction n with
  | zero => simp [tail]
  | succ n ih =>
    intro e he
    simp only [tail, List.mem_append, List.mem_singleton] at he
    rcases he with he | rfl
    · exact ih e he
    · rfl

theorem tail_load (n v : Nat) :
    load (tail n) v = if 4≤v ∧ v<n+4 then 4 else 0 := by
  induction n with
  | zero => simp [tail, load, allSlots]
  | succ n ih =>
    have hs : load (tail (n+1)) v = load (tail n) v + (if n+4 == v then 4 else 0) := by
      simp [tail, load, allSlots, slots, List.flatMap_append, List.count_append]
      split <;> simp_all
    rw [hs,ih]
    simp only [beq_iff_eq]
    split <;> split <;> split <;> omega

theorem core_load (v : Nat) : load core v = if v<4 then 5 else 0 := by
  by_cases hv : v=0
  · subst v; decide
  by_cases hv1 : v=1
  · subst v; decide
  by_cases hv2 : v=2
  · subst v; decide
  by_cases hv3 : v=3
  · subst v; decide
  have h4 : ¬ v<4 := by omega
  simp [core, load, allSlots, slots,
    Ne.symm hv, Ne.symm hv1, Ne.symm hv2, Ne.symm hv3, h4]

theorem diamond_weight (n : Nat) : ∀ e ∈ diamond n, e.a+e.b=4 := by
  intro e he
  simp only [diamond, List.mem_append] at he
  rcases he with he | he
  · simp [core] at he
    rcases he with rfl | rfl | rfl | rfl | rfl <;> decide
  · exact tail_weight n e he

theorem diamond_load (n v : Nat) : load (diamond n) v ≤ 5 := by
  have h : load (diamond n) v = load core v + load (tail n) v := by
    simp [diamond, load, allSlots, List.flatMap_append, List.count_append]
  rw [h, core_load, tail_load]
  split <;> split <;> omega

theorem diamond_density_upper (n : Nat) (es : List ChargedEdge) (vs : List Nat)
    (selected : es.Sublist (diamond n))
    (endpoints : ∀ e ∈ es, e.u ∈ vs ∧ e.v ∈ vs) :
    4*es.length ≤ 5*vs.length :=
  density_bound es (diamond n) vs 4 5 selected (diamond_weight n) endpoints
    (fun v _ => diamond_load n v)

theorem diamond_density_witness (n : Nat) :
    core.Sublist (diamond n) ∧ 4*core.length=5*([0,1,2,3] : List Nat).length := by
  refine ⟨?_, by decide⟩
  exact List.sublist_append_left _ _

#print axioms slot_capacity
#print axioms density_bound
#print axioms clipped_load
#print axioms subdivision_weight
#print axioms subdivision_load
#print axioms connector_interior
#print axioms connector_endpoint
#print axioms connector_weight
#print axioms tail_load
#print axioms diamond_density_upper
#print axioms diamond_density_witness

end DensitySurgery70
