import Std

namespace PackingDegree

/-- Lower bound on a sum from a pointwise lower bound. -/
theorem sum_ge_mul_length (xs : List Nat) (c : Nat)
    (h : ∀ x ∈ xs, c ≤ x) : c * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ]
    omega

/-- Exact shifted sum for entries known to exceed the shift. -/
theorem sum_sub_add (xs : List Nat) (c : Nat)
    (h : ∀ x ∈ xs, c ≤ x) :
    (xs.map (fun x => x - c)).sum + c * xs.length = xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- Abstract arithmetic core of the 13-edge four-uniform packing reduction.
The low and high lists are the incidence degrees of the nonisolated vertices.
The final assumption is the sum of all codegree upper bounds for each low
vertex, with the other low vertices excluded by the pair constraint. -/
theorem atMostEight
    (low high : List Nat)
    (hlow : ∀ d ∈ low, 4 ≤ d ∧ d ≤ 5)
    (hhigh : ∀ d ∈ high, 6 ≤ d)
    (htotal : low.sum + high.sum = 52)
    (hinc : low.sum ≤ 13)
    (hcode : ∀ d ∈ low, 3*d ≤ (high.map (fun h => h+d-10)).sum) :
    low.length + high.length ≤ 8 := by
  have l4 := sum_ge_mul_length low 4 (fun d hd => (hlow d hd).1)
  have h6 := sum_ge_mul_length high 6 hhigh
  have ll : low.length ≤ 3 := by omega
  by_cases hn : low.length + high.length ≤ 8
  · exact hn
  · have nine : low.length + high.length = 9 := by omega
    have no4 : 4 ∉ low := by
      intro h4
      have bound := hcode 4 h4
      have shift := sum_sub_add high 6 hhigh
      have eq : (high.map (fun h => h+4-10)).sum = (high.map (fun h => h-6)).sum := by
        congr 1
      rw [eq] at bound
      omega
    have low5 : ∀ d ∈ low, 5 ≤ d := by
      intro d hd
      have hb := hlow d hd
      by_cases hh : 5 ≤ d
      · exact hh
      · have : d = 4 := by omega
        subst d
        exact False.elim (no4 hd)
    have l5 := sum_ge_mul_length low 5 low5
    have ll2 : low.length = 2 := by omega
    have hh7 : high.length = 7 := by omega
    have hs : high.sum = 42 := by omega
    have some5 : 5 ∈ low := by
      cases low with
      | nil => simp at ll2
      | cons a xs =>
        have ha := hlow a (by simp)
        have hb := low5 a (by simp)
        have : a = 5 := by omega
        simp [this]
    have bound := hcode 5 some5
    have shift := sum_sub_add high 5 (fun d hd => by have h := hhigh d hd; omega)
    have eq : (high.map (fun h => h+5-10)).sum = (high.map (fun h => h-5)).sum := by
      congr 1
    rw [eq] at bound
    omega

#print axioms atMostEight
end PackingDegree

namespace PackingWitness

def before (a b : Nat) : List Nat → Bool
  | [] => false
  | x :: xs => if x == a then xs.contains b else before a b xs

theorem before_mem {a b : Nat} {xs : List Nat} (h : before a b xs = true) :
    a ∈ xs ∧ b ∈ xs := by
  induction xs with
  | nil => simp [before] at h
  | cons x xs ih =>
    by_cases hxa : x = a
    · subst x
      simp [before] at h
      simp [h]
    · have h' : before a b xs = true := by simpa [before, hxa] using h
      have hm := ih h'
      exact ⟨List.mem_cons_of_mem _ hm.1, List.mem_cons_of_mem _ hm.2⟩

theorem before_asymm {a b : Nat} {xs : List Nat} (hn : xs.Nodup)
    (h : before a b xs = true) : before b a xs = false := by
  induction xs with
  | nil => simp [before] at h
  | cons x xs ih =>
    have hnx := List.nodup_cons.mp hn
    by_cases hxa : x = a
    · subst x
      have hb : b ∈ xs := by simpa [before] using h
      have hba : b ≠ a := by
        intro e
        subst b
        exact hnx.1 hb
      have ht : before b a xs = false := by
        cases e : before b a xs with
        | false => rfl
        | true => exact False.elim (hnx.1 (before_mem e).2)
      simp [before, Ne.symm hba, ht]
    · have ht : before a b xs = true := by simpa [before, hxa] using h
      have hmb := (before_mem ht).2
      have hxb : x ≠ b := by
        intro e
        subst x
        exact hnx.1 hmb
      simp [before, hxb, ih hnx.2 ht]

def compatible (a b : List Nat) : Bool :=
  (a.any (fun x => !(b.contains x)) || b.any (fun x => !(a.contains x))) &&
  a.any (fun x => a.any (fun y => before x y a && before y x b))

/-- The support comparison used by the finite graph excludes repeated supports. -/
theorem compatible_distinct_support {a b : List Nat} (h : compatible a b = true) :
    ¬ (∀ x, x ∈ a ↔ x ∈ b) := by
  intro heq
  simp only [compatible, Bool.and_eq_true] at h
  have hdiff := h.1
  simp only [Bool.or_eq_true, List.any_eq_true, Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at hdiff
  rcases hdiff with ⟨x, ha, hb⟩ | ⟨x, hb, ha⟩
  · exact hb ((heq x).mp ha)
  · exact ha ((heq x).mpr hb)

def Realizes (edge order : List Nat) : Prop :=
  ∀ x y, before x y edge = true → before x y order = true

theorem compatible_no_common_order {a b : List Nat} (h : compatible a b = true)
    (order : List Nat) (hn : order.Nodup) : ¬ (Realizes a order ∧ Realizes b order) := by
  intro hr
  simp only [compatible, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨x, _, y, _, hx, hy⟩ := h.2
  have h1 := hr.1 x y hx
  have h2 := hr.2 y x hy
  have h3 := before_asymm hn h1
  rw [h2] at h3
  contradiction

def witness : List (List Nat) :=
  [[0,1,2,3], [5,4,3,2], [5,3,4,1], [5,2,1,3],
   [4,2,3,1], [3,5,4,0], [3,0,5,2], [2,4,5,1],
   [1,4,5,0], [1,2,0,4], [1,0,2,5], [0,3,1,4]]

theorem witness_size : witness.length = 12 := by decide

theorem witness_valid : witness.all (fun e =>
    e.length == 4 && decide e.Nodup && e.all (fun v => v < 6)) = true := by decide

theorem witness_pairwise : witness.Pairwise (fun a b => compatible a b = true) := by decide

theorem witness_no_common_order : witness.Pairwise (fun a b =>
    ∀ order : List Nat, order.Nodup → ¬ (Realizes a order ∧ Realizes b order)) := by
  exact witness_pairwise.imp (fun h order hn => compatible_no_common_order h order hn)

theorem witness_distinct_supports : witness.Pairwise (fun a b =>
    ¬ (∀ x, x ∈ a ↔ x ∈ b)) :=
  witness_pairwise.imp compatible_distinct_support

#print axioms witness_distinct_supports
#print axioms witness_size
#print axioms witness_valid
#print axioms witness_pairwise
#print axioms witness_no_common_order
end PackingWitness

namespace CliquePrune

/-- A proper coloring bounds every clique, regardless of vertex ordering.
Colors here start at zero; a C++ prefix colored 1,...,c uses this lemma
with colors decreased by one. -/
theorem clique_le_colors {α : Type} (adj : α → α → Prop)
    (clique : List α) (color : α → Nat) (k : Nat)
    (hc : clique.Pairwise adj)
    (hp : ∀ a b, adj a b → color a ≠ color b)
    (hb : ∀ v ∈ clique, color v < k) : clique.length ≤ k := by
  have hn : (clique.map color).Nodup := hc.map color hp
  have hs : clique.map color ⊆ List.range k := by
    intro x hx
    obtain ⟨v, hv, heq⟩ := List.mem_map.mp hx
    subst x
    exact List.mem_range.mpr (hb v hv)
  simpa using hn.length_le_of_subset hs

#print axioms clique_le_colors
end CliquePrune
