import Std
namespace RomanReview32

abbrev V := Fin 10

def height (v : V) : Nat :=
  if v.val < 2 then 0 else if v.val = 2 then 1 else if v.val < 5 then 2
  else if v.val < 7 then 3 else if v.val = 7 then 4 else 5

def Adj (u v : V) : Prop :=
  u ≠ v ∧ height u ≤ height v + 1 ∧ height v ≤ height u + 1

instance (u v : V) : Decidable (Adj u v) := by unfold Adj; infer_instance

theorem adj_symm {u v : V} (h : Adj u v) : Adj v u :=
  ⟨Ne.symm h.1,h.2.2,h.2.1⟩

theorem adj_irrefl (v : V) : ¬ Adj v v := fun h => h.1 rfl

def degree (v : V) : Nat := ((List.finRange 10).filter (fun w => decide (Adj v w))).length

theorem even_degree : ∀ v : V, degree v % 2 = 0 := by decide
theorem max_degree_four : ∀ v : V, degree v ≤ 4 := by decide

theorem peo : ∀ u v w : V, u.val < v.val → u.val < w.val →
    Adj u v → Adj u w → v ≠ w → Adj v w := by decide

-- Induced-cycle semantics: cyclic adjacency is exactly consecutive positions,
-- including the wraparound pair. No cycle of length >= 4 can satisfy it.
def cyclicAdj (k i j : Nat) : Prop :=
  i+1=j ∨ j+1=i ∨ (i=0 ∧ j+1=k) ∨ (j=0 ∧ i+1=k)

theorem min_vertex (xs : List V) (hne : xs ≠ []) :
    ∃ u ∈ xs, ∀ v ∈ xs, u.val ≤ v.val := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    by_cases he : xs = []
    · subst xs
      exact ⟨x, by simp, by simp⟩
    obtain ⟨u,hu,hmin⟩ := ih he
    by_cases hxu : x.val ≤ u.val
    · refine ⟨x,by simp,?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with rfl | hv
      · exact Nat.le_refl _
      · exact Nat.le_trans hxu (hmin v hv)
    · refine ⟨u,List.mem_cons_of_mem _ hu,?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with rfl | hv
      · omega
      · exact hmin v hv

theorem no_induced_cycle (xs : List V) (hlen : 4 ≤ xs.length) (hnd : xs.Nodup)
    (hc : ∀ i j (hi : i < xs.length) (hj : j < xs.length),
      i ≠ j → (Adj xs[i] xs[j] ↔ cyclicAdj xs.length i j)) : False := by
  have hne : xs ≠ [] := by intro he; simp [he] at hlen
  obtain ⟨u,hu,hmin⟩ := min_vertex xs hne
  obtain ⟨i,hi,hu'⟩ := List.mem_iff_getElem.mp hu
  let p := if i=0 then xs.length-1 else i-1
  let q := if i+1=xs.length then 0 else i+1
  have hp : p < xs.length := by dsimp [p]; split <;> omega
  have hq : q < xs.length := by dsimp [q]; split <;> omega
  have hip : i ≠ p := by dsimp [p]; split <;> omega
  have hiq : i ≠ q := by dsimp [q]; split <;> omega
  have hpq : p ≠ q := by dsimp [p,q]; split <;> split <;> omega
  have cap : cyclicAdj xs.length i p := by unfold cyclicAdj; dsimp [p]; split <;> omega
  have caq : cyclicAdj xs.length i q := by unfold cyclicAdj; dsimp [q]; split <;> omega
  have hnot : ¬ cyclicAdj xs.length p q := by unfold cyclicAdj; dsimp [p,q]; split <;> split <;> omega
  have hep : xs[i] ≠ xs[p] := fun he => hip (hnd.getElem_inj.mp he)
  have heq : xs[i] ≠ xs[q] := fun he => hiq (hnd.getElem_inj.mp he)
  have hpq' : xs[p] ≠ xs[q] := fun he => hpq (hnd.getElem_inj.mp he)
  have hlep : xs[i].val ≤ xs[p].val := by rw [hu']; exact hmin _ (List.getElem_mem hp)
  have hleq : xs[i].val ≤ xs[q].val := by rw [hu']; exact hmin _ (List.getElem_mem hq)
  have hltp : xs[i].val < xs[p].val := by
    have hn : xs[i].val ≠ xs[p].val := fun he => hep (Fin.ext he)
    omega
  have hltq : xs[i].val < xs[q].val := by
    have hn : xs[i].val ≠ xs[q].val := fun he => heq (Fin.ext he)
    omega
  have hadj := peo xs[i] xs[p] xs[q] hltp hltq
      ((hc i p hi hp hip).mpr cap) ((hc i q hi hq hiq).mpr caq) hpq'
  exact hnot ((hc p q hp hq hpq).mp hadj)

inductive Walk : Nat → V → V → Prop where
  | nil (v : V) : Walk 0 v v
  | cons {n : Nat} {u v w : V} : Adj u v → Walk n v w → Walk (n+1) u w

theorem walk_append {n m : Nat} {u v w : V} (p : Walk n u v) (q : Walk m v w) :
    Walk (n+m) u w := by
  induction p with
  | nil => simpa using q
  | @cons n u v x h p ih =>
    have hp := Walk.cons h (ih q)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hp

theorem walk_reverse {n : Nat} {u v : V} (p : Walk n u v) : Walk n v u := by
  induction p with
  | nil => exact Walk.nil _
  | @cons n u v w h p ih =>
    exact walk_append ih (Walk.cons (adj_symm h) (Walk.nil u))

def route (v : V) : List V :=
  match v.val with
  | 0 => []
  | 1 | 2 => [0]
  | 3 | 4 => [2,0]
  | 5 | 6 => [3,2,0]
  | 7 => [5,3,2,0]
  | _ => [7,5,3,2,0]

def routeOK (u : V) : List V → Bool
  | [] => u == 0
  | v::vs => decide (Adj u v) && routeOK v vs

theorem route_sound (u : V) (xs : List V) (h : routeOK u xs = true) :
    Walk xs.length u 0 := by
  induction xs generalizing u with
  | nil =>
    have hu : u = 0 := beq_iff_eq.mp h
    subst u
    exact Walk.nil 0
  | cons v vs ih =>
    have hh := Bool.and_eq_true_iff.mp h
    exact Walk.cons (of_decide_eq_true hh.1) (ih v hh.2)

theorem all_routes : ∀ v : V, routeOK v (route v) = true := by decide

theorem connected (u v : V) : ∃ n : Nat, Walk n u v :=
  ⟨(route u).length+(route v).length,
   walk_append (route_sound u (route u) (all_routes u))
      (walk_reverse (route_sound v (route v) (all_routes v)))⟩

theorem height_bound {n : Nat} {u v : V} (p : Walk n u v) :
    height v ≤ height u + n := by
  induction p with
  | nil => simp
  | @cons n u v w h p ih =>
    have h' := h.2.2
    omega

theorem distance_ge_five (n : Nat) (p : Walk n 0 9) : 5 ≤ n := by
  have h := height_bound p
  change 5 ≤ 0+n at h
  omega

theorem distance_le_five : Walk 5 0 9 := by
  have h : Walk 5 9 0 := route_sound 9 (route 9) (all_routes 9)
  exact walk_reverse h

def representative (h : Nat) : V :=
  match h with
  | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 5 | 4 => 7 | _ => 8

def routeBetween (u v : V) : List V :=
  if u=v then [] else if height u ≤ height v then
    ((List.range (height v-height u-1)).map (fun i => representative (height u+i+1))) ++ [v]
  else ((List.range (height u-height v-1)).map (fun i => representative (height u-i-1))) ++ [v]

def routeOKTo (u v : V) : List V → Bool
  | [] => u == v
  | x::xs => decide (Adj u x) && routeOKTo x v xs

theorem route_to_sound (u v : V) (xs : List V) (h : routeOKTo u v xs = true) :
    Walk xs.length u v := by
  induction xs generalizing u with
  | nil =>
    have he : u=v := beq_iff_eq.mp h
    subst u
    exact Walk.nil _
  | cons x xs ih =>
    have hh := Bool.and_eq_true_iff.mp h
    exact Walk.cons (of_decide_eq_true hh.1) (ih x hh.2)

theorem all_pair_routes : ∀ u v : V,
    routeOKTo u v (routeBetween u v) = true ∧ (routeBetween u v).length ≤ 5 := by decide

theorem diameter_at_most_five (u v : V) : ∃ n : Nat, n ≤ 5 ∧ Walk n u v :=
  ⟨(routeBetween u v).length, (all_pair_routes u v).2,
   route_to_sound u v (routeBetween u v) (all_pair_routes u v).1⟩

-- Exact Roman domination semantics on the ten graph vertices. A label list
-- has length 10, entries 0,1,2, and every zero is adjacent to a two.
def label (xs : List Nat) (v : V) : Nat := xs[v.val]?.getD 0

def roman (xs : List Nat) : Bool :=
  xs.length == 10 && xs.all (· ≤ 2) && (List.finRange 10).all (fun v =>
    label xs v != 0 || (List.finRange 10).any (fun w => decide (Adj v w) && label xs w == 2))

def rdf : List Nat := [0,0,2,0,0,0,0,2,0,0]

theorem rdf_valid : roman rdf = true := by decide

theorem rdf_weight : rdf.sum = 4 := by decide

-- Exact enumeration of all bounded-weight label vectors, not sampling.
def assignments : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, b => ([0,1,2].filter (· ≤ b)).flatMap fun x =>
    (assignments n (b-x)).map (x::·)

theorem assignments_complete (xs : List Nat) (b : Nat)
    (hb : ∀ x ∈ xs, x ≤ 2) (hs : xs.sum ≤ b) : xs ∈ assignments xs.length b := by
  induction xs generalizing b with
  | nil => simp [assignments]
  | cons x xs ih =>
    have hx : x ≤ 2 := hb x (by simp)
    have hxb : x ≤ b := by simp at hs; omega
    have hmem : x ∈ [0,1,2] := by
      have hx' : x = 0 ∨ x = 1 ∨ x = 2 := by omega
      simpa using hx'
    have ht : ∀ y ∈ xs, y ≤ 2 := fun y hy => hb y (List.mem_cons_of_mem _ hy)
    have hsum : xs.sum ≤ b-x := by simp at hs; omega
    simp only [List.length_cons, assignments, List.mem_flatMap, List.mem_filter, decide_eq_true_eq,
      List.mem_map]
    exact ⟨x, ⟨hmem,hxb⟩, xs, ih (b-x) ht hsum, rfl⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem exclude_weight_three : (assignments 10 3).all (fun xs => !(roman xs)) = true := by decide

theorem roman_weight_lower (xs : List Nat) (hr : roman xs = true) : 4 ≤ xs.sum := by
  have h := Bool.and_eq_true_iff.mp hr
  have h' := Bool.and_eq_true_iff.mp h.1
  have hl : xs.length = 10 := beq_iff_eq.mp h'.1
  have hb : ∀ x ∈ xs, x ≤ 2 := fun x hx => of_decide_eq_true (List.all_eq_true.mp h'.2 x hx)
  by_cases hn : 4 ≤ xs.sum
  · exact hn
  exfalso
  have hs : xs.sum ≤ 3 := by omega
  have hm := assignments_complete xs 3 hb hs
  rw [hl] at hm
  have hh := List.all_eq_true.mp exclude_weight_three xs hm
  simp [hr] at hh

theorem exact_roman_four : (∃ xs, roman xs = true ∧ xs.sum = 4) ∧
    ∀ xs, roman xs = true → 4 ≤ xs.sum :=
  ⟨⟨rdf,rdf_valid,rdf_weight⟩,roman_weight_lower⟩

#print axioms no_induced_cycle
#print axioms diameter_at_most_five
#print axioms peo
#print axioms even_degree
#print axioms connected
#print axioms distance_ge_five
#print axioms exact_roman_four
end RomanReview32
