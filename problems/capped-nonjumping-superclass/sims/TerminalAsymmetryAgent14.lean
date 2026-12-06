import Std

namespace TerminalAsymmetryAgent14

-- Affine support functions over rationals. Scaling permits any finite rational
-- point and query coordinates; the manuscript treats real coordinates by the
-- identical algebra. No probability or asymptotic statement is formalized here.

def value (s c a : Rat) : Rat := s*a+c

theorem maximizing_slopes_monotone
    (a b s t c d : Rat) (hab : a < b)
    (ha : value t d a ≤ value s c a)
    (hb : value s c b ≤ value t d b) : s ≤ t := by
  unfold value at *
  by_cases hn : s ≤ t
  · exact hn
  · have hst : 0 < s-t := by grind
    have hba : 0 < b-a := by grind
    have hp := Rat.mul_pos hst hba
    grind

theorem bracket_left
    (a w s c u e f δ : Rat)
    (hnear : f-δ ≤ value s c a)
    (hmax : value u e a ≤ f)
    (hleft : value s c (a-w) ≤ value u e (a-w)) :
    (u-s)*w ≤ δ := by
  unfold value at *
  grind

theorem bracket_right
    (a w s c u e f δ : Rat)
    (hnear : f-δ ≤ value s c a)
    (hmax : value u e a ≤ f)
    (hright : value s c (a+w) ≤ value u e (a+w)) :
    (s-u)*w ≤ δ := by
  unfold value at *
  grind

theorem bracketing_slope_gap
    (lo hi left right w δ ε : Rat)
    (hw : 0 < w) (hgap : ε ≤ hi-lo)
    (hscale : ε*w = 4*δ)
    (hl : (left-lo)*w ≤ δ)
    (hr : (hi-right)*w ≤ δ) : ε/2 ≤ right-left := by
  have hmw : ε*w ≤ (hi-lo)*w := Rat.mul_le_mul_of_nonneg_right hgap (by grind)
  have hh : ε*w ≤ 2*((right-left)*w) := by grind
  have hh2 : ε*w ≤ (2*(right-left))*w := by grind
  have hh3 : ε ≤ 2*(right-left) := Rat.le_of_mul_le_mul_right hh2 hw
  grind

-- An ordered family of disjoint slope brackets has telescoping total width.
-- The list stores only the endpoints of brackets, not geometric objects.

def gaps : List (Rat × Rat) → Rat
  | [] => 0
  | (a,b)::xs => b-a+gaps xs

def orderedFrom (a : Rat) : List (Rat × Rat) → Prop
  | [] => True
  | (b,c)::xs => a ≤ b ∧ b ≤ c ∧ orderedFrom c xs

def within (u : Rat) (xs : List (Rat × Rat)) : Prop :=
  ∀ x ∈ xs, x.2 ≤ u

theorem telescoping_gaps (xs : List (Rat × Rat)) (a u : Rat)
    (ha : a ≤ u) (ho : orderedFrom a xs) (hu : within u xs) :
    gaps xs ≤ u-a := by
  induction xs generalizing a with
  | nil => simp [gaps]; grind
  | cons x xs ih =>
    obtain ⟨b,c⟩ := x
    change a ≤ b ∧ b ≤ c ∧ orderedFrom c xs at ho
    have hc : c ≤ u := hu (b,c) (by simp)
    have ht : within u xs := by
      intro y hy
      exact hu y (by simp [hy])
    have h := ih c hc ho.2.2 ht
    simp only [gaps]
    grind

theorem uniform_gap_lower (xs : List (Rat × Rat)) (ε : Rat)
    (h : ∀ x ∈ xs, ε ≤ x.2-x.1) :
    (xs.length : Rat)*ε ≤ gaps xs := by
  induction xs with
  | nil => simp [gaps]
  | cons x xs ih =>
    obtain ⟨a,b⟩ := x
    have hab := h (a,b) (by simp)
    have ht : ∀ y ∈ xs, ε ≤ y.2-y.1 := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih ht
    simp only [List.length_cons, gaps]
    have hcast : ((xs.length+1 : Nat) : Rat) = (xs.length : Rat)+1 := by grind
    rw [hcast]
    grind

theorem bounded_bracket_count (xs : List (Rat × Rat)) (ε : Rat)
    (ho : orderedFrom (-1) xs) (hu : within 0 xs)
    (h : ∀ x ∈ xs, ε/2 ≤ x.2-x.1) :
    (xs.length : Rat)*(ε/2) ≤ 1 := by
  have hlo := uniform_gap_lower xs (ε/2) h
  have hhi := telescoping_gaps xs (-1) 0 (by decide) ho hu
  grind

-- An exact finite version of the multiscale argument. Each size interval
-- is half-open and the thresholds strictly decrease, so a rectangle chosen
-- for one scale cannot also be chosen for another.

theorem disjoint_size_bands (i j : Nat) (threshold : Nat → Rat) (size : Rat)
    (hmono : ∀ a b, a ≤ b → threshold b ≤ threshold a)
    (hij : i < j)
    (hi : threshold (i+1) ≤ size ∧ size < threshold i)
    (hj : threshold (j+1) ≤ size ∧ size < threshold j) : False := by
  have h := hmono (i+1) j (by omega)
  grind

-- The exact pigeonhole consequence, stated on lists of distinct generator
-- indices, does not assume disjoint edge coverage.

theorem too_many_distinct_generators (K : Nat) (used : List Nat)
    (hn : used.Nodup) (hbound : ∀ x ∈ used, x < K)
    (hlen : K < used.length) : False := by
  have hs : used ⊆ List.range K := by
    intro x hx
    exact List.mem_range.mpr (hbound x hx)
  have h := hn.length_le_of_subset hs
  simp at h
  omega

-- A nested-resolution partition gives each edge its unique first resolved
-- level. A positive edge cannot become unresolved in a finer face.

theorem unique_first_resolution (resolved : Nat → Bool)
    (_mono : ∀ i j, i ≤ j → resolved i = true → resolved j = true)
    (i j : Nat) (hi : resolved i = true) (hj : resolved j = true)
    (hfirsti : ∀ k, k < i → resolved k = false)
    (hfirstj : ∀ k, k < j → resolved k = false) : i = j := by
  by_cases hn : i = j
  · exact hn
  · have h : i < j ∨ j < i := by omega
    cases h with
    | inl h => have h' := hfirstj i h; simp [hi] at h'
    | inr h => have h' := hfirsti j h; simp [hj] at h'

#print axioms maximizing_slopes_monotone
#print axioms bracket_left
#print axioms bracket_right
#print axioms bracketing_slope_gap
#print axioms telescoping_gaps
#print axioms uniform_gap_lower
#print axioms bounded_bracket_count
#print axioms disjoint_size_bands
#print axioms too_many_distinct_generators
#print axioms unique_first_resolution
end TerminalAsymmetryAgent14
