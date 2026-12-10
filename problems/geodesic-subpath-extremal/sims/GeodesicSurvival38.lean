import Std

namespace GeodesicReview38

variable {V : Type}


-- A path is a nonempty simple vertex sequence whose vertices lie in S.
def Consecutive (E : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => E x y ∧ Consecutive E (y :: xs)

def Path (S : V → Prop) (E : V → V → Prop) (p : List V) : Prop :=
  p ≠ [] ∧ p.Nodup ∧ (∀ v ∈ p, S v) ∧ Consecutive E p

-- Shortest simple path between its endpoints, including a singleton.
def Geo (S : V → Prop) (E : V → V → Prop) (p : List V) : Prop :=
  Path S E p ∧ ∀ t, Path S E t → t.head? = p.head? →
    t.getLast? = p.getLast? → p.length ≤ t.length

def delete (S : V → Prop) (v : V) : V → Prop := fun x => S x ∧ x ≠ v

theorem geo_mono_of_avoids (S : V → Prop) (E : V → V → Prop)
    (p : List V) (v : V) (hp : Geo S E p) (hv : v ∉ p) :
    Geo (delete S v) E p := by
  refine ⟨⟨hp.1.1, hp.1.2.1, ?_, hp.1.2.2.2⟩, ?_⟩
  · intro x hx
    exact ⟨hp.1.2.2.1 x hx, fun h => hv (h ▸ hx)⟩
  · intro t ht hh hl
    exact hp.2 t ⟨ht.1, ht.2.1, fun x hx => (ht.2.2.1 x hx).1, ht.2.2.2⟩ hh hl

theorem geo_delete_iff_of_original (S : V → Prop) (E : V → V → Prop)
    (p : List V) (v : V) (hp : Geo S E p) :
    Geo (delete S v) E p ↔ v ∉ p := by
  constructor
  · intro h hv
    exact (h.1.2.2.1 v hv).2 rfl
  · exact geo_mono_of_avoids S E p v hp

-- Half-square on a row predicate A with a fixed column predicate B.
def halfSquare (A B : V → Prop) (E : V → V → Prop) (x y : V) : Prop :=
  A x ∧ A y ∧ x ≠ y ∧ ∃ c, B c ∧ E x c ∧ E y c

theorem halfSquare_delete_rows (A B : V → Prop) (E : V → V → Prop)
    (v x y : V) :
    halfSquare (delete A v) B E x y ↔
    halfSquare A B E x y ∧ x ≠ v ∧ y ≠ v := by
  simp only [halfSquare, delete]
  constructor
  · rintro ⟨⟨hx,hxv⟩,⟨hy,hyv⟩,hxy,hc⟩
    exact ⟨⟨hx,hy,hxy,hc⟩,hxv,hyv⟩
  · rintro ⟨⟨hx,hy,hxy,hc⟩,hxv,hyv⟩
    exact ⟨⟨hx,hxv⟩,⟨hy,hyv⟩,hxy,hc⟩

variable [DecidableEq V]

-- If row trace p has distinct vertices in distinct ambient rows xs,
-- exactly |xs|-|p| distinct row deletions retain it.
theorem surviving_rows (xs p : List V) (hx : xs.Nodup) (hp : p.Nodup)
    (hsub : p ⊆ xs) :
    xs.countP (fun x => decide (x ∉ p)) = xs.length - p.length := by
  let f := xs.filter (fun x => decide (x ∈ p))
  have hf : f.Nodup := hx.sublist (List.filter_sublist ..)
  have hfsub : f ⊆ p := by
    intro x h
    have h' := (List.mem_filter.mp h).2
    simpa using h'
  have hpsub : p ⊆ f := by
    intro x h
    exact List.mem_filter.mpr ⟨hsub h, by simpa using h⟩
  have hlen : f.length = p.length := Nat.le_antisymm
    (hf.length_le_of_subset hfsub) (hp.length_le_of_subset hpsub)
  have hcount : xs.countP (fun x => decide (x ∈ p)) = p.length := by
    rw [List.countP_eq_length_filter]
    exact hlen
  have h := List.length_eq_countP_add_countP (fun x => decide (x ∈ p)) (l := xs)
  rw [hcount] at h
  have heq : xs.countP (fun a => ¬ decide (a ∈ p)) = xs.countP (fun a => decide (a ∉ p)) := by
    apply List.countP_congr
    intro x hx
    simp
  rw [heq] at h
  omega

-- All weights are natural numbers after common-denominator scaling.
def score (p : List (List V)) (w : List V → Nat) : Nat := (p.map w).sum

def kept (v : V) (p : List (List V)) : List (List V) :=
  p.filter (fun q => decide (v ∉ q))

theorem score_kept_cons (v : V) (p : List V) (ps : List (List V))
    (w : List V → Nat) :
    score (kept v (p::ps)) w =
      (if decide (v ∉ p) then w p else 0) + score (kept v ps) w := by
  by_cases h : v ∈ p <;> simp [score, kept, h]

theorem sum_indicator (xs p : List V) (a : Nat) :
    (xs.map (fun v => if decide (v ∉ p) then a else 0)).sum =
      xs.countP (fun v => decide (v ∉ p)) * a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp at ih
    by_cases h : x ∈ p
    · simp [h, ih]
    · simp [h, ih, Nat.add_mul, Nat.add_comm]

omit [DecidableEq V] in
theorem sum_map_add_nat (xs : List V) (f g : V → Nat) :
    (xs.map (fun v => f v + g v)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc, Nat.add_left_comm]

theorem weighted_survivors (xs : List V) (ps : List (List V)) (w : List V → Nat) :
    (xs.map (fun v => score (kept v ps) w)).sum =
    (ps.map (fun p => xs.countP (fun v => decide (v ∉ p)) * w p)).sum := by
  induction ps with
  | nil =>
    induction xs with
    | nil => simp [score, kept]
    | cons x xs ih => simp [score, kept] at *; exact ih
  | cons p ps ih =>
    simp only [score_kept_cons, List.map_cons, List.sum_cons]
    rw [sum_map_add_nat, sum_indicator, ih]

-- The exact graph survival theorem handles all graph validity;
-- this theorem handles actual trace membership and integer weights.
theorem weighted_row_averaging_exact (xs : List V) (ps : List (List V))
    (before after : List V → Nat) (hx : xs.Nodup)
    (hpath : ∀ p ∈ ps, p.Nodup ∧ p ⊆ xs)
    (hweight : ∀ p ∈ ps, (xs.length - p.length) * after p = xs.length * before p) :
    (xs.map (fun v => score (kept v ps) after)).sum = xs.length * score ps before := by
  rw [weighted_survivors]
  induction ps with
  | nil => simp [score]
  | cons p ps ih =>
    have hp := hpath p (by simp)
    have hw := hweight p (by simp)
    have ht : ∀ q ∈ ps, q.Nodup ∧ q ⊆ xs := fun q h => hpath q (by simp [h])
    have hwt : ∀ q ∈ ps, (xs.length-q.length)*after q=xs.length*before q :=
      fun q h => hweight q (by simp [h])
    simp only [List.map_cons, List.sum_cons, score, Nat.mul_add] at *
    rw [surviving_rows xs p hx hp.1 hp.2, hw, ih ht hwt]

#print axioms geo_mono_of_avoids
#print axioms geo_delete_iff_of_original
#print axioms halfSquare_delete_rows
#print axioms surviving_rows
#print axioms weighted_survivors
#print axioms weighted_row_averaging_exact
end GeodesicReview38
