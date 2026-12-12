import Std

set_option autoImplicit false
namespace PQBiclique54

-- This is the normalized one-sided grounded-L predicate, not a surrogate.
structure Shape where
  x : Nat
  r : Nat
  h : Nat

def Forward (u v : Shape) : Prop := u.x < v.x ∧ v.x ≤ u.r ∧ u.h < v.h
def Edge (u v : Shape) : Prop := Forward u v ∨ Forward v u

theorem edge_symm (u v : Shape) : Edge u v ↔ Edge v u := by
  unfold Edge
  exact or_comm

theorem edge_irrefl (u : Shape) : ¬ Edge u u := by
  simp [Edge, Forward]

theorem eligibility_forward (u v : Shape) (a b : Nat)
    (hu : u.x ≤ a ∧ b ≤ u.r) (hv : v.x ≤ b ∧ (v.x ≤ a → a ≤ v.r))
    (h : u.x < v.x ∧ u.h < v.h) : Edge u v := by
  exact Or.inl ⟨h.1, by omega, h.2⟩

theorem eligibility_backward (u v : Shape) (a b : Nat)
    (hu : u.x ≤ a ∧ b ≤ u.r) (hv : v.x ≤ b ∧ (v.x ≤ a → a ≤ v.r))
    (h : v.x < u.x ∧ v.h < u.h) : Edge u v := by
  exact Or.inr ⟨h.1, by have hr := hv.2 (by omega); omega, h.2⟩

theorem ordered_edge (u v : Shape) (hx : u.x < v.x) (he : Edge u v) : u.h < v.h := by
  rcases he with h | h
  · exact h.2.2
  · unfold Forward at h; omega

-- Independent vertices reaching the same cut have decreasing heights.
theorem independent_reaching (u v : Shape) (hx : u.x < v.x)
    (hr : v.x ≤ u.r) (hi : ¬ Edge u v) : v.h ≤ u.h := by
  by_cases hn : v.h ≤ u.h
  · exact hn
  · exact False.elim (hi (Or.inl ⟨hx, hr, by omega⟩))

theorem cannot_straddle (u v w : Shape) (h1 : u.x < v.x) (h2 : v.x < w.x)
    (hh : w.h ≤ u.h) (e1 : Edge u v) (e2 : Edge v w) : False := by
  have p := ordered_edge u v h1 e1
  have q := ordered_edge v w h2 e2
  omega

-- Enlarged earlier-maximum independent-side rectangle against the two wings.
theorem earlier_box_pre (u v : Shape) (f a lo hi b : Nat)
    (hu : f ≤ u.x ∧ u.x ≤ a ∧ lo ≤ u.h ∧ u.h ≤ hi ∧ b ≤ u.r)
    (hv : v.x < f ∧ a ≤ v.r ∧ v.h < lo) : Edge u v := by
  exact Or.inr ⟨by omega, by omega, by omega⟩

theorem earlier_box_post (u v : Shape) (f a lo hi b : Nat)
    (hu : f ≤ u.x ∧ u.x ≤ a ∧ lo ≤ u.h ∧ u.h ≤ hi ∧ b ≤ u.r)
    (hv : a < v.x ∧ v.x ≤ b ∧ hi < v.h) : Edge u v := by
  exact Or.inl ⟨by omega, by omega, by omega⟩

-- Fixed opposite prefix box, split earlier candidates, and later threshold.
theorem split_box_left (u v : Shape) (f g a lo hi b H : Nat)
    (hu : u.x < f ∧ u.h < lo ∧ b ≤ u.r ∧ u.h ≤ H)
    (hv : f ≤ v.x ∧ v.x ≤ g ∧ lo ≤ v.h ∧ v.h ≤ hi ∧ a ≤ v.r)
    (hb : g ≤ a ∧ a ≤ b) : Edge u v := by
  exact Or.inl ⟨by omega, by omega, by omega⟩

theorem split_box_right (u v : Shape) (f g a lo hi b H : Nat)
    (hu : g < u.x ∧ u.x ≤ a ∧ hi < u.h ∧ b ≤ u.r ∧ u.h ≤ H)
    (hv : f ≤ v.x ∧ v.x ≤ g ∧ lo ≤ v.h ∧ v.h ≤ hi ∧ a ≤ v.r) : Edge u v := by
  exact Or.inr ⟨by omega, by omega, by omega⟩

theorem split_box_post (u v : Shape) (a b H : Nat)
    (hu : u.x ≤ a ∧ b ≤ u.r ∧ u.h ≤ H)
    (hv : a < v.x ∧ v.x ≤ b ∧ H < v.h) : Edge u v := by
  exact Or.inl ⟨by omega, by omega, by omega⟩

-- Two internal edges plus four cross edges are exactly the K4 obstruction.
def K4 (u v w z : Shape) : Prop :=
  Edge u v ∧ Edge u w ∧ Edge u z ∧ Edge v w ∧ Edge v z ∧ Edge w z

theorem two_internal_edges (u v w z : Shape)
    (h : ¬ K4 u v w z)
    (cross : Edge u w ∧ Edge u z ∧ Edge v w ∧ Edge v z)
    (e : Edge u v) : ¬ Edge w z := by
  intro e'
  exact h ⟨e, cross.1, cross.2.1, cross.2.2.1, cross.2.2.2, e'⟩

-- Exact bucket formulas for the capped-count rectangle DP.
theorem exact_bucket (k p p0 sv sj : Nat) (hp : p < k) (_hp0 : p0 ≤ k) (hs : sv ≤ sj) :
    min k (p0 + (sj - sv)) = p ↔
      ((p0 : Int) - (sv : Int) = (p : Int) - (sj : Int)) := by
  omega

theorem saturation_bucket (k p0 sv sj : Nat) (hs : sv ≤ sj) :
    min k (p0 + (sj - sv)) = k ↔
      ((k : Int) - (sj : Int) ≤ (p0 : Int) - (sv : Int)) := by
  omega

theorem other_side_shift (q sv sj : Nat) (hs : sv ≤ sj) :
    ((q + (sj - sv) : Nat) : Int) = (q : Int) - (sv : Int) + (sj : Int) := by
  omega

theorem cap_composition (k p gain : Nat) : min k (min k p + gain) = min k (p + gain) := by
  omega

theorem dominance (q q' gain : Nat) (h : q ≤ q') : q + gain ≤ q' + gain := by omega

theorem monotone_saturation_threshold (k s s' : Nat) (h : s ≤ s') :
    (k : Int) - (s' : Int) ≤ (k : Int) - (s : Int) := by omega

-- At the first crossing of a nondecreasing A and nonincreasing B, the
-- maximum of their pointwise minimum occurs at that crossing or its predecessor.
theorem crossing_max (A B : Nat → Nat) (n H : Nat) (_hn : H ≤ n)
    (ma : ∀ i j, i ≤ j → A i ≤ A j)
    (mb : ∀ i j, i ≤ j → B j ≤ B i)
    (before : ∀ i, i < H → A i ≤ B i)
    (after : B H ≤ A H ∨ H = n)
    (i : Nat) (hi : i ≤ n) :
    min (A i) (B i) ≤ max (min (A H) (B H)) (min (A (H-1)) (B (H-1))) := by
  by_cases h : i < H
  · have j : i ≤ H-1 := by omega
    have hb := before (H-1) (by omega)
    have hh := ma i (H-1) j
    omega
  · rcases after with hcross | hend
    · have h' : H ≤ i := by omega
      have hh := mb H i h'
      omega
    · have h' : i = H := by omega
      subst i
      omega

-- Under expiry/insertion updates, the first crossing cannot move left.
theorem crossing_not_left (A B A' B' : Nat → Nat) (H : Nat)
    (before : ∀ i, i < H → A i < B i)
    (dec : ∀ i, A' i ≤ A i) (inc : ∀ i, B i ≤ B' i)
    (i : Nat) (hi : i < H) : A' i < B' i := by
  have h := before i hi
  have hd := dec i
  have hb := inc i
  omega

#print axioms edge_symm
#print axioms edge_irrefl
#print axioms eligibility_forward
#print axioms eligibility_backward
#print axioms ordered_edge
#print axioms independent_reaching
#print axioms cannot_straddle
#print axioms earlier_box_pre
#print axioms earlier_box_post
#print axioms split_box_left
#print axioms split_box_right
#print axioms split_box_post
#print axioms two_internal_edges
#print axioms exact_bucket
#print axioms saturation_bucket
#print axioms other_side_shift
#print axioms cap_composition
#print axioms dominance
#print axioms monotone_saturation_threshold
#print axioms crossing_max
#print axioms crossing_not_left

end PQBiclique54
