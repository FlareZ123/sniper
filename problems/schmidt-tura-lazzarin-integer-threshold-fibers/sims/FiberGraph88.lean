import Std

set_option linter.unusedSimpArgs false

namespace FiberGraph88

-- Actual individual vertices, not a weighted quotient graph. A 0-based
-- block j has a(j) independent vertices adjacent to clique indices <= j.
inductive Vertex where
  | clique (i : Nat)
  | leaf (j t : Nat)
  deriving DecidableEq, BEq

def vertices (c : Nat) (a : Nat → Nat) : List Vertex :=
  (List.range c).map Vertex.clique ++
  (List.range c).flatMap (fun j => (List.range (a j)).map (Vertex.leaf j))

def adjacent : Vertex → Vertex → Bool
  | .clique i, .clique j => decide (i ≠ j)
  | .clique i, .leaf j _ => decide (i ≤ j)
  | .leaf j _, .clique i => decide (i ≤ j)
  | .leaf _ _, .leaf _ _ => false

@[simp] theorem adjCC (i j : Nat) : adjacent (.clique i) (.clique j) = decide (i ≠ j) := rfl
@[simp] theorem adjCL (i j t : Nat) : adjacent (.clique i) (.leaf j t) = decide (i ≤ j) := rfl
@[simp] theorem adjLC (i j t : Nat) : adjacent (.leaf j t) (.clique i) = decide (i ≤ j) := rfl
@[simp] theorem adjLL (i s j t : Nat) : adjacent (.leaf i s) (.leaf j t) = false := rfl

theorem adjacent_symm (u v : Vertex) : adjacent u v = adjacent v u := by
  cases u <;> cases v <;> simp [adjacent, ne_comm]

theorem adjacent_irrefl (u : Vertex) : adjacent u u = false := by
  cases u <;> simp [adjacent]

def sumMap {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

def prefixSum (x : Nat → Rat) (n : Nat) : Rat := sumMap (List.range n) x

def value (k : Rat) (x : Nat → Rat) : Vertex → Rat
  | .clique i => x i
  | .leaf j _ => prefixSum x (j+1) / k

@[simp] theorem valC (k : Rat) (x : Nat → Rat) (i : Nat) : value k x (.clique i) = x i := rfl
@[simp] theorem valL (k : Rat) (x : Nat → Rat) (j t : Nat) : value k x (.leaf j t) = prefixSum x (j+1) / k := rfl

def row (vs : List Vertex) (x : Vertex → Rat) (v : Vertex) : Rat :=
  sumMap vs (fun w => if adjacent v w then x w else 0)

@[simp] theorem sumMap_nil {α : Type} (f : α → Rat) : sumMap [] f = 0 := rfl
@[simp] theorem sumMap_cons {α : Type} (a : α) (l : List α) (f : α → Rat) :
    sumMap (a::l) f = f a + sumMap l f := rfl

theorem sumMap_append {α : Type} (l r : List α) (f : α → Rat) :
    sumMap (l++r) f = sumMap l f + sumMap r f := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons a l ih => simp [ih, Rat.add_assoc]

theorem sumMap_map {α β : Type} (l : List α) (f : α → β) (g : β → Rat) :
    sumMap (l.map f) g = sumMap l (fun a => g (f a)) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem sumMap_flatMap {α β : Type} (l : List α) (f : α → List β) (g : β → Rat) :
    sumMap (l.flatMap f) g = sumMap l (fun a => sumMap (f a) g) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.flatMap_cons, sumMap_append, ih]

theorem sumMap_congr {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ a ∈ l, f a = g a) : sumMap l f = sumMap l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [sumMap_cons, sumMap_cons, h a (by simp)]
    rw [ih (fun b hb => h b (by simp [hb]))]

theorem const_sum (n : Nat) (v : Rat) :
    sumMap (List.range n) (fun _ => v) = (n : Rat) * v := by
  induction n with
  | zero => simp [sumMap]
  | succ n ih =>
    rw [List.range_succ, sumMap_append, ih]
    simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
    grind

theorem partial_succ (x : Nat → Rat) (n : Nat) :
    prefixSum x (n+1) = prefixSum x n + x n := by
  unfold prefixSum
  rw [List.range_succ, sumMap_append]
  simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]

theorem partial_pos (x : Nat → Rat) (n : Nat) (hn : 0 < n)
    (h : ∀ i < n, 0 < x i) : 0 < prefixSum x n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [partial_succ]
    have hp := h n (by omega)
    by_cases hn' : 0 < n
    · have hp' := ih hn' (fun i hi => h i (by omega))
      grind
    · have he : n = 0 := by omega
      subst n
      simp [prefixSum, Rat.zero_add] at *
      exact hp

theorem sum_except (x : Nat → Rat) (c i : Nat) (hi : i < c) :
    sumMap (List.range c) (fun j => if i ≠ j then x j else 0) = prefixSum x c - x i := by
  induction c with
  | zero => omega
  | succ c ih =>
    rw [List.range_succ, sumMap_append, partial_succ]
    by_cases he : i = c
    · subst i
      have hh : sumMap (List.range c) (fun j => if c ≠ j then x j else 0) = prefixSum x c := by
        unfold prefixSum
        apply sumMap_congr
        intro j hj
        have hj' := List.mem_range.mp hj
        simp [show c ≠ j by omega]
      rw [hh]
      simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
      grind
    · have hlt : i < c := by omega
      rw [ih hlt]
      simp [he]
      grind

theorem sum_le_index (x : Nat → Rat) (c j : Nat) (hj : j < c) :
    sumMap (List.range c) (fun i => if i ≤ j then x i else 0) = prefixSum x (j+1) := by
  induction c with
  | zero => omega
  | succ c ih =>
    rw [List.range_succ, sumMap_append]
    by_cases he : j = c
    · subst j
      have hh : sumMap (List.range c) (fun i => if i ≤ c then x i else 0) = prefixSum x c := by
        unfold prefixSum
        apply sumMap_congr
        intro i hi
        simp [Nat.le_of_lt (List.mem_range.mp hi)]
      rw [hh, partial_succ]
      simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
    · rw [ih (by omega)]
      simp [show ¬c ≤ j by omega, Rat.add_zero]

def independentSum (k : Rat) (x : Nat → Rat) (a : Nat → Nat) (c i : Nat) : Rat :=
  sumMap (List.range c) (fun j => if i ≤ j then (a j : Rat) * (prefixSum x (j+1) / k) else 0)

theorem clique_row (k : Rat) (x : Nat → Rat) (a : Nat → Nat) (c i : Nat) (hi : i < c) :
    row (vertices c a) (value k x) (.clique i) =
      prefixSum x c - x i + independentSum k x a c i := by
  unfold row vertices
  rw [sumMap_append, sumMap_map, sumMap_flatMap]
  simp only [adjCC, adjCL, adjLC, adjLL, valC, valL, decide_eq_true_eq]
  rw [sum_except x c i hi]
  unfold independentSum
  congr 1
  apply sumMap_congr
  intro j hj
  rw [sumMap_map]
  simp only [adjCC, adjCL, adjLC, adjLL, valC, valL, decide_eq_true_eq]
  by_cases h : i ≤ j
  · simp [h, const_sum]
  · simp [h, const_sum]

theorem leaf_row (k : Rat) (x : Nat → Rat) (a : Nat → Nat) (c j t : Nat) (hj : j < c) :
    row (vertices c a) (value k x) (.leaf j t) = prefixSum x (j+1) := by
  unfold row vertices
  rw [sumMap_append, sumMap_map, sumMap_flatMap]
  simp only [adjCC, adjCL, adjLC, adjLL, valC, valL, decide_eq_true_eq]
  rw [sum_le_index x c j hj]
  have hz : sumMap (List.range c) (fun j' => sumMap ((List.range (a j')).map (Vertex.leaf j'))
    (fun w => if adjacent (.leaf j t) w then value k x w else 0)) = 0 := by
    have he : ∀ j' ∈ List.range c, sumMap ((List.range (a j')).map (Vertex.leaf j'))
        (fun w => if adjacent (.leaf j t) w then value k x w else 0) = 0 := by
      intro j' hj'
      rw [sumMap_map]
      simp [adjacent, const_sum]
    rw [sumMap_congr _ _ (fun _ => 0) he, const_sum]
    simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
  rw [hz]
  simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]

theorem mem_vertices_iff (c : Nat) (a : Nat → Nat) (v : Vertex) :
    v ∈ vertices c a ↔ (match v with | .clique i => i<c | .leaf j t => j<c ∧ t<a j) := by
  cases v <;> simp [vertices, List.mem_flatMap, List.mem_map, List.mem_range]

theorem vertices_nodup (c : Nat) (a : Nat → Nat) : (vertices c a).Nodup := by
  unfold vertices
  rw [List.nodup_append]
  refine ⟨?_, ?_, ?_⟩
  · exact List.Pairwise.map Vertex.clique (fun i j h he => h (Vertex.clique.inj he)) List.nodup_range
  · change List.Pairwise (· ≠ ·) _
    rw [List.pairwise_flatMap]
    constructor
    · intro j hj
      exact List.Pairwise.map (Vertex.leaf j) (fun i t h he => h (Vertex.leaf.inj he).2) List.nodup_range
    · refine List.Pairwise.imp ?_ (List.nodup_range (n := c))
      intro i j h u hu v hv he
      rcases List.mem_map.mp hu with ⟨s, hs, rfl⟩
      rcases List.mem_map.mp hv with ⟨t, ht, rfl⟩
      exact h (Vertex.leaf.inj he).1
  · intro u hu v hv he
    rcases List.mem_map.mp hu with ⟨i, hi, rfl⟩
    rcases List.mem_flatMap.mp hv with ⟨j, hj, hv⟩
    rcases List.mem_map.mp hv with ⟨t, ht, rfl⟩
    cases he

theorem universal_root (c : Nat) (a : Nat → Nat) (hc : 0 < c) :
    Vertex.clique 0 ∈ vertices c a ∧
      ∀ v ∈ vertices c a, v ≠ Vertex.clique 0 → adjacent (.clique 0) v = true := by
  refine ⟨(mem_vertices_iff c a _).mpr hc, ?_⟩
  intro v hv hne
  cases v with
  | clique i => simp [adjCC, show 0 ≠ i by intro he; subst i; exact hne rfl]
  | leaf j t => simp

-- A creation order that literally inserts isolated then dominating vertices.
def block (a : Nat → Nat) (j : Nat) : List Vertex :=
  (List.range (a j)).map (Vertex.leaf j) ++ [.clique j]

def creation (c : Nat) (a : Nat → Nat) : List Vertex :=
  (List.range c).reverse.flatMap (block a)

def isClique : Vertex → Bool
  | .clique _ => true
  | .leaf _ _ => false

theorem block_mem (a : Nat → Nat) (j : Nat) (v : Vertex) :
    v ∈ block a j ↔ (match v with | .clique i => i=j | .leaf i t => i=j ∧ t<a j) := by
  cases v <;> simp [block, List.mem_map, List.mem_range, eq_comm] <;> grind

theorem creation_mem (c : Nat) (a : Nat → Nat) (v : Vertex) :
    v ∈ creation c a ↔ v ∈ vertices c a := by
  simp only [creation, List.mem_flatMap, List.mem_reverse, List.mem_range, block_mem, mem_vertices_iff]
  cases v <;> simp_all <;> grind

theorem creation_nodup (c : Nat) (a : Nat → Nat) : (creation c a).Nodup := by
  unfold creation
  change List.Pairwise (· ≠ ·) _
  rw [List.pairwise_flatMap]
  refine ⟨?_, ?_⟩
  · intro j hj
    unfold block
    rw [List.pairwise_append]
    refine ⟨List.Pairwise.map (Vertex.leaf j) (fun i t h he => h (Vertex.leaf.inj he).2) List.nodup_range, by simp, ?_⟩
    intro u hu v hv he
    rcases List.mem_map.mp hu with ⟨t, ht, rfl⟩
    simp at hv
    subst v
    cases hv
  · rw [List.pairwise_reverse]
    refine List.Pairwise.imp ?_ (List.nodup_range (n:=c))
    intro i j h u hu v hv he
    subst v
    rw [block_mem] at hu hv
    cases u <;> simp_all

theorem creation_edges (c : Nat) (a : Nat → Nat) :
    (creation c a).Pairwise (fun u v => adjacent u v = isClique v) := by
  unfold creation
  rw [List.pairwise_flatMap]
  constructor
  · intro j hj
    unfold block
    rw [List.pairwise_append]
    refine ⟨?_, by simp, ?_⟩
    · rw [List.pairwise_map]
      refine List.Pairwise.imp ?_ (List.nodup_range (n:=a j))
      intro i t h
      rfl
    · intro u hu v hv
      rcases List.mem_map.mp hu with ⟨t, ht, rfl⟩
      simp at hv
      subst v
      simp [isClique]
  · rw [List.pairwise_reverse]
    refine List.Pairwise.imp ?_ (List.pairwise_lt_range (n:=c))
    intro i j hij u hu v hv
    rw [block_mem] at hu hv
    cases u <;> cases v <;> simp_all [isClique] <;> omega

-- Equivalence of the compressed clique equations and every individual
-- adjacency row. Values at independent vertices are forced by their rows.
def compressed (k : Rat) (a : Nat → Nat) (c : Nat) (x : Nat → Rat) : Prop :=
  ∀ i < c, (k+1)*x i = prefixSum x c + independentSum k x a c i

def positiveEigen (k : Rat) (a : Nat → Nat) (c : Nat) (z : Vertex → Rat) : Prop :=
  ∀ v ∈ vertices c a, 0 < z v ∧ row (vertices c a) z v = k*z v

theorem actual_eigen (k : Rat) (hk : 0 < k) (a : Nat → Nat) (c : Nat) (x : Nat → Rat)
    (hx : ∀ i < c, 0 < x i) (h : compressed k a c x) :
    positiveEigen k a c (value k x) := by
  intro v hv
  rw [mem_vertices_iff] at hv
  cases v with
  | clique i =>
    simp only [value]
    refine ⟨hx i hv, ?_⟩
    rw [clique_row _ _ _ _ _ hv]
    have hh := h i hv
    grind
  | leaf j t =>
    have hj : j < c := hv.1
    have hp := partial_pos x (j+1) (by omega) (fun i hi => hx i (by omega))
    have hk0 : k ≠ 0 := by grind
    have he := Rat.div_mul_cancel (a := prefixSum x (j+1)) hk0
    simp only [value]
    constructor
    · exact Rat.mul_pos hp (Rat.inv_pos.mpr hk)
    · rw [leaf_row _ _ _ _ _ _ hj]
      grind

-- Any literal individual-row eigenvector of positive index has exactly the
-- required independent coordinates, hence the compressed equations. This is
-- not restricted to vectors built by the recurrence.
theorem compress_actual (k : Rat) (hk : 0 < k) (a : Nat → Nat) (c : Nat) (z : Vertex → Rat)
    (h : positiveEigen k a c z) :
    let x := fun i => z (.clique i)
    (∀ i < c, 0 < x i) ∧ compressed k a c x := by
  dsimp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
  have hk0 : k ≠ 0 := by grind
  have hv : ∀ v ∈ vertices c a, z v = value k (fun i => z (.clique i)) v := by
    intro v hvm
    rw [mem_vertices_iff] at hvm
    cases v with
    | clique i => rfl
    | leaf j t =>
      have hrow := (h (.leaf j t) ((mem_vertices_iff c a _).mpr hvm)).2
      have hh : row (vertices c a) z (.leaf j t) = prefixSum (fun i => z (.clique i)) (j+1) := by
        unfold row vertices
        rw [sumMap_append, sumMap_map, sumMap_flatMap]
        simp only [adjCC, adjCL, adjLC, adjLL, decide_eq_true_eq]
        rw [sum_le_index _ c j hvm.1]
        have hz : sumMap (List.range c) (fun j' => sumMap ((List.range (a j')).map (Vertex.leaf j'))
          (fun w => if adjacent (.leaf j t) w then z w else 0)) = 0 := by
          rw [sumMap_congr _ _ (fun _ => 0) (by intro j' hj'; rw [sumMap_map]; simp [adjacent, const_sum]), const_sum]
          simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
        rw [hz]
        simp [Rat.add_zero, Rat.zero_add, Rat.mul_zero, Rat.zero_mul]
      rw [hh] at hrow
      simp only [value]
      have hm := Rat.div_mul_cancel (a := prefixSum (fun i => z (.clique i)) (j+1)) hk0
      grind
  refine ⟨?_, ?_⟩
  · intro i hi
    exact (h (.clique i) ((mem_vertices_iff c a _).mpr hi)).1
  · intro i hi
    have hh := (h (.clique i) ((mem_vertices_iff c a _).mpr hi)).2
    have hr : row (vertices c a) z (.clique i) = row (vertices c a) (value k (fun j => z (.clique j))) (.clique i) := by
      unfold row
      apply sumMap_congr
      intro v hm
      rw [hv v hm]
    rw [hr, clique_row _ _ _ _ _ hi] at hh
    grind

#print axioms adjacent_symm
#print axioms adjacent_irrefl
#print axioms mem_vertices_iff
#print axioms vertices_nodup
#print axioms universal_root
#print axioms creation_mem
#print axioms creation_nodup
#print axioms creation_edges
#print axioms clique_row
#print axioms leaf_row
#print axioms actual_eigen
#print axioms compress_actual

end FiberGraph88
