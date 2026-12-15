import Std

-- CI replay marker: the branch workflow kernel-checks this exact revision.
/-!
Finite cut-exchange certificate and q=4 arithmetic.
This module checks the exchange-set cardinality, 2-domination certificate,
and arithmetic consequences used in the accompanying research note.
The graph-theoretic maximum-cut argument is proved in that note, not here.
-/
namespace Exchange117
def vertices (n : Nat) := List.finRange n
def count {n : Nat} (P : Fin n → Bool) : Nat := List.countP P (vertices n)
def adjCount {n : Nat} (adj : Fin n → Fin n → Bool)
    (D : Fin n → Bool) (v : Fin n) : Nat :=
  count (fun w => D w && adj v w)
def twoDom {n : Nat} (adj : Fin n → Fin n → Bool)
    (D : Fin n → Bool) : Prop :=
  ∀ v, D v = false → 2 ≤ adjCount adj D v
def exchanged {n : Nat} (A U S : Fin n → Bool) (v : Fin n) : Bool :=
  (A v && Bool.not (U v)) || S v

theorem count_or_disjoint {α : Type} (l : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = false) :
    List.countP (fun x => p x || q x) l =
      List.countP p l + List.countP q l := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      rw [List.countP_cons, List.countP_cons, List.countP_cons, ih]
      by_cases hp : p x = true
      · have hq : q x = false := h x hp
        simp [hp, hq]
        omega
      · by_cases hq : q x = true <;> simp [hp, hq] <;> omega

theorem count_mono {α : Type} (l : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = true) :
    List.countP p l ≤ List.countP q l := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      rw [List.countP_cons, List.countP_cons]
      have hterm : (if p x = true then 1 else 0 : Nat) ≤
          (if q x = true then 1 else 0 : Nat) := by
        by_cases hp : p x = true
        · have hq := h x hp
          simp [hp, hq]
        · by_cases hq : q x = true <;> simp [hp, hq]
      omega

theorem count_exchange {n : Nat} (A U S : Fin n → Bool)
    (hUA : ∀ x, U x = true → A x = true)
    (hSA : ∀ x, S x = true → A x = false) :
    count (exchanged A U S) = count A - count U + count S := by
  have h1 : count A =
      count (fun x => A x && Bool.not (U x)) + count U := by
    have hor := count_or_disjoint (vertices n)
      (fun x => A x && Bool.not (U x)) U
      (by intro x hp
          have hp' : A x = true ∧ Bool.not (U x) = true := by
            simpa only [Bool.and_eq_true] using hp
          have hnot : Bool.not (U x) = true := hp'.2
          simpa using hnot)
    have heq : (fun x => A x) =
        fun x => (A x && Bool.not (U x)) || U x := by
      funext x
      cases ha : A x <;> cases hu : U x <;> simp_all
    change List.countP (fun x => A x) (vertices n) =
      List.countP (fun x => A x && Bool.not (U x)) (vertices n) +
        List.countP U (vertices n)
    rw [heq]
    exact hor
  have h2 : count (exchanged A U S) =
      count (fun x => A x && Bool.not (U x)) + count S := by
    unfold exchanged
    exact count_or_disjoint (vertices n)
      (fun x => A x && Bool.not (U x)) S
      (by intro x hp
          have hp' : A x = true ∧ Bool.not (U x) = true := by
            simpa only [Bool.and_eq_true] using hp
          have hAx : A x = true := hp'.1
          cases hs : S x <;> simp_all)
  rw [h2]
  have hminus : count (fun x => A x && Bool.not (U x)) =
      count A - count U := by omega
  rw [hminus]

theorem exchange_two_dom {n : Nat} (adj : Fin n → Fin n → Bool)
    (A U S : Fin n → Bool)
    (hU : ∀ x, U x = true →
      2 ≤ adjCount adj (exchanged A U S) x)
    (hB : ∀ x, A x = false → S x = false →
      2 ≤ adjCount adj (exchanged A U S) x) :
    twoDom adj (exchanged A U S) := by
  intro x hx
  have hcases : U x = true ∨ (A x = false ∧ S x = false) := by
    by_cases hu : U x = true
    · exact Or.inl hu
    · have hu0 : U x = false := by cases h : U x <;> simp_all
      right
      constructor
      · cases hA : A x <;> simp [exchanged, hu0, hA] at hx ⊢
      · cases hS : S x <;> simp [exchanged, hu0, hS] at hx ⊢
  rcases hcases with hu | ⟨ha, hs⟩
  · exact hU x hu
  · exact hB x ha hs

theorem exchange_size_strict {n : Nat} (A U S : Fin n → Bool)
    (hUA : ∀ x, U x = true → A x = true)
    (hSA : ∀ x, S x = true → A x = false)
    (hUS : count S < count U) :
    count (exchanged A U S) < count A := by
  have hle : count U ≤ count A := count_mono (vertices n) U A hUA
  rw [count_exchange A U S hUA hSA]
  omega

theorem even_cross_strict (d c : Nat)
    (heven : d % 2 = 0) (hmajor : 2 * c ≥ d) (hne : 2 * c ≠ d) :
    d / 2 + 1 ≤ c := by omega

theorem odd_cross_majority (d c : Nat)
    (hodd : d % 2 = 1) (hmajor : 2 * c ≥ d) :
    (d + 1) / 2 ≤ c := by omega

theorem tight_cross_is_cubic (d : Nat)
    (hd : 3 ≤ d) (hcross : 2 * 2 ≥ d)
    (heven_excluded : d % 2 = 0 → False) :
    d = 3 := by
  have hbound : d ≤ 4 := by omega
  have hcases : d = 3 ∨ d = 4 := by omega
  rcases hcases with h | h
  · exact h
  · subst d
    exact False.elim (heven_excluded (by decide))

theorem blocker_budget (M blocked high : Nat)
    (hblock : blocked ≤ 2 * M) (hhigh : high = 6 * M) :
    4 * M ≤ high - blocked := by omega

theorem one_side_blocker_budget (M left right : Nat)
    (htotal : 4 * M ≤ left + right) :
    2 * M ≤ max left right := by
  by_cases h : left ≤ right
  · rw [Nat.max_eq_right h]
    omega
  · rw [Nat.max_eq_left (Nat.le_of_not_ge h)]
    omega
theorem tight_internal_one (d c : Nat)
    (hd : 3 ≤ d) (hc : c = 2) (hcross : 2 * c ≥ d)
    (heven_excluded : d % 2 = 0 → False) :
    d - c = 1 := by
  have hd3 : d = 3 := tight_cross_is_cubic d hd (by omega) heven_excluded
  omega

theorem matching_good_edges (M badVertices goodEdges badEdges : Nat)
    (hbad : badVertices <= 2 * M)
    (hcover : badEdges <= badVertices)
    (hpartition : goodEdges + badEdges = 4 * M) :
    2 * M <= goodEdges := by omega

theorem crossing_edge_lower_bound (M edges d3 d4 highGood highOther : Nat)
    (h3 : 2 * M <= d3) (h4 : 3 * M <= d4)
    (hgood : 16 * M <= highGood) (hother : 6 * M <= highOther)
    (hsum : d3 + d4 + highGood + highOther = 2 * edges) :
    27 * M <= 2 * edges := by omega

theorem nonmatching_crossing_edge_bound (M edges : Nat)
    (hM : 1 <= M) (h : 27 * M <= 2 * edges) :
    19 * M <= 2 * (edges - 4 * M) := by omega

end Exchange117
