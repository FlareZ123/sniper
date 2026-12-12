import Std

namespace BoundaryMinimum

theorem sum_lower (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, m ≤ x) : m * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : m ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, m ≤ y := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ]
    omega

theorem sum_equal (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, m ≤ x) (he : xs.sum = m * xs.length) :
    ∀ x ∈ xs, x = m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : m ≤ a := h a (by simp)
    have ht : ∀ y ∈ xs, m ≤ y := fun y hy => h y (by simp [hy])
    have hb := sum_lower xs m ht
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ] at he
    have hae : a = m := by omega
    have hte : xs.sum = m * xs.length := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hae
    · exact ih ht hte x hx

theorem saturated (xs : List Nat) (m mergers : Nat)
    (hm : 2 ≤ m) (hk : 0 < xs.length)
    (h : ∀ x ∈ xs, m ≤ x)
    (he : xs.sum = m + mergers)
    (hb : mergers ≤ 2 * (xs.length - 1)) :
    (m = 2 ∨ xs.length = 1) ∧
    mergers = 2 * (xs.length - 1) ∧
    (∀ x ∈ xs, x = m) := by
  have hl := sum_lower xs m h
  have hkm : m * xs.length ≤ m + 2 * (xs.length - 1) := by omega
  let u := m - 2
  let v := xs.length - 1
  have hmu : m = u + 2 := by dsimp [u]; omega
  have hkv : xs.length = v + 1 := by dsimp [v]; omega
  have hprod : u * v = 0 := by
    rw [hmu, hkv, Nat.add_mul, Nat.mul_add, Nat.mul_add] at hkm
    omega
  have hv : u = 0 ∨ v = 0 := Nat.mul_eq_zero.mp hprod
  have hcase : m = 2 ∨ xs.length = 1 := by
    rcases hv with hu | hv
    · left; omega
    · right; omega
  have hmul : m * xs.length = m + 2 * (xs.length - 1) := by
    rcases hcase with hm' | hk'
    · rw [hm', hkv, Nat.mul_add]; omega
    · rw [hk']; simp
  have hme : mergers = 2 * (xs.length - 1) := by omega
  exact ⟨hcase, hme, sum_equal xs m h (by omega)⟩

theorem select_minmax {α : Type} (states : List α) (c rank : α → Nat)
    (hne : states ≠ []) : ∃ i ∈ states,
    ∀ j ∈ states, c i ≤ c j ∧ (c i = c j → rank j ≤ rank i) := by
  induction states with
  | nil => contradiction
  | cons a rest ih =>
    by_cases h : rest = []
    · subst rest
      refine ⟨a, by simp, ?_⟩
      intro j hj
      simp at hj
      subst j
      simp
    · obtain ⟨i, hi, hgood⟩ := ih h
      by_cases hal : c a < c i ∨ (c a = c i ∧ rank i ≤ rank a)
      · refine ⟨a, by simp, ?_⟩
        intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · simp
        · have hb := hgood j hj
          rcases hal with hlt | ⟨he,hr⟩
          · constructor <;> omega
          · constructor
            · omega
            · intro hj'
              have e : c i = c j := by omega
              have hri := hb.2 e
              omega
      · refine ⟨i, by simp [hi], ?_⟩
        intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · constructor <;> omega
        · exact hgood j hj

theorem closed_has_interval {α : Type} (states : List α)
    (children : α → List α) (c rank mergers : α → Nat)
    (hne : states ≠ [])
    (hpos : ∀ i ∈ states, 0 < c i)
    (hchild : ∀ i ∈ states, 0 < (children i).length)
    (hclosed : ∀ i ∈ states, ∀ j ∈ children i, j ∈ states)
    (hcount : ∀ i ∈ states, ((children i).map c).sum = c i + mergers i)
    (hbound : ∀ i ∈ states, mergers i ≤ 2 * ((children i).length - 1))
    (hsat : ∀ i ∈ states, mergers i = 2 * ((children i).length - 1) →
       ∃ j ∈ children i, rank i < rank j) :
    ∃ i ∈ states, c i = 1 := by
  obtain ⟨i, hi, hg⟩ := select_minmax states c rank hne
  by_cases hci : c i = 1
  · exact ⟨i,hi,hci⟩
  · have hm : 2 ≤ c i := by have := hpos i hi; omega
    have hl : ∀ x ∈ (children i).map c, c i ≤ x := by
      intro x hx
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
      exact (hg j (hclosed i hi j hj)).1
    have hk : 0 < ((children i).map c).length := by simpa using hchild i hi
    have hb : mergers i ≤ 2 * (((children i).map c).length - 1) := by simpa using hbound i hi
    obtain ⟨_,hs,he⟩ := saturated ((children i).map c) (c i) (mergers i) hm hk hl (hcount i hi) hb
    obtain ⟨j,hj,hr⟩ := hsat i hi (by simpa using hs)
    have hej := he (c j) (List.mem_map.mpr ⟨j,hj,rfl⟩)
    have hbad := (hg j (hclosed i hi j hj)).2 hej.symm
    omega

end BoundaryMinimum
