import Std

namespace SplitNG53

def count {n : Nat} (s : Fin n → Bool) : Nat := (List.finRange n).countP s

def V (m k : Nat) := Sum (Fin m) (Fin k)

def adj {m k : Nat} (A : Fin m → Fin k → Bool) : V m k → V m k → Bool
  | .inl _, .inl _ => false
  | .inl i, .inr j => A i j
  | .inr j, .inl i => A i j
  | .inr j, .inr l => decide (j ≠ l)

abbrev Color := Fin 3

def valid {m k : Nat} (A : Fin m → Fin k → Bool) (c : V m k → Color) : Prop :=
  (∃ x, c x = 1) ∧ (∃ x, c x = 2) ∧
  ∀ x, c x = 0 →
    (∃ y, c y = 1 ∧ adj A x y = true) ∧
    (∃ y, c y = 2 ∧ adj A x y = true)

def cost {m k : Nat} (c : V m k → Color) : Nat :=
  count (fun i : Fin m => decide (c (.inl i) ≠ 0)) +
  count (fun j : Fin k => decide (c (.inr j) ≠ 0))

def high {m k : Nat} (A : Fin m → Fin k → Bool) (a : Nat) : Prop :=
  ∀ c, valid A c → a ≤ cost c

def disjoint {n : Nat} (R B : Fin n → Bool) : Prop :=
  ∀ j, R j = true → B j = false

def seedColor {m k : Nat} (R B : Fin k → Bool) (W : Fin m → Bool) : V m k → Color
  | .inl i => if W i then 0 else 1
  | .inr j => if R j then 1 else if B j then 2 else 0

private theorem countP_not_add {α : Type} (l : List α) (f : α → Bool) :
    l.countP (fun x => !f x) + l.countP f = l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    cases h : f x <;> simp [h] at * <;> omega

private theorem countP_or_add {α : Type} (l : List α) (R B : α → Bool)
    (h : ∀ j, R j = true → B j = false) :
    l.countP (fun j => R j || B j) = l.countP R + l.countP B := by
  induction l with
  | nil => simp
  | cons x l ih =>
    cases hr : R x <;> cases hb : B x
    · simp [hr, hb, ih]
    · simp [hr, hb, ih]; omega
    · simp [hr, hb, ih]; omega
    · have hbad := h x hr
      rw [hb] at hbad
      contradiction

 theorem seed_valid {m k : Nat} (A : Fin m → Fin k → Bool)
    (R B : Fin k → Bool) (W : Fin m → Bool)
    (hd : disjoint R B) (hr : ∃ j, R j = true) (hb : ∃ j, B j = true)
    (hs : ∀ i, W i = true →
      (∃ j, R j = true ∧ A i j = true) ∧
      (∃ j, B j = true ∧ A i j = true)) :
    valid A (seedColor R B W) := by
  have br : ∀ j, B j = true → R j = false := by
    intro j h
    cases e : R j
    · rfl
    · have f := hd j e
      simp_all
  obtain ⟨r, hr⟩ := hr
  obtain ⟨b, hb⟩ := hb
  refine ⟨⟨.inr r, by simp [seedColor, hr]⟩, ⟨.inr b, by simp [seedColor, br b hb, hb]⟩, ?_⟩
  intro x hx
  cases x with
  | inl i =>
    have hw : W i = true := by
      cases e : W i <;> simp [seedColor, e] at hx ⊢
    obtain ⟨⟨j, hj, ha⟩, ⟨l, hl, hc⟩⟩ := hs i hw
    exact ⟨⟨.inr j, by simp [seedColor, hj], ha⟩,
           ⟨.inr l, by simp [seedColor, br l hl, hl], hc⟩⟩
  | inr j =>
    have hR : R j = false := by cases e : R j <;> simp [seedColor, e] at hx ⊢
    have hB : B j = false := by cases e : B j <;> simp [seedColor, hR, e] at hx ⊢
    have hneR : j ≠ r := by intro e; subst j; simp_all
    have hneB : j ≠ b := by intro e; subst j; simp_all
    exact ⟨⟨.inr r, by simp [seedColor, hr], by simp [adj, hneR]⟩,
           ⟨.inr b, by simp [seedColor, br b hb, hb], by simp [adj, hneB]⟩⟩

 theorem seed_cost {m k : Nat} (R B : Fin k → Bool) (W : Fin m → Bool)
    (hd : disjoint R B) : cost (seedColor R B W) + count W = m + count R + count B := by
  have hw : (fun i : Fin m => decide (seedColor R B W (.inl i) ≠ 0)) = (fun i => !W i) := by
    funext i; cases e : W i <;> simp [seedColor, e]
  have hs : (fun j : Fin k => decide (seedColor R B W (.inr j) ≠ 0)) = (fun j => R j || B j) := by
    funext j; cases e : R j <;> cases f : B j <;> simp [seedColor, e, f]
  have h1 := countP_not_add (List.finRange m) W
  have h2 := countP_or_add (List.finRange k) R B hd
  simp [List.length_finRange] at h1
  unfold cost count
  rw [hw, hs, h2]
  omega

 theorem seed_bound {m k a : Nat} (A : Fin m → Fin k → Bool)
    (R B : Fin k → Bool) (W : Fin m → Bool) (H : high A a)
    (hd : disjoint R B) (hr : ∃ j, R j = true) (hb : ∃ j, B j = true)
    (hs : ∀ i, W i = true →
      (∃ j, R j = true ∧ A i j = true) ∧
      (∃ j, B j = true ∧ A i j = true)) :
    a + count W ≤ m + count R + count B := by
  have v := seed_valid A R B W hd hr hb hs
  have b := H _ v
  have c := seed_cost R B W hd
  omega

def flip {m k : Nat} (A : Fin m → Fin k → Bool) : Fin k → Fin m → Bool := fun j i => !A i j

def swap {m k : Nat} : V m k → V k m
  | .inl i => .inr i
  | .inr j => .inl j

 theorem flip_adj {m k : Nat} (A : Fin m → Fin k → Bool) (x y : V m k) (h : x ≠ y) :
    adj (flip A) (swap x) (swap y) = !adj A x y := by
  cases x <;> cases y <;> simp_all [adj, flip, swap, V]

 theorem seed_clause {m k a : Nat} (A : Fin m → Fin k → Bool)
    (R B : Fin k → Bool) (W : Fin m → Bool) (H : high A a)
    (hd : disjoint R B) (hr : ∃ j, R j = true) (hb : ∃ j, B j = true)
    (ht : m + count R + count B < a + count W) :
    ∃ i, W i = true ∧ ((∀ j, R j = true → A i j = false) ∨ (∀ j, B j = true → A i j = false)) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hs : ∀ i, W i = true →
      (∃ j, R j = true ∧ A i j = true) ∧
      (∃ j, B j = true ∧ A i j = true) := by
    intro i hi
    constructor
    · apply Classical.byContradiction
      intro hno
      apply hn
      refine ⟨i, hi, Or.inl ?_⟩
      intro j hj
      cases ha : A i j
      · rfl
      · exact (hno ⟨j, hj, ha⟩).elim
    · apply Classical.byContradiction
      intro hno
      apply hn
      refine ⟨i, hi, Or.inr ?_⟩
      intro j hj
      cases ha : A i j
      · rfl
      · exact (hno ⟨j, hj, ha⟩).elim
  have q := seed_bound A R B W H hd hr hb hs
  omega

#print axioms seed_valid
#print axioms seed_cost
#print axioms seed_bound
#print axioms seed_clause
#print axioms flip_adj
end SplitNG53
