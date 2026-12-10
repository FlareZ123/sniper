import Std

namespace LiteralUD26

inductive Letter where
  | a | b
  deriving DecidableEq, Repr
abbrev Word := List Letter
abbrev Factors := List Word

def marker : Word := [Letter.b]

def Legal (C : List Word) (xs : Factors) : Prop := ∀ w ∈ xs, w ∈ C

def UD (C : List Word) : Prop :=
  ∀ xs ys, Legal C xs → Legal C ys → xs.flatten = ys.flatten → xs = ys

-- A normalized factor list is nonempty and has no singleton-b factor
-- at either exterior. Interior singleton-b factors are allowed.
def Normal (xs : Factors) : Prop :=
  xs ≠ [] ∧ xs.head? ≠ some marker ∧ xs.getLast? ≠ some marker

def peel {α : Type} [DecidableEq α] (m : α) (xs : List α) : List α :=
  xs.dropWhile (fun x => decide (x = m))

def stripEnds {α : Type} [DecidableEq α] (m : α) (xs : List α) : List α :=
  (peel m (peel m xs).reverse).reverse

theorem peel_pad {α : Type} [DecidableEq α] (m : α) (xs : List α)
    (l : Nat) (hx : xs ≠ []) (hh : xs.head? ≠ some m) :
    peel m (List.replicate l m ++ xs) = xs := by
  unfold peel
  rw [List.dropWhile_append]
  simp only [List.dropWhile_replicate, decide_true, ite_true, List.isEmpty_nil]
  cases xs with
  | nil => exact False.elim (hx rfl)
  | cons x xs =>
    have h : x ≠ m := by
      intro he; subst x; exact hh rfl
    simp [h]

theorem strip_padded {α : Type} [DecidableEq α] (m : α) (xs : List α)
    (l r : Nat) (hx : xs ≠ []) (hh : xs.head? ≠ some m)
    (ht : xs.getLast? ≠ some m) :
    stripEnds m (List.replicate l m ++ xs ++ List.replicate r m) = xs := by
  unfold stripEnds
  rw [List.append_assoc]
  have he : xs ++ List.replicate r m ≠ [] := by
    intro h; exact hx (List.append_eq_nil_iff.mp h).1
  have hh' : (xs ++ List.replicate r m).head? ≠ some m := by
    cases xs with
    | nil => contradiction
    | cons x xs => simpa using hh
  rw [peel_pad m _ l he hh']
  rw [List.reverse_append, List.reverse_replicate]
  have hrev : xs.reverse ≠ [] := by simpa using hx
  have hhead : xs.reverse.head? ≠ some m := by simpa only [List.head?_reverse] using ht
  rw [peel_pad m _ r hrev hhead, List.reverse_reverse]

theorem flatten_markers (n : Nat) :
    (List.replicate n marker).flatten = List.replicate n Letter.b := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, marker]

theorem legal_padded {C : List Word} {xs : Factors} (hm : marker ∈ C)
    (h : Legal C xs) (l r : Nat) :
    Legal C (List.replicate l marker ++ xs ++ List.replicate r marker) := by
  intro w hw
  simp only [List.mem_append, List.mem_replicate] at hw
  rcases hw with (⟨_, rfl⟩ | hw) | ⟨_, rfl⟩
  · exact hm
  · exact h w hw
  · exact hm

theorem flatten_padded (xs : Factors) (l r : Nat) :
    (List.replicate l marker ++ xs ++ List.replicate r marker).flatten =
    List.replicate l Letter.b ++ xs.flatten ++ List.replicate r Letter.b := by
  simp only [List.flatten_append, flatten_markers]

-- If normalized legal factor lists have the same b-trimmed literal core,
-- pad both to the same literal word, use UD, and strip only the exterior
-- singleton-b factors. This proves the literal injectivity premise in
-- RepeatedOccupancy26 rather than assuming it.
theorem normalized_core_injective {C : List Word} (hUD : UD C)
    (hm : marker ∈ C) {xs ys : Factors} (hx : Legal C xs) (hy : Legal C ys)
    (nx : Normal xs) (ny : Normal ys)
    (core : Word) (lx rx ly ry : Nat)
    (ex : xs.flatten = List.replicate lx Letter.b ++ core ++ List.replicate rx Letter.b)
    (ey : ys.flatten = List.replicate ly Letter.b ++ core ++ List.replicate ry Letter.b) :
    xs = ys := by
  let xp := List.replicate ly marker ++ xs ++ List.replicate ry marker
  let yp := List.replicate lx marker ++ ys ++ List.replicate rx marker
  have he : xp.flatten = yp.flatten := by
    change (List.replicate ly marker ++ xs ++ List.replicate ry marker).flatten =
      (List.replicate lx marker ++ ys ++ List.replicate rx marker).flatten
    rw [flatten_padded, flatten_padded, ex, ey]
    simp only [List.append_assoc]
    rw [← List.append_assoc (List.replicate ly Letter.b) (List.replicate lx Letter.b),
        ← List.append_assoc (List.replicate lx Letter.b) (List.replicate ly Letter.b)]
    rw [List.replicate_append_replicate, List.replicate_append_replicate]
    rw [Nat.add_comm ly lx]
    rw [List.replicate_append_replicate, List.replicate_append_replicate]
    rw [Nat.add_comm rx ry]
  have hp := hUD xp yp (legal_padded hm hx ly ry) (legal_padded hm hy lx rx) he
  have hs := congrArg (stripEnds marker) hp
  simpa only [xp, yp, strip_padded marker xs ly ry nx.1 nx.2.1 nx.2.2,
    strip_padded marker ys lx rx ny.1 ny.2.1 ny.2.2] using hs

-- Every literal word admits the explicit exterior-marker decomposition.
theorem peel_decompose {α : Type} [DecidableEq α] (m : α) (xs : List α) :
    ∃ n : Nat, xs = List.replicate n m ++ peel m xs := by
  induction xs with
  | nil => exact ⟨0, rfl⟩
  | cons x xs ih =>
    by_cases h : x = m
    · subst x
      obtain ⟨n, hn⟩ := ih
      have hp : peel m (m :: xs) = peel m xs := by simp [peel]
      refine ⟨n+1, ?_⟩
      rw [hp, List.replicate_succ, List.cons_append]
      exact congrArg (List.cons m) hn
    · exact ⟨0, by simp [peel, h]⟩

theorem strip_decompose {α : Type} [DecidableEq α] (m : α) (xs : List α) :
    ∃ l r : Nat, xs = List.replicate l m ++ stripEnds m xs ++ List.replicate r m := by
  obtain ⟨l, hl⟩ := peel_decompose m xs
  obtain ⟨r, hr⟩ := peel_decompose m (peel m xs).reverse
  have hr' := congrArg List.reverse hr
  simp only [List.reverse_reverse, List.reverse_append, List.reverse_replicate] at hr'
  refine ⟨l, r, ?_⟩
  unfold stripEnds
  -- Replace only the left-hand occurrence of the original word.
  calc
    xs = List.replicate l m ++ peel m xs := hl
    _ = List.replicate l m ++ ((peel m (peel m xs).reverse).reverse ++ List.replicate r m) :=
      congrArg (List.append (List.replicate l m)) hr'
    _ = _ := by rw [List.append_assoc]

-- This version uses the actual computational strip, not a supplied decomposition.
theorem actual_trim_injective {C : List Word} (hUD : UD C) (hm : marker ∈ C)
    {xs ys : Factors} (hx : Legal C xs) (hy : Legal C ys)
    (nx : Normal xs) (ny : Normal ys)
    (he : stripEnds Letter.b xs.flatten = stripEnds Letter.b ys.flatten) : xs = ys := by
  obtain ⟨lx, rx, ex⟩ := strip_decompose Letter.b xs.flatten
  obtain ⟨ly, ry, ey⟩ := strip_decompose Letter.b ys.flatten
  rw [← he] at ey
  exact normalized_core_injective hUD hm hx hy nx ny _ lx rx ly ry ex ey

#print axioms peel_pad
#print axioms strip_padded
#print axioms normalized_core_injective
#print axioms strip_decompose
#print axioms actual_trim_injective
end LiteralUD26
