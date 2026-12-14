import Std

namespace PrefixQuantile30

def countWhere {α : Type} (xs : List α) (p : α → Bool) : Nat :=
  (xs.filter p).length

theorem count_mono {α : Type} (xs : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = true) :
    countWhere xs p ≤ countWhere xs q := by
  induction xs with
  | nil => simp [countWhere]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;>
      simp [countWhere, List.filter, hp, hq] at ih ⊢
    · exact ih
    · omega
    · have hbad := h x hp
      simp [hq] at hbad
    · omega

def hit (n : Nat) (u : Nat → Nat) (p : Nat → Nat) : Bool :=
  (List.range (n+1)).any (fun t => decide (u t ≤ p t))

theorem hit_antitone (n : Nat) (v u p : Nat → Nat)
    (h : ∀ t, t ≤ n → v t ≤ u t) (hh : hit n u p = true) :
    hit n v p = true := by
  simp [hit, List.any_eq_true] at hh ⊢
  obtain ⟨t, ht, hu⟩ := hh
  exact ⟨t, ht, Nat.le_trans (h t (by omega)) hu⟩

def lower (t u : Nat) (p : Nat → Nat) : Bool :=
  decide (t < 2*u + p t)

theorem lower_mono (t a b : Nat) (p : Nat → Nat)
    (h : a ≤ b) (ha : lower t a p = true) : lower t b p = true := by
  simp [lower] at ha ⊢
  omega

-- A hypothetical high family is encoded by a Boolean predicate on an
-- enumeration of its ambient paths. The enumeration need not be duplicate-free
-- for this inequality; for actual cardinalities one uses each path once.
theorem quantile_cut (xs : List (Nat → Nat)) (H : (Nat → Nat) → Bool)
    (n t a K : Nat) (u v : Nat → Nat)
    (hv : ∀ s, s ≤ n → v s ≤ u s)
    (hK : K ≤ countWhere xs H)
    (hHit : ∀ p, H p = true → hit n u p = true)
    (hLower : ∀ p, H p = true → lower t (u t) p = true)
    (hBad : countWhere xs (fun p => hit n v p && lower t a p) < K) :
    a < u t := by
  by_cases h : a < u t
  · exact h
  have hle : u t ≤ a := by omega
  have hcount : countWhere xs H ≤ countWhere xs (fun p => hit n v p && lower t a p) :=
    count_mono _ _ _ (fun p hp => by
      simp only [Bool.and_eq_true]
      exact ⟨hit_antitone n v u p hv (hHit p hp), lower_mono t (u t) a p hle (hLower p hp)⟩)
  omega

theorem envelope_excludes (xs : List (Nat → Nat)) (H : (Nat → Nat) → Bool)
    (n K : Nat) (u v : Nat → Nat)
    (hv : ∀ s, s ≤ n → v s ≤ u s)
    (hK : K ≤ countWhere xs H)
    (hHit : ∀ p, H p = true → hit n u p = true)
    (hBad : countWhere xs (hit n v) < K) : False := by
  have hcount : countWhere xs H ≤ countWhere xs (hit n v) :=
    count_mono _ _ _ (fun p hp => hit_antitone n v u p hv (hHit p hp))
  omega

-- A triple deletion always contributes at most floor(j/3) selected maxima
-- to a prefix with j deleted vertices. These lemmas implement the arithmetic
-- implication for the relaxed prefix envelopes, using integer arithmetic.
theorem projection_excess (s j k m : Int) (hm : 3*m ≤ j)
    (h : s+j < 3*(k+m)) : s < 3*k := by omega

theorem projection_lower (s j k m u : Int) (hm : 3*m ≤ j)
    (h : s+j < 2*u+k+m) : s+j < 2*u+k+j/3 := by omega

theorem projection_hit (j k m u : Int) (hm : 3*m ≤ j)
    (h : u ≤ k+m) : u-j/3 ≤ k := by omega

#print axioms count_mono
#print axioms hit_antitone
#print axioms lower_mono
#print axioms quantile_cut
#print axioms envelope_excludes
#print axioms projection_excess
#print axioms projection_lower
#print axioms projection_hit
end PrefixQuantile30
