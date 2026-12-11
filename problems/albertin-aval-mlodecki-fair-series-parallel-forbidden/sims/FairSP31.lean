import Std
namespace FairSP31

-- All marks are ambient cover decorations; lt is a genuine strict order.
structure Decorated (V : Type) where
  lt : V → V → Prop
  irrefl : ∀ a, ¬ lt a a
  trans : ∀ {a b c}, lt a b → lt b c → lt a c
  mark : V → V → Bool

variable {V : Type} (D : Decorated V)
abbrev Region (V : Type) := V → Prop

def Split (S A B : Region V) : Prop :=
  (∀ x, S x ↔ A x ∨ B x) ∧ (∀ x, A x → ¬ B x)

def Parallel (A B : Region V) : Prop :=
  ∀ a b, A a → B b → ¬ D.lt a b ∧ ¬ D.lt b a

def Series (A B : Region V) : Prop :=
  ∀ a b, A a → B b → D.lt a b

def Cover (S : Region V) (a b : V) : Prop :=
  S a ∧ S b ∧ D.lt a b ∧ ∀ z, S z → D.lt a z → ¬ D.lt z b

def NoMixed (S : Region V) : Prop :=
  (∀ a b c, Cover D S a b → Cover D S a c → D.mark a b = D.mark a c) ∧
  (∀ a b c, Cover D S a c → Cover D S b c → D.mark a c = D.mark b c)

def Uniform (S A B : Region V) : Prop :=
  ∃ e : Bool, ∀ a b, A a → B b → Cover D S a b → D.mark a b = e

inductive SP : Region V → Prop where
  | leaf (a : V) : SP (fun x => x = a)
  | par {S A B} : SP A → SP B → Split S A B → Parallel D A B → SP S
  | ser {S A B} : SP A → SP B → Split S A B → Series D A B → SP S

inductive Fair : Region V → Prop where
  | leaf (a : V) : Fair (fun x => x = a)
  | par {S A B} : Fair A → Fair B → Split S A B → Parallel D A B → Fair S
  | ser {S A B} : Fair A → Fair B → Split S A B → Series D A B → Uniform D S A B → Fair S

theorem asym {a b : V} (hab : D.lt a b) : ¬ D.lt b a :=
  fun hba => D.irrefl a (D.trans hab hba)

theorem left_in {S A B : Region V} (h : Split S A B) {x : V} (hx : A x) : S x :=
  (h.1 x).mpr (Or.inl hx)

theorem right_in {S A B : Region V} (h : Split S A B) {x : V} (hx : B x) : S x :=
  (h.1 x).mpr (Or.inr hx)

-- Restriction to either child of a parallel/series decomposition is convex.
theorem lift_left {S A B : Region V} (hs : Split S A B)
    (hc : Parallel D A B ∨ Series D A B) {a b : V} (h : Cover D A a b) : Cover D S a b := by
  refine ⟨left_in hs h.1, left_in hs h.2.1, h.2.2.1, ?_⟩
  intro z hz haz hzb
  rcases (hs.1 z).mp hz with hza | hzb'
  · exact h.2.2.2 z hza haz hzb
  · rcases hc with hp | hr
    · exact (hp a z h.1 hzb').1 haz
    · exact asym D (hr b z h.2.1 hzb') hzb

theorem lift_right {S A B : Region V} (hs : Split S A B)
    (hc : Parallel D A B ∨ Series D A B) {a b : V} (h : Cover D B a b) : Cover D S a b := by
  refine ⟨right_in hs h.1, right_in hs h.2.1, h.2.2.1, ?_⟩
  intro z hz haz hzb
  rcases (hs.1 z).mp hz with hza | hzb'
  · rcases hc with hp | hr
    · exact (hp z a hza h.1).2 haz
    · exact asym D (hr z a hza h.1) haz
  · exact h.2.2.2 z hzb' haz hzb

theorem restrict_cover {S A : Region V} (hsub : ∀ x, A x → S x) {a b : V}
    (ha : A a) (hb : A b) (h : Cover D S a b) : Cover D A a b :=
  ⟨ha, hb, h.2.2.1, fun z hz => h.2.2.2 z (hsub z hz)⟩

theorem restrict_no_mixed {S A : Region V} (h : NoMixed D S)
    (lift : ∀ {a b}, Cover D A a b → Cover D S a b) : NoMixed D A := by
  exact ⟨fun a b c h1 h2 => h.1 a b c (lift h1) (lift h2),
    fun a b c h1 h2 => h.2 a b c (lift h1) (lift h2)⟩

-- Complete rectangularity of the cross-interface cover relation.
theorem cross_rectangle {S A B : Region V} (hs : Split S A B) (hr : Series D A B)
    {a a' b b' : V} (ha : A a) (ha' : A a') (hb : B b) (hb' : B b')
    (h1 : Cover D S a b) (h2 : Cover D S a' b') : Cover D S a b' := by
  refine ⟨left_in hs ha, right_in hs hb', hr a b' ha hb', ?_⟩
  intro z hz haz hzb
  rcases (hs.1 z).mp hz with hza | hzb'
  · exact h1.2.2.2 z hz haz (hr z b hza hb)
  · exact h2.2.2.2 z hz (hr a' z ha' hzb') hzb

-- Two cover colors at a common endpoint suffice to force a uniform cut.
theorem uniform_of_no_mixed {S A B : Region V} (hs : Split S A B) (hr : Series D A B)
    (hn : NoMixed D S) : Uniform D S A B := by
  classical
  by_cases h : ∃ a b, A a ∧ B b ∧ Cover D S a b
  · obtain ⟨a,b,ha,hb,hab⟩ := h
    refine ⟨D.mark a b, ?_⟩
    intro u v hu hv huv
    have hcross := cross_rectangle D hs hr hu ha hv hb huv hab
    exact (hn.1 u v b huv hcross).trans (hn.2 u a b hcross hab)
  · exact ⟨false, fun a b ha hb hab => False.elim (h ⟨a,b,ha,hb,hab⟩)⟩

theorem fair_of_sp_no_mixed {S : Region V} (hp : SP D S) : NoMixed D S → Fair D S := by
  induction hp with
  | leaf a => intro _; exact Fair.leaf a
  | @par S A B hA hB hs hc iA iB =>
    intro hn
    exact Fair.par (iA (restrict_no_mixed D hn (lift_left D hs (Or.inl hc))))
      (iB (restrict_no_mixed D hn (lift_right D hs (Or.inl hc)))) hs hc
  | @ser S A B hA hB hs hc iA iB =>
    intro hn
    exact Fair.ser (iA (restrict_no_mixed D hn (lift_left D hs (Or.inr hc))))
      (iB (restrict_no_mixed D hn (lift_right D hs (Or.inr hc)))) hs hc
      (uniform_of_no_mixed D hs hc hn)

theorem sp_of_fair {S : Region V} (hp : Fair D S) : SP D S := by
  induction hp with
  | leaf a => exact SP.leaf a
  | par _ _ hs hc iA iB => exact SP.par iA iB hs hc
  | ser _ _ hs hc _ iA iB => exact SP.ser iA iB hs hc

-- Independent converse: a fair join cannot create a mixed same-end fork.
theorem no_mixed_par {S A B : Region V} (hs : Split S A B) (hc : Parallel D A B)
    (hA : NoMixed D A) (hB : NoMixed D B) : NoMixed D S := by
  have side : ∀ {a b}, Cover D S a b → (A a ∧ A b) ∨ (B a ∧ B b) := by
    intro a b h
    rcases (hs.1 a).mp h.1 with ha | ha <;> rcases (hs.1 b).mp h.2.1 with hb | hb
    · exact Or.inl ⟨ha,hb⟩
    · exact False.elim ((hc a b ha hb).1 h.2.2.1)
    · exact False.elim ((hc b a hb ha).2 h.2.2.1)
    · exact Or.inr ⟨ha,hb⟩
  have al : ∀ x, A x → S x := fun _ => left_in hs
  have bl : ∀ x, B x → S x := fun _ => right_in hs
  constructor
  · intro a b c hab hac
    rcases side hab with ⟨ha,hb⟩ | ⟨ha,hb⟩ <;> rcases side hac with ⟨ha',hc'⟩ | ⟨ha',hc'⟩
    · exact hA.1 a b c (restrict_cover D al ha hb hab) (restrict_cover D al ha' hc' hac)
    · exact False.elim (hs.2 a ha ha')
    · exact False.elim (hs.2 a ha' ha)
    · exact hB.1 a b c (restrict_cover D bl ha hb hab) (restrict_cover D bl ha' hc' hac)
  · intro a b c hac hbc
    rcases side hac with ⟨ha,hc'⟩ | ⟨ha,hc'⟩ <;> rcases side hbc with ⟨hb,hc''⟩ | ⟨hb,hc''⟩
    · exact hA.2 a b c (restrict_cover D al ha hc' hac) (restrict_cover D al hb hc'' hbc)
    · exact False.elim (hs.2 c hc' hc'')
    · exact False.elim (hs.2 c hc'' hc')
    · exact hB.2 a b c (restrict_cover D bl ha hc' hac) (restrict_cover D bl hb hc'' hbc)

theorem no_mixed_ser {S A B : Region V} (hs : Split S A B) (hr : Series D A B)
    (hu : Uniform D S A B) (hA : NoMixed D A) (hB : NoMixed D B) : NoMixed D S := by
  obtain ⟨e,he⟩ := hu
  have al : ∀ x, A x → S x := fun _ => left_in hs
  have bl : ∀ x, B x → S x := fun _ => right_in hs
  constructor
  · intro a b c hab hac
    rcases (hs.1 a).mp hab.1 with ha | ha
    · rcases (hs.1 b).mp hab.2.1 with hb | hb <;> rcases (hs.1 c).mp hac.2.1 with hc | hc
      · exact hA.1 a b c (restrict_cover D al ha hb hab) (restrict_cover D al ha hc hac)
      · exact False.elim (hac.2.2.2 b hab.2.1 hab.2.2.1 (hr b c hb hc))
      · exact False.elim (hab.2.2.2 c hac.2.1 hac.2.2.1 (hr c b hc hb))
      · exact (he a b ha hb hab).trans (he a c ha hc hac).symm
    · have hb : B b := by
        rcases (hs.1 b).mp hab.2.1 with hb | hb
        · exact False.elim (asym D (hr b a hb ha) hab.2.2.1)
        · exact hb
      have hc : B c := by
        rcases (hs.1 c).mp hac.2.1 with hc | hc
        · exact False.elim (asym D (hr c a hc ha) hac.2.2.1)
        · exact hc
      exact hB.1 a b c (restrict_cover D bl ha hb hab) (restrict_cover D bl ha hc hac)
  · intro a b c hac hbc
    rcases (hs.1 c).mp hac.2.1 with hc | hc
    · have ha : A a := by
        rcases (hs.1 a).mp hac.1 with ha | ha
        · exact ha
        · exact False.elim (asym D (hr c a hc ha) hac.2.2.1)
      have hb : A b := by
        rcases (hs.1 b).mp hbc.1 with hb | hb
        · exact hb
        · exact False.elim (asym D (hr c b hc hb) hbc.2.2.1)
      exact hA.2 a b c (restrict_cover D al ha hc hac) (restrict_cover D al hb hc hbc)
    · rcases (hs.1 a).mp hac.1 with ha | ha <;> rcases (hs.1 b).mp hbc.1 with hb | hb
      · exact (he a c ha hc hac).trans (he b c hb hc hbc).symm
      · exact False.elim (hac.2.2.2 b hbc.1 (hr a b ha hb) hbc.2.2.1)
      · exact False.elim (hbc.2.2.2 a hac.1 (hr b a hb ha) hac.2.2.1)
      · exact hB.2 a b c (restrict_cover D bl ha hc hac) (restrict_cover D bl hb hc hbc)

theorem no_mixed_of_fair {S : Region V} (hp : Fair D S) : NoMixed D S := by
  induction hp with
  | leaf a =>
    have impossible : ∀ {x y}, Cover D (fun z => z = a) x y → False := by
      intro x y h
      have hxy := h.2.2.1
      rw [h.1,h.2.1] at hxy
      exact D.irrefl a hxy
    exact ⟨fun _ _ _ h _ => False.elim (impossible h), fun _ _ _ h _ => False.elim (impossible h)⟩
  | par _ _ hs hc iA iB => exact no_mixed_par D hs hc iA iB
  | ser _ _ hs hc hu iA iB => exact no_mixed_ser D hs hc hu iA iB

-- Main statement: exact all-size structural characterization for an ambient
-- strict order and arbitrary Bool marks, relative to its recursive SP model.
theorem fair_iff_sp_no_mixed {S : Region V} : Fair D S ↔ SP D S ∧ NoMixed D S :=
  ⟨fun h => ⟨sp_of_fair D h,no_mixed_of_fair D h⟩,
   fun h => fair_of_sp_no_mixed D h.1 h.2⟩

-- The two arms of a fork are necessarily incomparable, so these conditions
-- are exactly the convex three-element mixed decorated forbidden posets.
theorem outgoing_arms_incomparable {S : Region V} {a b c : V}
    (h1 : Cover D S a b) (h2 : Cover D S a c) : ¬ D.lt b c ∧ ¬ D.lt c b :=
  ⟨fun h => h2.2.2.2 b h1.2.1 h1.2.2.1 h,
   fun h => h1.2.2.2 c h2.2.1 h2.2.2.1 h⟩

theorem incoming_arms_incomparable {S : Region V} {a b c : V}
    (h1 : Cover D S a c) (h2 : Cover D S b c) : ¬ D.lt a b ∧ ¬ D.lt b a :=
  ⟨fun h => h1.2.2.2 b h2.1 h h2.2.2.1,
   fun h => h2.2.2.2 a h1.1 h h1.2.2.1⟩

#print axioms cross_rectangle
#print axioms uniform_of_no_mixed
#print axioms fair_of_sp_no_mixed
#print axioms no_mixed_of_fair
#print axioms fair_iff_sp_no_mixed
#print axioms outgoing_arms_incomparable
#print axioms incoming_arms_incomparable
end FairSP31
