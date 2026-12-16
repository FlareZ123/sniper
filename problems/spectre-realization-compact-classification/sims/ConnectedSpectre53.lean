import Std

namespace ConnectedSpectre53

-- All numbers are integral multiples of a common unit; D is arbitrary.
-- The real-variable proof in the manuscript is the same interval argument.
def G (D u v x : Int) : Prop :=
  (-3*D ≤ x ∧ x ≤ -v) ∨ (-u ≤ x ∧ x ≤ u) ∨ (v ≤ x ∧ x ≤ 3*D)

theorem gap_central (D u v s x : Int)
    (hu : 0 ≤ u) (_huv : u ≤ v) (hv : v ≤ D)
    (hs : 0 ≤ s ∧ s ≤ D) (allowed : s ≤ u ∨ v ≤ s)
    (hx : G D u v x) : G D u v (x+s) ∨ G D u v (x-s) := by
  unfold G at *
  omega

theorem gap_forbidden (D u v s : Int)
    (hu : 0 ≤ u) (hv : u < s ∧ s < v) :
    G D u v 0 ∧ ¬ G D u v s ∧ ¬ G D u v (-s) := by
  unfold G
  omega

theorem gap_monotone (D u v u' v' x : Int)
    (hu : u ≤ u') (hv : v' ≤ v) (hx : G D u v x) : G D u' v' x := by
  unfold G at *
  omega

theorem gap_collapsed (D u x : Int) (hu : 0 ≤ u) (huD : u ≤ D) :
    G D u u x ↔ -3*D ≤ x ∧ x ≤ 3*D := by
  unfold G
  omega

theorem zero_in_gap (D u v : Int) (hu : 0 ≤ u) : G D u v 0 := by
  exact Or.inr (Or.inl (by omega))

-- Two-flank radial-length gadget, including both extreme coefficients.
def F (D q x : Int) : Prop :=
  (-3*D ≤ x ∧ x ≤ -q) ∨ (q ≤ x ∧ x ≤ 3*D)

theorem flank_central (D q s x : Int) (hq : 0 ≤ q ∧ q ≤ D)
    (hs : 0 ≤ s ∧ s ≤ D) (hx : F D q x) :
    F D q (x+s) ∨ F D q (x-s) := by
  unfold F at *
  omega

theorem flank_overlong (D s : Int) (hD : 0 < D) (hs : D < s ∧ s ≤ 3*D) :
    ∃ x, F D D x ∧ ¬ F D D (x+s) ∧ ¬ F D D (x-s) := by
  by_cases he : s = 3*D
  · refine ⟨-3*D,?_⟩
    unfold F
    omega
  · refine ⟨-2*D,?_⟩
    unfold F
    omega

theorem full_overlong (D s : Int) (hs : 3*D < s) :
    ¬ (-3*D ≤ s ∧ s ≤ 3*D) ∧ ¬ (-3*D ≤ -s ∧ -s ≤ 3*D) := by
  omega

theorem gap_extremes (D u v : Int) (hv : v ≤ D) (hD : 0 ≤ D) :
    G D u v (-3*D) ∧ G D u v (3*D) := by
  unfold G
  omega

theorem flank_extremes (D q : Int) (hq : q ≤ D) (hD : 0 ≤ D) :
    F D q (-3*D) ∧ F D q (3*D) := by
  unfold F
  omega

-- A fibrewise centrality statement; no assumption of unique representations.
def S {X : Type} (plus minus : X → X → X) (B : X → Prop) (a : X) : Prop :=
  ∀ x, B x → B (plus x a) ∨ B (minus x a)

theorem central_union {I X : Type} (plus minus : X → X → X)
    (C : I → X → Prop) (a : X) (hc : ∀ i, S plus minus (C i) a) :
    S plus minus (fun x => ∃ i, C i x) a := by
  intro x hx
  obtain ⟨i,hi⟩ := hx
  rcases hc i x hi with h | h
  · exact Or.inl ⟨i,h⟩
  · exact Or.inr ⟨i,h⟩

def replace {I : Type} [DecidableEq I] (c : I → Int) (i : I) (r : Int) : I → Int :=
  fun j => if j = i then r else c j

theorem product_replace {I : Type} [DecidableEq I]
    (allowed : I → Int → Prop) (c : I → Int) (i : I) (r : Int)
    (hc : ∀ j, allowed j (c j)) (hr : allowed i r) :
    ∀ j, allowed j (replace c i r j) := by
  intro j
  by_cases h : j = i
  · subst j; simpa [replace] using hr
  · simpa [replace,h] using hc j

theorem coordinate_fibre {I X : Type} [DecidableEq I]
    (plus minus : X → X → X) (F : (I → Int) → X)
    (allowed : I → Int → Prop) (i : I) (s : Int) (a : X)
    (ha : ∀ x, allowed i x → allowed i (x+s) ∨ allowed i (x-s))
    (hp : ∀ c, F (replace c i (c i+s)) = plus (F c) a)
    (hm : ∀ c, F (replace c i (c i-s)) = minus (F c) a) :
    S plus minus (fun y => ∃ c, (∀ j, allowed j (c j)) ∧ F c = y) a := by
  intro y hy
  obtain ⟨c,hc,rfl⟩ := hy
  rcases ha (c i) (hc i) with h | h
  · exact Or.inl ⟨replace c i (c i+s),product_replace allowed c i _ hc h,hp c⟩
  · exact Or.inr ⟨replace c i (c i-s),product_replace allowed c i _ hc h,hm c⟩

theorem separated_witness {X Y : Type}
    (plus minus : X → X → X) (f : X → Y) (C M : X → Prop)
    (a x : X) (hx : C x) (noP : ¬ C (plus x a)) (noM : ¬ C (minus x a))
    (p : f (plus x a) = f x) (m : f (minus x a) = f x)
    (disj : ∀ y, M y → f y ≠ f x) :
    ¬ S plus minus (fun y => C y ∨ M y) a := by
  intro hs
  rcases hs x (Or.inl hx) with h | h
  · rcases h with h | h
    · exact noP h
    · exact disj _ h p
  · rcases h with h | h
    · exact noM h
    · exact disj _ h m

#print axioms gap_central
#print axioms gap_forbidden
#print axioms gap_monotone
#print axioms gap_collapsed
#print axioms zero_in_gap
#print axioms flank_central
#print axioms flank_overlong
#print axioms full_overlong
#print axioms gap_extremes
#print axioms flank_extremes
#print axioms central_union
#print axioms product_replace
#print axioms coordinate_fibre
#print axioms separated_witness
end ConnectedSpectre53
