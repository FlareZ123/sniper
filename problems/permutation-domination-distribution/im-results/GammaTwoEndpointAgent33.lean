import Std

/-! Core interval-chain and sharpness lemmas for the endpoint-budget improvement.
The algorithm, literal graph geometry, rank count and integer optimization are
proved conventionally in the companion manuscript. -/
namespace GammaTwoEndpoint

structure Interval where
  left : Nat
  right : Nat
  deriving DecidableEq, Repr

def Valid (I : Interval) : Prop := I.left < I.right

def Inside (J I : Interval) : Prop := I.left ≤ J.left ∧ J.right ≤ I.right

def StrictInside (J I : Interval) : Prop :=
  Inside J I ∧ (I.left < J.left ∨ J.right < I.right)

def meet (I J : Interval) : Interval :=
  ⟨max I.left J.left, min I.right J.right⟩

def Overlap (I J : Interval) : Prop := Valid (meet I J)

def MeetClosed (F : Interval → Prop) : Prop :=
  ∀ I J, F I → F J → Overlap I J → F (meet I J)

inductive Chain (F : Interval → Prop) : Interval → Nat → Prop where
  | one {I} : F I → Chain F I 1
  | more {I J k} : F I → StrictInside J I → Chain F J k → Chain F I (k+1)

def Retained (F : Interval → Prop) (L : Nat) (I : Interval) : Prop :=
  F I ∧ ∀ k, Chain F I k → k ≤ L

/-- Intersecting successively with increasing left endpoints before a common
right barrier produces a strictly nested chain of the asserted length. -/
theorem left_chain (F : Interval → Prop) (closed : MeetClosed F)
    (xs : List Interval) (I : Interval) (c : Nat)
    (hI : F I) (hl : I.left < c) (hr : c ≤ I.right)
    (hx : ∀ J ∈ xs, F J ∧ J.left < c ∧ c ≤ J.right)
    (hs : xs.Pairwise (fun J K => J.left < K.left))
    (hfirst : ∀ J ∈ xs, I.left < J.left) :
    Chain F I (xs.length+1) := by
  induction xs generalizing I with
  | nil => exact Chain.one hI
  | cons J xs ih =>
    have hJ := hx J (by simp)
    have hIJ : I.left < J.left := hfirst J (by simp)
    have hleft : (meet I J).left = J.left := by
      simp [meet, Nat.max_eq_right (Nat.le_of_lt hIJ)]
    have hright : (meet I J).right = min I.right J.right := rfl
    have hb : c ≤ (meet I J).right := by
      rw [hright]; exact Nat.le_min.mpr ⟨hr,hJ.2.2⟩
    have ha : (meet I J).left < c := by rw [hleft]; exact hJ.2.1
    have hm : F (meet I J) := closed I J hI hJ.1 (by unfold Overlap Valid; omega)
    have hstrict : StrictInside (meet I J) I := by
      unfold StrictInside Inside
      rw [hleft,hright]
      exact ⟨⟨Nat.le_of_lt hIJ, Nat.min_le_left _ _⟩, Or.inl hIJ⟩
    have htail := List.pairwise_cons.mp hs
    have hrest : ∀ K ∈ xs, F K ∧ K.left < c ∧ c ≤ K.right := by
      intro K hK; exact hx K (by simp [hK])
    have hnext : ∀ K ∈ xs, (meet I J).left < K.left := by
      intro K hK; rw [hleft]; exact htail.1 K hK
    have hrec := ih (meet I J) hm ha hb hrest htail.2 hnext
    simpa using Chain.more hI hstrict hrec

/-- The symmetric chain argument for decreasing right endpoints. -/
theorem right_chain (F : Interval → Prop) (closed : MeetClosed F)
    (xs : List Interval) (I : Interval) (a : Nat)
    (hI : F I) (hl : I.left ≤ a) (hr : a < I.right)
    (hx : ∀ J ∈ xs, F J ∧ J.left ≤ a ∧ a < J.right)
    (hs : xs.Pairwise (fun J K => K.right < J.right))
    (hfirst : ∀ J ∈ xs, J.right < I.right) :
    Chain F I (xs.length+1) := by
  induction xs generalizing I with
  | nil => exact Chain.one hI
  | cons J xs ih =>
    have hJ := hx J (by simp)
    have hIJ : J.right < I.right := hfirst J (by simp)
    have hleft : (meet I J).left = max I.left J.left := rfl
    have hright : (meet I J).right = J.right := by
      simp [meet, Nat.min_eq_right (Nat.le_of_lt hIJ)]
    have hb : (meet I J).left ≤ a := by
      rw [hleft]; exact Nat.max_le.mpr ⟨hl,hJ.2.1⟩
    have ha : a < (meet I J).right := by rw [hright]; exact hJ.2.2
    have hm : F (meet I J) := closed I J hI hJ.1 (by unfold Overlap Valid; omega)
    have hstrict : StrictInside (meet I J) I := by
      unfold StrictInside Inside
      rw [hleft,hright]
      exact ⟨⟨Nat.le_max_left _ _, Nat.le_of_lt hIJ⟩, Or.inr hIJ⟩
    have htail := List.pairwise_cons.mp hs
    have hrest : ∀ K ∈ xs, F K ∧ K.left ≤ a ∧ a < K.right := by
      intro K hK; exact hx K (by simp [hK])
    have hnext : ∀ K ∈ xs, K.right < (meet I J).right := by
      intro K hK; rw [hright]; exact htail.1 K hK
    have hrec := ih (meet I J) hm hb ha hrest htail.2 hnext
    simpa using Chain.more hI hstrict hrec

/-- The left run bound, stated directly for an arbitrary retained interval. -/
theorem retained_left_run (F : Interval → Prop) (closed : MeetClosed F)
    (L : Nat) (xs : List Interval) (I : Interval) (c : Nat)
    (hI : Retained F L I) (hl : I.left < c) (hr : c ≤ I.right)
    (hx : ∀ J ∈ xs, F J ∧ J.left < c ∧ c ≤ J.right)
    (hs : xs.Pairwise (fun J K => J.left < K.left))
    (hfirst : ∀ J ∈ xs, I.left < J.left) : xs.length+1 ≤ L :=
  hI.2 _ (left_chain F closed xs I c hI.1 hl hr hx hs hfirst)

/-- The right run bound. -/
theorem retained_right_run (F : Interval → Prop) (closed : MeetClosed F)
    (L : Nat) (xs : List Interval) (I : Interval) (a : Nat)
    (hI : Retained F L I) (hl : I.left ≤ a) (hr : a < I.right)
    (hx : ∀ J ∈ xs, F J ∧ J.left ≤ a ∧ a < J.right)
    (hs : xs.Pairwise (fun J K => K.right < J.right))
    (hfirst : ∀ J ∈ xs, J.right < I.right) : xs.length+1 ≤ L :=
  hI.2 _ (right_chain F closed xs I a hI.1 hl hr hx hs hfirst)

theorem chain_mem (F : Interval → Prop) {I : Interval} {k : Nat} (hc : Chain F I k) : F I := by
  cases hc <;> assumption

/-- Any valid interval of geometric length at most L is retained: every strict
nesting reduces its positive integer length. This supplies the sharp witnesses. -/
theorem chain_le_length (F : Interval → Prop) (hv : ∀ I, F I → Valid I)
    {I : Interval} {k : Nat} (hc : Chain F I k) : k ≤ I.right-I.left := by
  induction hc with
  | one hI => have h := hv _ hI; unfold Valid at h; omega
  | @more I J k hI hJI hC ih =>
    have hJ := hv J (chain_mem F hC)
    unfold Valid at hJ
    unfold StrictInside Inside at hJI
    rcases hJI with ⟨⟨hl,hr⟩,hs⟩
    rcases hs with hs | hs <;> omega

theorem short_retained (F : Interval → Prop) (hv : ∀ I, F I → Valid I)
    (L : Nat) (I : Interval) (hI : F I) (hL : I.right-I.left ≤ L) :
    Retained F L I := ⟨hI, fun _ hc => Nat.le_trans (chain_le_length F hv hc) hL⟩

/-- A two-clique color partition makes every cross-color pair dominate.
This is the inversion-graph fact behind attainability of the word bound. -/
def Adj (p : Nat → Nat) (i j : Nat) : Prop :=
  (i<j ∧ p j<p i) ∨ (j<i ∧ p i<p j)

def Bottom (p : Nat → Nat) (cut i : Nat) : Prop := p i ≤ cut

def DomPair (p : Nat → Nat) (n i j : Nat) : Prop :=
  ∀ z, z<n → z=i ∨ z=j ∨ Adj p z i ∨ Adj p z j

theorem decreasing_colors_dominate (p : Nat → Nat) (n cut i j : Nat)
    (hi : i<n) (hj : j<n) (hB : Bottom p cut i) (hH : ¬ Bottom p cut j)
    (dec : ∀ a b, a<b → b<n → (Bottom p cut a ↔ Bottom p cut b) → p b<p a) :
    DomPair p n i j := by
  intro z hz
  by_cases zi : z=i
  · exact Or.inl zi
  by_cases zj : z=j
  · exact Or.inr (Or.inl zj)
  by_cases zB : Bottom p cut z
  · right; right; left
    by_cases h : z<i
    · exact Or.inl ⟨h,dec z i h hi ⟨fun _ => hB, fun _ => zB⟩⟩
    · have h' : i<z := by omega
      exact Or.inr ⟨h',dec i z h' hz ⟨fun _ => zB, fun _ => hB⟩⟩
  · right; right; right
    by_cases h : z<j
    · exact Or.inl ⟨h,dec z j h hj ⟨fun x => False.elim (zB x), fun x => False.elim (hH x)⟩⟩
    · have h' : j<z := by omega
      exact Or.inr ⟨h',dec j z h' hz ⟨fun x => False.elim (hH x), fun x => False.elim (zB x)⟩⟩

/-- Adjacent charges can overlap in one pair; the numerical bound. -/
theorem endpoint_charge_bound (gB gH bB bH e L : Nat)
    (hB : gB≤L) (hH : gH≤L) (hc : bB+bH≤e+1) :
    gB+gH+bB+bH≤2*L+e+1 := by omega

/-- Exact improvement to the balanced boundary budget below h^2. -/
theorem boundary_below_square (r s h e : Nat) (hh : h>0)
    (hr : r≤h) (hs : s≤h) (hprod : r*s≤e) (he : e<h*h) :
    r+s≤2*h-1 := by
  by_cases h1 : r=h
  · by_cases h2 : s=h
    · subst r; subst s; omega
    · omega
  · omega

#print axioms left_chain
#print axioms right_chain
#print axioms retained_left_run
#print axioms retained_right_run
#print axioms chain_le_length
#print axioms short_retained
#print axioms decreasing_colors_dominate
#print axioms endpoint_charge_bound
#print axioms boundary_below_square
end GammaTwoEndpoint
