import Std

namespace BearingSeparator47

-- At a middle connector vertex the possible internal-endpoint depths
-- are strictly below the possible external-endpoint depths.
theorem central_depth_gap (d k i e : Nat)
    (hd : 3 ≤ d) (hk : k = d / 2)
    (hi : i ≤ k - 1 ∨ i ≤ d - k - 1)
    (he : k + 1 ≤ e) : i < e := by omega

theorem internal_cut (d k : Nat) (hd : 3 ≤ d) (hk : k = d / 2) :
    1 ≤ k ∧ k + 1 < d ∧ k < d ∧ 1 + (d - k - 1) < d := by omega

-- Unique orientation of a long segment: the root projects into its
-- near extension, whose length is less than the separator length.
theorem projection_orientation (d e i : Nat) (he : e < d) (hi : i ≤ e) :
    i < d ∧ d ≤ d + e - i ∧ d + e < 2*d := by omega

-- The original order bound implies the new compatible-arm bound
-- using the port as an internal branch of the augmented side.
theorem order_implies_arm (s t d a b : Nat)
    (hs : 3 ≤ s) (ht : 3 ≤ t) (ha : a ≤ s-2) (hb : b ≤ t-2)
    (hd : s+t-2 ≤ d) : 1+a+b < d := by omega

-- A concentrated side can contribute at most m-1 active cards;
-- one cycle-root marker plus another nontrivial side exceeds this.
theorem active_concentration (m a b c : Nat)
    (_hm : 3 ≤ m) (ha : a = m-1) (hb : 2 ≤ b) (hc : c ≤ m-1) :
    c < a+b := by omega

-- Noninteracting local modifications add at the level of ANY card-count
-- indicator, even if different local configurations yield equal card types.
theorem count_switch {α : Type} [DecidableEq α]
    (base one two both z : α) (h : both = one ∧ two = base ∨ both = two ∧ one = base) :
    (if both = z then 1 else 0 : Nat) + (if base = z then 1 else 0) =
    (if one = z then 1 else 0) + (if two = z then 1 else 0) := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · subst both; subst two; rfl
  · subst both; subst one; omega

-- Sum the literal per-root switch, with no injectivity assumption.
theorem list_switch {α : Type} [DecidableEq α]
    (rows : List (α × α × α × α)) (z : α)
    (h : ∀ r ∈ rows, r.2.2.2 = r.2.1 ∧ r.2.2.1 = r.1 ∨
        r.2.2.2 = r.2.2.1 ∧ r.2.1 = r.1) :
    (rows.map (fun r => (if r.2.2.2 = z then 1 else 0 : Nat))).sum +
      (rows.map (fun r => (if r.1 = z then 1 else 0 : Nat))).sum =
    (rows.map (fun r => (if r.2.1 = z then 1 else 0 : Nat))).sum +
      (rows.map (fun r => (if r.2.2.1 = z then 1 else 0 : Nat))).sum := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have hr := count_switch r.1 r.2.1 r.2.2.1 r.2.2.2 z (h r (by simp))
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- The midpoint tie in a theta with two odd longer paths cannot be
-- beaten by crossing the shortest path (of positive length).
theorem theta_odd_midpoint (a b c : Nat) (ha : 1 ≤ a) :
    b+(c+1) = (b+1)+c ∧ b+a+c ≥ b+(c+1) := by omega

#print axioms central_depth_gap
#print axioms internal_cut
#print axioms projection_orientation
#print axioms order_implies_arm
#print axioms active_concentration
#print axioms count_switch
#print axioms list_switch
#print axioms theta_odd_midpoint

end BearingSeparator47
