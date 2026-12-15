import Std

namespace CanonicalPalette18

universe u
variable {V : Type u}

def IsModule (E : V → V → Prop) (M : V → Prop) : Prop :=
  ∀ x, ¬ M x → ∀ y z, M y → M z → (E x y ↔ E x z)

def Symmetric (E : V → V → Prop) : Prop := ∀ x y, E x y ↔ E y x

-- A shared witness gives overlap-union closure, including all external vertices.
theorem module_union (E : V → V → Prop) (A B : V → Prop)
    (hA : IsModule E A) (hB : IsModule E B)
    (w : V) (wa : A w) (wb : B w) :
    IsModule E (fun v => A v ∨ B v) := by
  intro x hx y z hy hz
  have xa : ¬ A x := fun h => hx (Or.inl h)
  have xb : ¬ B x := fun h => hx (Or.inr h)
  have compare : ∀ v, A v ∨ B v → (E x v ↔ E x w) := by
    intro v hv
    cases hv with
    | inl ha => exact hA x xa v w ha wa
    | inr hb => exact hB x xb v w hb wb
  exact (compare y hy).trans (compare z hz).symm

-- All three atom-pair adjacencies agree with the same fixed bit.
theorem overlap_three_atoms (E : V → V → Prop) (sym : Symmetric E)
    (A B : V → Prop) (hA : IsModule E A) (hB : IsModule E B)
    (a0 b0 c0 : V) (aa : A a0) (ab : ¬ B a0)
    (ba : A b0) (bb : B b0) (ca : ¬ A c0) (cb : B c0)
    (a b c : V) (ha : A a) (hna : ¬ B a)
    (hab : A b) (hbb : B b) (hnc : ¬ A c) (hc : B c) :
    (E a b ↔ E a0 b0) ∧ (E a c ↔ E a0 b0) ∧ (E b c ↔ E a0 b0) := by
  have step (x : V) (hx : A x) : E x c0 ↔ E b0 c0 :=
    (sym x c0).trans ((hA c0 ca x b0 hx ba).trans (sym c0 b0))
  have base : E b0 c0 ↔ E a0 b0 :=
    (step a0 aa).symm.trans (hB a0 ab c0 b0 cb bb)
  have eab : E a b ↔ E a0 b0 :=
    (hB a hna b c0 hbb cb).trans ((step a ha).trans base)
  have eac : E a c ↔ E a0 b0 := (hB a hna c b hc hbb).trans eab
  have ebc : E b c ↔ E a0 b0 :=
    (sym b c).trans ((hA c hnc b a hab ha).trans ((sym c a).trans eac))
  exact ⟨eab,eac,ebc⟩

-- If a block has uniform exterior, every overlapping module splits its interior
-- at that same uniform bit.  In an interval order the split is a cut.
theorem overlap_forces_cut (E : V → V → Prop) (M J : V → Prop)
    (eps : Prop) (out : ∀ x y, M x → ¬ M y → (E x y ↔ eps))
    (hJ : IsModule E J) (z : V) (jz : J z) (nz : ¬ M z)
    (x y : V) (mx : M x) (_my : M y) (nx : ¬ J x) (jy : J y) :
    E x y ↔ eps :=
  (hJ x nx y z jy jz).trans (out x z mx nz)

inductive CV (V : Type u) where
  | core : V → CV V
  | leaf : V → CV V

def coronaAdj (E : V → V → Prop) : CV V → CV V → Prop
  | .core u, .core v => E u v
  | .core u, .leaf v => u = v
  | .leaf u, .core v => u = v
  | .leaf _, .leaf _ => False

-- Connectedness is expressed by the elementary no-proper-closed-set form.
theorem corona_prime (E : V → V → Prop) (sym : Symmetric E)
    (connected : ∀ S : V → Prop, (∃ x, S x) →
       (∀ x y, S x → E x y → S y) → ∀ x, S x)
    (M : CV V → Prop) (modM : IsModule (coronaAdj E) M)
    (a b : CV V) (ma : M a) (mb : M b) (ab : a ≠ b) : ∀ x, M x := by
  classical
  have second (x : CV V) : ∃ y, M y ∧ y ≠ x := by
    by_cases h : a = x
    · exact ⟨b, mb, fun h2 => ab (h.trans h2.symm)⟩
    · exact ⟨a,ma,h⟩
  have leafOf (x : V) (hx : M (.core x)) : M (.leaf x) := by
    by_cases hl : M (.leaf x)
    · exact hl
    · obtain ⟨y,hy,hyne⟩ := second (.core x)
      have e : coronaAdj E (.leaf x) (.core x) := rfl
      have e' := (modM (.leaf x) hl (.core x) y hx hy).mp e
      cases y with
      | core y =>
        have hxy : x = y := e'
        exact False.elim (hyne (congrArg CV.core hxy.symm))
      | leaf y => exact False.elim e'
  have someCore : ∃ x, M (.core x) := by
    cases a with
    | core x => exact ⟨x,ma⟩
    | leaf x =>
      cases b with
      | core y => exact ⟨y,mb⟩
      | leaf y =>
        by_cases hx : M (.core x)
        · exact ⟨x,hx⟩
        · have e : coronaAdj E (.core x) (.leaf x) := rfl
          have e' := (modM (.core x) hx (.leaf x) (.leaf y) ma mb).mp e
          have hxy : x = y := e'
          exact False.elim (ab (congrArg CV.leaf hxy))
  have closed (x y : V) (hx : M (.core x)) (e : E x y) : M (.core y) := by
    by_cases hy : M (.core y)
    · exact hy
    · have hxy : y ≠ x := by
        intro h
        subst y
        exact hy hx
      have e1 : coronaAdj E (.core y) (.core x) := (sym x y).mp e
      have e2 := (modM (.core y) hy (.core x) (.leaf x) hx (leafOf x hx)).mp e1
      exact False.elim (hxy e2)
  have cores : ∀ x, M (.core x) := connected (fun x => M (.core x)) someCore closed
  intro x
  cases x with
  | core v => exact cores v
  | leaf v => exact leafOf v (cores v)

-- Four types of lifted normalized anchor pairs (pendant/core).
theorem lifted_core_core (j ri : Nat) (hi hj : Int) :
    (2*j+1 ≤ 2*ri+1 ∧ hi < hj) ↔ (j ≤ ri ∧ hi < hj) := by omega

theorem lifted_core_leaf (j ri : Nat) (low hi : Int) (h : low < hi) :
    ¬ (2*j ≤ 2*ri+1 ∧ hi < low) := by omega

theorem lifted_leaf_core (i j : Nat) (low hj : Int) (h : low < hj)
    (ord : 2*i < 2*j+1) :
    (2*j+1 ≤ 2*i+1 ∧ low < hj) ↔ i = j := by omega

theorem lifted_leaf_leaf (i j : Nat) (low : Int) :
    ¬ (2*j ≤ 2*i+1 ∧ low < low) := by omega

#print axioms module_union
#print axioms overlap_three_atoms
#print axioms overlap_forces_cut
#print axioms corona_prime
#print axioms lifted_core_core
#print axioms lifted_core_leaf
#print axioms lifted_leaf_core
#print axioms lifted_leaf_leaf

end CanonicalPalette18
