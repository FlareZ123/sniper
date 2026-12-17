import Std

/-!
A compact kernel-checked certificate for path-augmenting cut exchanges.
The graph-specific path motif is checked by the companion exact Python
search; this file proves that any strict exchange preserves 2-domination
and improves the cut-side 2-dominating set whenever |U|>|S|.
-/
namespace LocalExchange61

def vertices (n : Nat) := List.finRange n
def count {n : Nat} (P : Fin n → Bool) : Nat := List.countP P (vertices n)
def exchanged {n : Nat} (A U S : Fin n → Bool) (x : Fin n) : Bool :=
  (A x && Bool.not (U x)) || S x

def adjCount {n : Nat} (adj : Fin n → Fin n → Bool)
    (D : Fin n → Bool) (v : Fin n) : Nat :=
  count (fun w => D w && adj v w)
def twoDom {n : Nat} (adj : Fin n → Fin n → Bool)
    (D : Fin n → Bool) : Prop :=
  ∀ v, D v = false → 2 ≤ adjCount adj D v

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
  have h1 : count A = count (fun x => A x && Bool.not (U x)) + count U := by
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

theorem strict_exchange_certificate {n : Nat}
    (adj : Fin n → Fin n → Bool) (A U S : Fin n → Bool)
    (hUA : ∀ x, U x = true → A x = true)
    (hSA : ∀ x, S x = true → A x = false)
    (hSize : count S < count U)
    (hU : ∀ x, U x = true →
      2 ≤ adjCount adj (exchanged A U S) x)
    (hB : ∀ x, A x = false → S x = false →
      2 ≤ adjCount adj (exchanged A U S) x) :
    twoDom adj (exchanged A U S) ∧
      count (exchanged A U S) < count A := by
  constructor
  · exact exchange_two_dom adj A U S hU hB
  · have hle : count U ≤ count A := count_mono (vertices n) U A hUA
    rw [count_exchange A U S hUA hSA]
    omega

theorem one_vertex_exchange_certificate {n : Nat}
    (adj : Fin n → Fin n → Bool) (A U S : Fin n → Bool)
    (hUA : ∀ x, U x = true → A x = true)
    (hSA : ∀ x, S x = true → A x = false)
    (hSize : count U = count S + 1)
    (hU : ∀ x, U x = true →
      2 ≤ adjCount adj (exchanged A U S) x)
    (hB : ∀ x, A x = false → S x = false →
      2 ≤ adjCount adj (exchanged A U S) x) :
    twoDom adj (exchanged A U S) ∧
      count (exchanged A U S) + 1 = count A := by
  constructor
  · exact exchange_two_dom adj A U S hU hB
  · have hle : count U ≤ count A := count_mono (vertices n) U A hUA
    rw [count_exchange A U S hUA hSA]
    omega

theorem three_for_two_certificate {n : Nat}
    (adj : Fin n → Fin n → Bool) (A U S : Fin n → Bool)
    (hUA : ∀ x, U x = true → A x = true)
    (hSA : ∀ x, S x = true → A x = false)
    (hUcount : count U = 3) (hScount : count S = 2)
    (hU : ∀ x, U x = true →
      2 ≤ adjCount adj (exchanged A U S) x)
    (hB : ∀ x, A x = false → S x = false →
      2 ≤ adjCount adj (exchanged A U S) x) :
    twoDom adj (exchanged A U S) ∧
      count (exchanged A U S) + 1 = count A := by
  apply one_vertex_exchange_certificate adj A U S hUA hSA
  · omega
  · exact hU
  · exact hB

end LocalExchange61
