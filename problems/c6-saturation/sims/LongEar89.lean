import Std

namespace LongEar89

-- Unordered cross edges on the old vertices other than the two hubs.
def Opp {V : Type} (A B : V → Prop) (u v : V) : Prop :=
  (A u ∧ B v) ∨ (B u ∧ A v)

def Cross {V : Type} (A B : V → Prop) (E : V → V → Prop) (u v : V) : Prop :=
  E u v ∧ Opp A B u v

def NoTwo {V : Type} (A B : V → Prop) (E : V → V → Prop) : Prop :=
  ∀ u v w, u ≠ v → u ≠ w → v ≠ w → Opp A B u w → E u v → E v w → False

def NoThree {V : Type} (A B : V → Prop) (E : V → V → Prop) : Prop :=
  ∀ u v w z, u ≠ v → u ≠ w → u ≠ z → v ≠ w → v ≠ z → w ≠ z →
  Opp A B u z → E u v → E v w → E w z → False

-- A pairwise-intersecting, triangle-free family of nonloop unordered edges is a star.
theorem edgeStar {V : Type} (R : V → V → Prop)
    (hne : ∃ u v, R u v) (_hirr : ∀ u, ¬ R u u)
    (hs : ∀ u v, R u v → R v u)
    (hm : ∀ u v w z, R u v → R w z → u = w ∨ u = z ∨ v = w ∨ v = z)
    (ht : ∀ u v w, R u v → R v w → R w u → False) :
    ∃ a, ∀ u v, R u v → u = a ∨ v = a := by
  classical
  rcases hne with ⟨u,v,huv⟩
  by_cases hu : ∀ a b, R a b → a = u ∨ b = u
  · exact ⟨u,hu⟩
  · have hh : ∃ a b, R a b ∧ a ≠ u ∧ b ≠ u := by
      apply Classical.byContradiction
      intro hn
      apply hu
      intro a b hab
      by_cases ha : a = u
      · exact Or.inl ha
      by_cases hb : b = u
      · exact Or.inr hb
      exact False.elim (hn ⟨a,b,hab,ha,hb⟩)
    rcases hh with ⟨a,b,hab,hau,hbu⟩
    refine ⟨v, ?_⟩
    intro c d hcd
    have h1 := hm u v a b huv hab
    have h2 := hm c d u v hcd huv
    have h3 := hm c d a b hcd hab
    by_cases hcv : c = v
    · exact Or.inl hcv
    by_cases hdv : d = v
    · exact Or.inr hdv
    grind

-- If a common port is incident to a cross edge, then all cross edges
-- share it (unless the edge is common-common, when it is unique).
theorem commonEdgeUnique {V : Type} (A B : V → Prop) (E : V → V → Prop)
    (hs : ∀ u v, E u v → E v u)
    (h2 : NoTwo A B E) (c d : V) (hcA : A c) (hcB : B c)
    (hdA : A d) (hdB : B d) (hcd : E c d) (hcdne : c ≠ d)
    (hm : ∀ u v, Cross A B E u v → u = c ∨ u = d ∨ v = c ∨ v = d) :
    ∀ u v, u ≠ v → Cross A B E u v →
      (u = c ∧ v = d) ∨ (u = d ∧ v = c) := by
  intro u v huv h
  have hu : A u ∨ B u := by rcases h.2 with ⟨p,q⟩ | ⟨p,q⟩; exact Or.inl p; exact Or.inr p
  have hv : A v ∨ B v := by rcases h.2 with ⟨p,q⟩ | ⟨p,q⟩; exact Or.inr q; exact Or.inl q
  have hopC : ∀ w, (A w ∨ B w) → Opp A B c w := by
    intro w hw; rcases hw with ha | hb; exact Or.inr ⟨hcB,ha⟩; exact Or.inl ⟨hcA,hb⟩
  have hopD : ∀ w, (A w ∨ B w) → Opp A B d w := by
    intro w hw; rcases hw with ha | hb; exact Or.inr ⟨hdB,ha⟩; exact Or.inl ⟨hdA,hb⟩
  rcases hm u v h with he | he | he | he
  · subst u
    by_cases he : v = d
    · exact Or.inl ⟨rfl,he⟩
    · exact False.elim (h2 d c v (Ne.symm hcdne) (Ne.symm he) huv (hopD v hv) (hs c d hcd) h.1)
  · subst u
    by_cases he : v = c
    · exact Or.inr ⟨rfl,he⟩
    · exact False.elim (h2 c d v hcdne (Ne.symm he) huv (hopC v hv) hcd h.1)
  · subst v
    by_cases he : u = d
    · exact Or.inr ⟨he,rfl⟩
    · exact False.elim (h2 d c u (Ne.symm hcdne) (Ne.symm he) (Ne.symm huv) (hopD u hu) (hs c d hcd) (hs u c h.1))
  · subst v
    by_cases he : u = c
    · exact Or.inl ⟨he,rfl⟩
    · exact False.elim (h2 c d u hcdne (Ne.symm he) (Ne.symm huv) (hopC u hu) hcd (hs u d h.1))

-- Four-path to an exclusive center: when the other hub occurs immediately
-- after the initial hub, the last two edges form a forbidden extension
-- of the fixed cross edge, unless the middle vertex is that cross leaf;
-- in that case there would be a cross edge missing the center.
theorem exclusiveFirst {V : Type} (A B : V → Prop) (E : V → V → Prop)
    (hs : ∀ u v, E u v → E v u) (h3 : NoThree A B E)
    (a b v w : V) (ha : A a) (hb : B b) (hba : ¬ A b)
    (hab : E a b) (hv : A v) (hvw : E v w) (hwa : E w a)
    (hav : a ≠ v) (haw : a ≠ w) (hvwne : v ≠ w)
    (star : ∀ u z, Cross A B E u z → u = a ∨ z = a) : False := by
  have hba' : b ≠ a := by intro h; exact hba (h.symm ▸ ha)
  have hbv : b ≠ v := by intro h; exact hba (h.symm ▸ hv)
  by_cases hbw : b = w
  · subst w
    rcases star v b ⟨hvw,Or.inl ⟨hv,hb⟩⟩ with h | h
    · exact hav h.symm
    · exact hba' h
  · exact h3 b a w v hba' hbw hbv haw hav hvwne.symm
      (Or.inr ⟨hb,hv⟩) (hs a b hab) (hs w a hwa) (hs v w hvw)

-- Other hub in the second internal position: its following port cannot
-- be adjacent to the center because that would give a cross two-path.
theorem exclusiveSecond {V : Type} (A B : V → Prop) (E : V → V → Prop)
    (hs : ∀ u v, E u v → E v u) (h2 : NoTwo A B E)
    (a b w : V) (ha : A a) (hb : B b) (hba : ¬ A b) (hw : A w)
    (hab : E a b) (hwa : E w a) (haw : a ≠ w) : False := by
  have hba' : b ≠ a := by intro h; exact hba (h.symm ▸ ha)
  have hbw : b ≠ w := by intro h; exact hba (h.symm ▸ hw)
  exact h2 b a w hba' hbw haw (Or.inr ⟨hb,hw⟩) (hs a b hab) (hs w a hwa)

-- Other hub in the third internal position: the path supplies a cross edge
-- not incident to the terminal center, impossible for either center type.
theorem thirdPosition {V : Type} (A B : V → Prop) (E : V → V → Prop)
    (a u v : V) (hu : B u) (hv : A v) (huv : E u v)
    (hua : u ≠ a) (hva : v ≠ a)
    (star : ∀ p q, Cross A B E p q → p = a ∨ q = a) : False := by
  rcases star u v ⟨huv,Or.inr ⟨hu,hv⟩⟩ with h | h
  · exact hua h
  · exact hva h

-- Exact defect changes for the two branches of the long-ear reduction.
theorem sixToLeaves (n c : Int) : 3*(c-1)-(n-3) = 3*c-n := by omega

theorem commonPortDefect (k ell : Int) (hk : k ≥ 3) (he : ell ≤ k) :
    3*(k+2)-(k+7+ell) ≥ 2 := by omega

-- Ear terminal distances: the middle of a pure six-edge ear forces every
-- outside vertex to be within two of a hub, and the two near endpoints
-- force external four-paths. The arithmetic is separate from the simple
-- path exit argument in the manuscript.
theorem earTerminalBudget (t : Nat) (h : 3+t=5) : t=2 := by omega

theorem nearTerminalBudget (t : Nat) (h : 1+t=5) : t=4 := by omega

#print axioms edgeStar
#print axioms commonEdgeUnique
#print axioms exclusiveFirst
#print axioms exclusiveSecond
#print axioms thirdPosition
#print axioms sixToLeaves
#print axioms commonPortDefect
#print axioms earTerminalBudget
#print axioms nearTerminalBudget

end LongEar89
