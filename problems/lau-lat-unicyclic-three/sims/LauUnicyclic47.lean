import Std

namespace LauUnicyclic47

/-- Sum of 0 through n-1. -/
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem perm_sum {a b : List Nat} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sorted_sum_lower (l : List Nat) (m : Nat)
    (hs : l.Pairwise (· < ·)) (hm : ∀ x ∈ l, m ≤ x) :
    m * l.length + tri l.length ≤ l.sum := by
  induction l generalizing m with
  | nil => simp [tri]
  | cons a l ih =>
    rw [List.pairwise_cons] at hs
    have ha : m ≤ a := hm a (by simp)
    have hb : ∀ x ∈ l, m+1 ≤ x := by
      intro x hx
      have := hs.1 x hx
      omega
    have hr := ih (m+1) hs.2 hb
    simp only [List.length_cons, List.sum_cons, tri, Nat.mul_succ, Nat.add_mul,
      Nat.one_mul] at hr ⊢
    omega

theorem distinct_sum_lower (l : List Nat) (hn : l.Nodup)
    (hp : ∀ x ∈ l, 1 ≤ x) :
    l.length + tri l.length ≤ l.sum := by
  let s := l.mergeSort (fun a b => decide (a ≤ b))
  have hperm : s.Perm l := List.mergeSort_perm _ _
  have hnd := hperm.nodup_iff.mpr hn
  have hle : s.Pairwise (fun a b => a ≤ b) := by
    have h := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) l
    exact h.imp (by simp)
  have hlt : s.Pairwise (· < ·) := by
    rw [List.pairwise_iff_getElem] at hle ⊢
    have hn' := List.nodup_iff_pairwise_ne.mp hnd
    rw [List.pairwise_iff_getElem] at hn'
    intro i j hi hj hij
    have h1 := hle i j hi hj hij
    have h2 := hn' i j hi hj hij
    omega
  have hpos : ∀ x ∈ s, 1 ≤ x := fun x hx => hp x (hperm.mem_iff.mp hx)
  have hh := sorted_sum_lower s 1 hlt hpos
  rw [Nat.one_mul, hperm.length_eq, perm_sum hperm] at hh
  exact hh

theorem map_nodup_of_inj {α β : Type} (f : α → β)
    (hi : ∀ i j, f i = f j → i = j) (l : List α) (h : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    constructor
    · intro ⟨b, hb, he⟩
      have := hi b a he
      subst b
      exact h.1 hb
    · exact ih h.2

theorem label_sum_11 (f : Fin 24 → Nat)
    (hi : ∀ i j, f i = f j → i = j)
    (hp : ∀ i, 1 ≤ f i)
    (l : List (Fin 24)) (h : l.Nodup) (hlen : l.length = 11) :
    66 ≤ (l.map f).sum := by
  have hn := map_nodup_of_inj f hi l h
  have hpos : ∀ x ∈ l.map f, 1 ≤ x := by
    intro x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    exact hp i
  have hr := distinct_sum_lower (l.map f) hn hpos
  rw [List.length_map, hlen] at hr
  exact hr

def A (f : Fin 24 → Nat) := f 0 + f 3 + f 5 + f 6 + f 7 + f 8
def B (f : Fin 24 → Nat) := f 1 + f 3 + f 4 + f 9 + f 10 + f 11
def C (f : Fin 24 → Nat) := f 2 + f 4 + f 5 + f 12 + f 13 + f 14

theorem pair_lower (f : Fin 24 → Nat)
    (hi : ∀ i j, f i = f j → i = j) (hp : ∀ i, 1 ≤ f i) :
    67 ≤ A f + B f ∧ 67 ≤ A f + C f ∧ 67 ≤ B f + C f := by
  have hab := label_sum_11 f hi hp [0,1,3,4,5,6,7,8,9,10,11] (by decide) rfl
  have hac := label_sum_11 f hi hp [0,2,3,4,5,6,7,8,12,13,14] (by decide) rfl
  have hbc := label_sum_11 f hi hp [1,2,3,4,5,9,10,11,12,13,14] (by decide) rfl
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hab hac hbc
  have h3 := hp 3
  have h4 := hp 4
  have h5 := hp 5
  unfold A B C
  omega

/-- Exact incidence index lists. Leaf colors must equal one of the other
    two triangle weights if a proper labeling uses exactly three weights. -/
def LeafCondition (f : Fin 24 → Nat) : Prop :=
  (∀ j : Fin 3, f ⟨6+j.val, by omega⟩ + f ⟨15+j.val, by omega⟩ = B f ∨
    f ⟨6+j.val, by omega⟩ + f ⟨15+j.val, by omega⟩ = C f) ∧
  (∀ j : Fin 3, f ⟨9+j.val, by omega⟩ + f ⟨18+j.val, by omega⟩ = A f ∨
    f ⟨9+j.val, by omega⟩ + f ⟨18+j.val, by omega⟩ = C f) ∧
  (∀ j : Fin 3, f ⟨12+j.val, by omega⟩ + f ⟨21+j.val, by omega⟩ = A f ∨
    f ⟨12+j.val, by omega⟩ + f ⟨21+j.val, by omega⟩ = B f)

/-- No positive injective labeling into [1,24] can satisfy the exact
    three-weight condition on the triangle with three leaves at every hub. -/
theorem no_three_weights (f : Fin 24 → Nat)
    (hi : ∀ i j, f i = f j → i = j)
    (hp : ∀ i, 1 ≤ f i) (hu : ∀ i, f i ≤ 24)
    (hl : LeafCondition f) : False := by
  obtain ⟨hab,hac,hbc⟩ := pair_lower f hi hp
  obtain ⟨la,lb,lc⟩ := hl
  have la0 := la 0; have la1 := la 1; have la2 := la 2
  have lb0 := lb 0; have lb1 := lb 1; have lb2 := lb 2
  have lc0 := lc 0; have lc1 := lc 1; have lc2 := lc 2
  change f 6 + f 15 = B f ∨ f 6 + f 15 = C f at la0
  change f 7 + f 16 = B f ∨ f 7 + f 16 = C f at la1
  change f 8 + f 17 = B f ∨ f 8 + f 17 = C f at la2
  change f 9 + f 18 = A f ∨ f 9 + f 18 = C f at lb0
  change f 10 + f 19 = A f ∨ f 10 + f 19 = C f at lb1
  change f 11 + f 20 = A f ∨ f 11 + f 20 = C f at lb2
  change f 12 + f 21 = A f ∨ f 12 + f 21 = B f at lc0
  change f 13 + f 22 = A f ∨ f 13 + f 22 = B f at lc1
  change f 14 + f 23 = A f ∨ f 14 + f 23 = B f at lc2
  have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
  have h3 := hp 3; have h4 := hp 4; have h5 := hp 5
  have hA : 6 ≤ f 0 + f 3 + f 5 := by
    have x := distinct_sum_lower [f 0, f 3, f 5]
      (map_nodup_of_inj f hi ([0,3,5] : List (Fin 24)) (by decide)) (by
        simp; omega)
    simpa [tri, Nat.add_assoc] using x
  have hB : 6 ≤ f 1 + f 3 + f 4 := by
    have x := distinct_sum_lower [f 1, f 3, f 4]
      (map_nodup_of_inj f hi ([1,3,4] : List (Fin 24)) (by decide)) (by
        simp; omega)
    simpa [tri, Nat.add_assoc] using x
  have hC : 6 ≤ f 2 + f 4 + f 5 := by
    have x := distinct_sum_lower [f 2, f 4, f 5]
      (map_nodup_of_inj f hi ([2,4,5] : List (Fin 24)) (by decide)) (by
        simp; omega)
    simpa [tri, Nat.add_assoc] using x
  have u15 := hu 15; have u16 := hu 16; have u17 := hu 17
  have u18 := hu 18; have u19 := hu 19; have u20 := hu 20
  have u21 := hu 21; have u22 := hu 22; have u23 := hu 23
  -- First choose the two smallest triangle weights; use only their
  -- pair lower bound and the three leaves at the smallest hub.
  by_cases hAB : A f ≤ B f
  · by_cases hAC : A f ≤ C f
    · by_cases hBC : B f ≤ C f
      · have d0 : B f ≤ f 6 + f 15 := by omega
        have d1 : B f ≤ f 7 + f 16 := by omega
        have d2 : B f ≤ f 8 + f 17 := by omega
        unfold A B C at *; omega
      · have d0 : C f ≤ f 6 + f 15 := by omega
        have d1 : C f ≤ f 7 + f 16 := by omega
        have d2 : C f ≤ f 8 + f 17 := by omega
        unfold A B C at *; omega
    · have d0 : A f ≤ f 12 + f 21 := by omega
      have d1 : A f ≤ f 13 + f 22 := by omega
      have d2 : A f ≤ f 14 + f 23 := by omega
      unfold A B C at *; omega
  · by_cases hBC : B f ≤ C f
    · by_cases hAC : A f ≤ C f
      · have d0 : A f ≤ f 9 + f 18 := by omega
        have d1 : A f ≤ f 10 + f 19 := by omega
        have d2 : A f ≤ f 11 + f 20 := by omega
        unfold A B C at *; omega
      · have d0 : C f ≤ f 9 + f 18 := by omega
        have d1 : C f ≤ f 10 + f 19 := by omega
        have d2 : C f ≤ f 11 + f 20 := by omega
        unfold A B C at *; omega
    · have d0 : B f ≤ f 12 + f 21 := by omega
      have d1 : B f ≤ f 13 + f 22 := by omega
      have d2 : B f ≤ f 14 + f 23 := by omega
      unfold A B C at *; omega

#print axioms distinct_sum_lower
#print axioms label_sum_11
#print axioms pair_lower
#print axioms no_three_weights

end LauUnicyclic47
