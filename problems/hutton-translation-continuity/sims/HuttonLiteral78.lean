import Std
set_option linter.unusedSectionVars false

/-! A rational-grade cut formalization of Hutton D-openness.
    No Mathlib or external axioms. The height chain is complete and dense;
    it is not specialized to a rational-height substitute for the real interval. -/
namespace Hutton78
open Std

universe u v

structure Chain (V : Type v) [LE V] [LT V] where
  bot : V
  top : V
  bot_le : ∀ x : V, bot ≤ x
  le_top : ∀ x : V, x ≤ top
  dense : ∀ {x y : V}, x < y → ∃ t, x < t ∧ t < y
  complete : ∀ P : V → Prop, ∃ s : V,
    (∀ x, P x → x ≤ s) ∧ (∀ t, (∀ x, P x → x ≤ t) → s ≤ t)

variable {V : Type v} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]

noncomputable def Chain.sup (C : Chain V) (P : V → Prop) : V :=
  Classical.choose (C.complete P)

theorem Chain.le_sup (C : Chain V) {P : V → Prop} {x : V} (hx : P x) :
    x ≤ C.sup P := (Classical.choose_spec (C.complete P)).1 x hx

theorem Chain.sup_le (C : Chain V) {P : V → Prop} {x : V}
    (hx : ∀ y, P y → y ≤ x) : C.sup P ≤ x :=
  (Classical.choose_spec (C.complete P)).2 x hx

/-- Relative open intervals, allowing the two boundary points. -/
def Inside (C : Chain V) (l u c : V) : Prop :=
  (l < c ∨ l = C.bot) ∧ (c < u ∨ u = C.top)

def BoxOpen (C : Chain V) (A : V → Prop) : Prop :=
  ∀ c, A c → ∃ l u, Inside C l u c ∧ ∀ t, Inside C l u t → A t

/-- Ordinary continuity, with a closed sub-box inside the input neighborhood. -/
def BoxCont (C : Chain V) (f : V → V) : Prop :=
  ∀ c l u, Inside C l u (f c) → ∃ p q, Inside C p q c ∧
    ∀ t, p ≤ t → t ≤ q → Inside C l u (f t)

theorem inside_bounds (C : Chain V) {l u c : V} (h : Inside C l u c) :
    l ≤ c ∧ c ≤ u := by
  rcases h with ⟨hl, hu⟩
  constructor
  · rcases hl with h | rfl
    · exact le_of_lt h
    · exact C.bot_le _
  · rcases hu with h | rfl
    · exact le_of_lt h
    · exact C.le_top _

theorem shrink_box (C : Chain V) {l u c : V} (h : Inside C l u c) :
    ∃ p q, Inside C p q c ∧ ∀ t, p ≤ t → t ≤ q → Inside C l u t := by
  rcases h with ⟨hl, hu⟩
  have L : ∃ p, (p < c ∨ p = C.bot) ∧
      ∀ t, p ≤ t → l < t ∨ l = C.bot := by
    rcases hl with h | h
    · obtain ⟨p, hp, hpc⟩ := C.dense h
      exact ⟨p, Or.inl hpc, fun t ht => Or.inl (lt_of_lt_of_le hp ht)⟩
    · exact ⟨C.bot, Or.inr rfl, fun _ _ => Or.inr h⟩
  have U : ∃ q, (c < q ∨ q = C.top) ∧
      ∀ t, t ≤ q → t < u ∨ u = C.top := by
    rcases hu with h | h
    · obtain ⟨q, hcq, hq⟩ := C.dense h
      exact ⟨q, Or.inl hcq, fun t ht => Or.inl (lt_of_le_of_lt ht hq)⟩
    · exact ⟨C.top, Or.inr rfl, fun _ _ => Or.inr h⟩
  obtain ⟨p, hp, hL⟩ := L
  obtain ⟨q, hq, hU⟩ := U
  exact ⟨p, q, ⟨hp,hq⟩, fun t ht ht' => ⟨hL t ht, hU t ht'⟩⟩

theorem box_separates (C : Chain V) {c d : V} (h : c ≠ d) :
    ∃ l u, Inside C l u c ∧ ¬ Inside C l u d := by
  have hcd : c < d ∨ d < c := by grind
  rcases hcd with hcd | hdc
  · obtain ⟨q, hcq, hqd⟩ := C.dense hcd
    refine ⟨C.bot, q, ⟨Or.inr rfl, Or.inl hcq⟩, ?_⟩
    intro hd
    have hb := C.le_top d
    rcases hd.2 with h | h <;> grind
  · obtain ⟨p, hdp, hpc⟩ := C.dense hdc
    refine ⟨p, C.top, ⟨Or.inl hpc, Or.inr rfl⟩, ?_⟩
    intro hd
    have hb := C.bot_le d
    rcases hd.1 with h | h <;> grind

/-- The order interval has no nontrivial clopen partition. -/
theorem no_split_forward (C : Chain V) (A : V → Prop)
    (hA : BoxOpen C A) (hN : BoxOpen C (fun c => ¬ A c))
    {c d : V} (hc : A c) (hd : ¬ A d) (hcd : c < d) : False := by
  classical
  let P : V → Prop := fun x => A x ∧ x ≤ d
  let s := C.sup P
  have hcs : c ≤ s := C.le_sup (P := P) ⟨hc, le_of_lt hcd⟩
  have hsd : s ≤ d := C.sup_le (P := P) fun _ hx => hx.2
  by_cases hs : A s
  · have hsne : s ≠ d := by intro h; exact hd (h ▸ hs)
    have hsd' : s < d := by grind
    obtain ⟨l,u,hi,ho⟩ := hA s hs
    have hsu : s < u := by
      rcases hi.2 with h | rfl
      · exact h
      · exact lt_of_lt_of_le hsd' (C.le_top d)
    have hlt : l < s ∨ l = C.bot := hi.1
    have hex : ∃ t, s < t ∧ t < d ∧ t < u := by
      rcases (Std.le_total (a := d) (b := u)) with h | h
      · obtain ⟨t,hst,htd⟩ := C.dense hsd'
        exact ⟨t,hst,htd,lt_of_lt_of_le htd h⟩
      · obtain ⟨t,hst,htu⟩ := C.dense hsu
        exact ⟨t,hst,lt_of_lt_of_le htu h,htu⟩
    obtain ⟨t,hst,htd,htu⟩ := hex
    have htA : A t := ho t ⟨hlt.elim (fun h => Or.inl (lt_trans h hst)) Or.inr, Or.inl htu⟩
    have hts : t ≤ s := C.le_sup (P := P) ⟨htA,le_of_lt htd⟩
    exact (Std.not_lt.mpr hts) hst
  · have hsc : c ≠ s := by intro h; exact hs (h ▸ hc)
    have hcs' : c < s := by grind
    obtain ⟨l,u,hi,ho⟩ := hN s hs
    have hls : l < s := by
      rcases hi.1 with h | rfl
      · exact h
      · exact lt_of_le_of_lt (C.bot_le c) hcs'
    have hex : ∃ t, P t ∧ l < t := by
      by_cases hp : ∃ t, P t ∧ l < t
      · exact hp
      · exfalso
        have hlub : ∀ t, P t → t ≤ l := by
          intro t ht
          apply Std.not_lt.mp
          intro h
          exact hp ⟨t,ht,h⟩
        exact (Std.not_lt.mpr (C.sup_le (P := P) hlub)) hls
    obtain ⟨t,ht,hlt⟩ := hex
    have hts : t ≤ s := C.le_sup ht
    have hti : Inside C l u t := ⟨Or.inl hlt,
      hi.2.elim (fun h => Or.inl (lt_of_le_of_lt hts h)) Or.inr⟩
    exact ho t hti ht.1

theorem no_clopen_split (C : Chain V) (A : V → Prop)
    (hA : BoxOpen C A) (hN : BoxOpen C (fun c => ¬ A c))
    {c d : V} (hc : A c) (hd : ¬ A d) : False := by
  classical
  have hne : c ≠ d := by intro h; exact hd (h ▸ hc)
  have ht : c < d ∨ d < c := by grind
  rcases ht with h | h
  · exact no_split_forward C A hA hN hc hd h
  · have hNN : BoxOpen C (fun x => ¬ ¬ A x) := by
      intro x hx
      have hx' : A x := Classical.byContradiction hx
      obtain ⟨l,u,hi,ho⟩ := hA x hx'
      exact ⟨l,u,hi,fun t ht hn => hn (ho t ht)⟩
    exact no_split_forward C (fun x => ¬ A x) hN hNN hd (fun H => H hc) h

/-- Only rational grades strictly between zero and one half are needed. -/
def Good (a : Rat) : Prop := 0 < a ∧ a < 1 / 2

structure Model (X : Type u) (V : Type v) [LE X] [LE V] [LT V] where
  C : Chain V
  L : Rat → X → V
  U : Rat → X → V
  j : V → X
  lo : Rat → V → X
  hi : Rat → V → X
  ordered : ∀ a, Good a → ∀ x, L a x ≤ U a x
  nestedL : ∀ a b, Good a → Good b → a ≤ b → ∀ x, L a x ≤ L b x
  nestedU : ∀ a b, Good a → Good b → a ≤ b → ∀ x, U b x ≤ U a x
  orderL : ∀ a, Good a → ∀ x y, x ≤ y → L a x ≤ L a y
  orderU : ∀ a, Good a → ∀ x y, x ≤ y → U a x ≤ U a y
  jL : ∀ a, Good a → ∀ c, L a (j c) = c
  jU : ∀ a, Good a → ∀ c, U a (j c) = c
  loFlat : ∀ a b, Good a → Good b → a < b → ∀ c,
    L b (lo a c) = c ∧ U b (lo a c) = c
  hiFlat : ∀ a b, Good a → Good b → a < b → ∀ c,
    L b (hi a c) = c ∧ U b (hi a c) = c
  loBound : ∀ a, Good a → ∀ c x, c ≤ L a x → lo a c ≤ x
  hiBound : ∀ a, Good a → ∀ c x, U a x ≤ c → x ≤ hi a c
  bounds : ∀ x, j C.bot ≤ x ∧ x ≤ j C.top
  sharpness : ∀ x, (∀ a, Good a → ∃ c, L a x = c ∧ U a x = c) → ∃ c, x = j c

variable {X : Type u} [LE X]

def Flat (M : Model X V) (a : Rat) (x : X) (c : V) : Prop :=
  M.L a x = c ∧ M.U a x = c

def Fits (M : Model X V) (a : Rat) (l u : V) (x : X) : Prop :=
  (l < M.L a x ∨ l = M.C.bot) ∧ (M.U a x < u ∨ u = M.C.top)

def GradeOpen (M : Model X V) (a : Rat) (A : X → Prop) : Prop :=
  ∀ x c, A x → Flat M a x c → ∃ l u, Inside M.C l u c ∧
    ∀ y, Fits M a l u y → A y

def GradeContinuous (M : Model X V) (a b : Rat) (F : X → X) : Prop :=
  ∀ A, GradeOpen M b A → GradeOpen M a (fun x => A (F x))

def LagBound (M : Model X V) (d : Rat) (F : X → X) : Prop :=
  ∀ a b, Good a → Good b → a + d < b → GradeContinuous M a b F

def AxisVal (M : Model X V) (b : Rat) (F : X → X) (c : V) : V :=
  M.L b (F (M.j c))

def AxisFlat (M : Model X V) (b : Rat) (F : X → X) : Prop :=
  ∀ c, Flat M b (F (M.j c)) (AxisVal M b F c)

def Tests (M : Model X V) (d : Rat) (F : X → X) : Prop :=
  (∀ b, Good b → d < b → AxisFlat M b F ∧ BoxCont M.C (AxisVal M b F)) ∧
  (∀ a b, Good a → Good b → a + d < b → ∀ c,
    Flat M b (F (M.lo a c)) (AxisVal M b F c) ∧
    Flat M b (F (M.hi a c)) (AxisVal M b F c))

theorem flat_j (M : Model X V) {a : Rat} (ha : Good a) (c : V) :
    Flat M a (M.j c) c := ⟨M.jL a ha c,M.jU a ha c⟩

theorem fits_flat (M : Model X V) {a : Rat} {x : X} {c l u : V}
    (h : Flat M a x c) : Fits M a l u x ↔ Inside M.C l u c := by
  simp only [Fits,Inside,h.1,h.2]

theorem fits_bounds (M : Model X V) {a : Rat} {x : X} {l u : V}
    (h : Fits M a l u x) : l ≤ M.L a x ∧ M.U a x ≤ u := by
  constructor
  · rcases h.1 with h | rfl
    · exact le_of_lt h
    · exact M.C.bot_le _
  · rcases h.2 with h | rfl
    · exact le_of_lt h
    · exact M.C.le_top _

theorem cylinder_open (M : Model X V) (b : Rat) (l u : V) :
    GradeOpen M b (Fits M b l u) := by
  intro x c hx hf
  exact ⟨l,u,(fits_flat M hf).mp hx,fun _ hy => hy⟩

theorem wide_singleton_open (M : Model X V) {b : Rat} {z : X}
    (hw : M.L b z < M.U b z) : GradeOpen M b (fun x => x = z) := by
  intro x c hx hf
  subst x
  have h : M.L b z = M.U b z := hf.1.trans hf.2.symm
  exact False.elim (Std.lt_irrefl (h ▸ hw))

theorem wide_complement_open (M : Model X V) {b : Rat} {z : X}
    (hw : M.L b z < M.U b z) : GradeOpen M b (fun x => x ≠ z) := by
  intro x c hx hf
  have h : M.L b z < c ∨ c < M.U b z := by grind
  rcases h with h | h
  · obtain ⟨l,hlz,hlc⟩ := M.C.dense h
    refine ⟨l,M.C.top,⟨Or.inl hlc,Or.inr rfl⟩,?_⟩
    intro y hy he
    subst y
    have hb := M.C.bot_le (M.L b z)
    rcases hy.1 with h | h <;> grind
  · obtain ⟨u,hcu,huz⟩ := M.C.dense h
    refine ⟨M.C.bot,u,⟨Or.inr rfl,Or.inl hcu⟩,?_⟩
    intro y hy he
    subst y
    have hb := M.C.le_top (M.U b z)
    rcases hy.2 with h | h <;> grind

theorem sharp_preimage_open (M : Model X V) {a b : Rat} (ha : Good a)
    {F : X → X} (h : GradeContinuous M a b F) {A : X → Prop}
    (hA : GradeOpen M b A) : BoxOpen M.C (fun c => A (F (M.j c))) := by
  intro c hc
  obtain ⟨l,u,hi,ho⟩ := h A hA (M.j c) c hc (flat_j M ha c)
  exact ⟨l,u,hi,fun t ht => ho (M.j t) ((fits_flat M (flat_j M ha t)).mpr ht)⟩

theorem axis_flat_of_cont (M : Model X V) {a b : Rat} (ha : Good a) (hb : Good b)
    {F : X → X} (hne : F (M.j M.C.bot) ≠ F (M.j M.C.top))
    (h : GradeContinuous M a b F) : AxisFlat M b F := by
  classical
  intro c
  have hle := M.ordered b hb (F (M.j c))
  by_cases he : M.L b (F (M.j c)) = M.U b (F (M.j c))
  · exact ⟨rfl,he.symm⟩
  · have hw : M.L b (F (M.j c)) < M.U b (F (M.j c)) := by grind
    let A : V → Prop := fun t => F (M.j t) = F (M.j c)
    have hA : BoxOpen M.C A := sharp_preimage_open M ha h (wide_singleton_open M hw)
    have hN : BoxOpen M.C (fun t => ¬ A t) := sharp_preimage_open M ha h (wide_complement_open M hw)
    have hd : ∃ t, ¬ A t := by
      by_cases hp : ∃ t, ¬ A t
      · exact hp
      · exfalso
        have hAll : ∀ t, A t := by grind
        exact hne ((hAll M.C.bot).trans (hAll M.C.top).symm)
    obtain ⟨t,ht⟩ := hd
    exact False.elim (no_clopen_split M.C A hA hN (c := c) (d := t) rfl ht)

theorem axis_cont_of_cont (M : Model X V) {a b : Rat} (ha : Good a)
    {F : X → X} (hf : AxisFlat M b F) (h : GradeContinuous M a b F) :
    BoxCont M.C (AxisVal M b F) := by
  intro c l u hi
  have ho := sharp_preimage_open M ha h (cylinder_open M b l u)
  obtain ⟨p,q,hp,hn⟩ := ho c ((fits_flat M (hf c)).mpr hi)
  obtain ⟨p',q',hp',hs⟩ := shrink_box M.C hp
  exact ⟨p',q',hp',fun t ht ht' => (fits_flat M (hf t)).mp (hn t (hs t ht ht'))⟩

theorem same_flat_membership (M : Model X V) {a : Rat} {x y : X} {c : V}
    (hx : Flat M a x c) (hy : Flat M a y c) {A : X → Prop} (hA : GradeOpen M a A) :
    A x ↔ A y := by
  constructor
  · intro h
    obtain ⟨l,u,hi,ho⟩ := hA x c h hx
    exact ho y ((fits_flat M hy).mpr hi)
  · intro h
    obtain ⟨l,u,hi,ho⟩ := hA y c h hy
    exact ho x ((fits_flat M hx).mpr hi)

theorem flat_fiber_of_cont (M : Model X V) {a b : Rat} (ha : Good a) (hb : Good b)
    {F : X → X} (hf : AxisFlat M b F) (h : GradeContinuous M a b F)
    {x : X} {c : V} (hx : Flat M a x c) : Flat M b (F x) (AxisVal M b F c) := by
  classical
  have hequiv : ∀ A, GradeOpen M b A → (A (F x) ↔ A (F (M.j c))) :=
    fun A hA => same_flat_membership M hx (flat_j M ha c) (h A hA)
  have hle := M.ordered b hb (F x)
  by_cases he : M.L b (F x) = M.U b (F x)
  · let e := M.L b (F x)
    have hfx : Flat M b (F x) e := ⟨rfl,he.symm⟩
    by_cases hval : e = AxisVal M b F c
    · exact hval ▸ hfx
    · obtain ⟨l,u,hi,hn⟩ := box_separates M.C hval
      have hJ := (hequiv (Fits M b l u) (cylinder_open M b l u)).mp ((fits_flat M hfx).mpr hi)
      exact False.elim (hn ((fits_flat M (hf c)).mp hJ))
  · have hw : M.L b (F x) < M.U b (F x) := by grind
    have hEq : F (M.j c) = F x :=
      (hequiv (fun y => y = F x) (wide_singleton_open M hw)).mp rfl
    have hflat : Flat M b (F x) (AxisVal M b F c) := hEq ▸ hf c
    exact False.elim (he (hflat.1.trans hflat.2.symm))

theorem lag_implies_tests (M : Model X V) {d : Rat} (hd : 0 ≤ d)
    {F : X → X} (hne : F (M.j M.C.bot) ≠ F (M.j M.C.top))
    (h : LagBound M d F) : Tests M d F := by
  have axes : ∀ b, Good b → d < b → AxisFlat M b F ∧ BoxCont M.C (AxisVal M b F) := by
    intro b hb hdb
    let a := (b-d)/2
    have ha : Good a := by unfold Good at *; dsimp [a]; grind
    have hab : a+d<b := by dsimp [a]; grind
    have hcont := h a b ha hb hab
    have hf := axis_flat_of_cont M ha hb hne hcont
    exact ⟨hf,axis_cont_of_cont M ha hf hcont⟩
  refine ⟨axes,?_⟩
  intro a b ha hb hab c
  let a' := (a+b-d)/2
  have ha' : Good a' := by unfold Good at *; dsimp [a']; grind
  have haa' : a<a' := by dsimp [a']; grind
  have ha'b : a'+d<b := by dsimp [a']; grind
  have hdb : d<b := by unfold Good at ha; grind
  have hf := (axes b hb hdb).1
  have hcont := h a' b ha' hb ha'b
  exact ⟨flat_fiber_of_cont M ha' hb hf hcont (M.loFlat a a' ha ha' haa' c),
    flat_fiber_of_cont M ha' hb hf hcont (M.hiFlat a a' ha ha' haa' c)⟩

def MonotoneMap (F : X → X) : Prop := ∀ x y, x ≤ y → F x ≤ F y

theorem tests_imply_lag (M : Model X V) {d : Rat} {F : X → X}
    (hm : MonotoneMap F) (h : Tests M d F) : LagBound M d F := by
  intro a b ha hb hab A hA x c hx hflat
  have hdb : d<b := by unfold Good at ha; grind
  have ⟨hf,hfc⟩ := h.1 b hb hdb
  have ⟨hlo,hhi⟩ := h.2 a b ha hb hab c
  have h1 := hm _ _ (M.loBound a ha c x (by rw [hflat.1]; exact le_refl _))
  have h2 := hm _ _ (M.hiBound a ha c x (by rw [hflat.2]; exact le_refl _))
  have hL1 := M.orderL b hb _ _ h1
  have hL2 := M.orderL b hb _ _ h2
  have hU1 := M.orderU b hb _ _ h1
  have hU2 := M.orderU b hb _ _ h2
  have hFx : Flat M b (F x) (AxisVal M b F c) := by
    rw [hlo.1] at hL1; rw [hhi.1] at hL2
    rw [hlo.2] at hU1; rw [hhi.2] at hU2
    exact ⟨le_antisymm hL2 hL1,le_antisymm hU2 hU1⟩
  obtain ⟨l,u,hi,ho⟩ := hA (F x) _ hx hFx
  obtain ⟨p,q,hpq,hbox⟩ := hfc c l u hi
  refine ⟨p,q,hpq,?_⟩
  intro y hy
  have ⟨hp,hq⟩ := inside_bounds M.C hpq
  have hpq' : p≤q := le_trans hp hq
  have hlo' := (h.2 a b ha hb hab p).1
  have hhi' := (h.2 a b ha hb hab q).2
  have ⟨hyl,hyu⟩ := fits_bounds M hy
  have hL := M.orderL b hb _ _ (hm _ _ (M.loBound a ha p y hyl))
  have hU := M.orderU b hb _ _ (hm _ _ (M.hiBound a ha q y hyu))
  rw [hlo'.1] at hL; rw [hhi'.2] at hU
  have hp' := hbox p (le_refl p) hpq'
  have hq' := hbox q hpq' (le_refl q)
  exact ho (F y) ⟨hp'.1.elim (fun hh => Or.inl (lt_of_lt_of_le hh hL)) Or.inr,
    hq'.2.elim (fun hh => Or.inl (lt_of_le_of_lt hU hh)) Or.inr⟩

theorem lag_iff_tests (M : Model X V) {d : Rat} (hd : 0 ≤ d)
    {F : X → X} (hm : MonotoneMap F)
    (hne : F (M.j M.C.bot) ≠ F (M.j M.C.top)) : LagBound M d F ↔ Tests M d F :=
  ⟨lag_implies_tests M hd hne,tests_imply_lag M hm⟩

/-- Endpoint-local upper estimate, using the flat plateau of the multiplier. -/
theorem strong_at_flat (M : Model X V) {a b : Rat} (ha : Good a) (hb : Good b)
    (hab : a ≤ b) {F : X → X} {f : V → V}
    (hc : BoxCont M.C f)
    (hL : ∀ x, M.L b (F x) = f (M.L b x))
    (hU : ∀ x, M.U b (F x) = f (M.U b x)) : GradeContinuous M a b F := by
  intro A hA x c hx hflat
  have h1 := M.nestedL a b ha hb hab x
  have h2 := M.nestedU a b ha hb hab x
  have h3 := M.ordered b hb x
  rw [hflat.1] at h1; rw [hflat.2] at h2
  have hl : M.L b x = c := by grind
  have hu : M.U b x = c := by grind
  have hFx : Flat M b (F x) (f c) := ⟨(hL x).trans (congrArg f hl),(hU x).trans (congrArg f hu)⟩
  obtain ⟨l,u,hi,ho⟩ := hA (F x) _ hx hFx
  obtain ⟨p,q,hpq,hbox⟩ := hc c l u hi
  refine ⟨p,q,hpq,?_⟩
  intro y hy
  have ⟨hyl,hyu⟩ := fits_bounds M hy
  have hl' := le_trans hyl (M.nestedL a b ha hb hab y)
  have hu' := le_trans (M.nestedU a b ha hb hab y) hyu
  have hlU := M.ordered b hb y
  have hp := hbox (M.L b y) hl' (le_trans hlU hu')
  have hq := hbox (M.U b y) (le_trans hl' hlU) hu'
  apply ho (F y)
  exact ⟨by rw [hL]; exact hp.1,by rw [hU]; exact hq.2⟩

/-- Exact defect cut for a continuous strong endpoint translation.
    All rational d >= 0 are allowed; strict grade cuts determine the real defect. -/
theorem strong_translation_lag_iff (M : Model X V) {d : Rat} (hd : 0 ≤ d)
    {F : X → X} {z : X} (T : V → V → V)
    (h0 : F (M.j M.C.bot) = M.j M.C.bot) (h1 : F (M.j M.C.top) = z)
    (hc : ∀ c, BoxCont M.C (fun t => T t c))
    (hL : ∀ b, Good b → ∀ x, M.L b (F x) = T (M.L b x) (M.L b z))
    (hU : ∀ b, Good b → ∀ x, M.U b (F x) = T (M.U b x) (M.U b z)) :
    LagBound M d F ↔ ∀ b, Good b → d < b → ∃ c, Flat M b z c := by
  constructor
  · intro h b hb hdb
    by_cases hz : z = M.j M.C.bot
    · exact ⟨M.C.bot,hz.symm ▸ flat_j M hb M.C.bot⟩
    · have hne : F (M.j M.C.bot) ≠ F (M.j M.C.top) := by rw [h0,h1]; exact Ne.symm hz
      have hf := (lag_implies_tests M hd hne h).1 b hb hdb
      exact ⟨AxisVal M b F M.C.top,h1 ▸ hf.1 M.C.top⟩
  · intro h a b ha hb hab
    have hdb : d < b := by unfold Good at ha; grind
    have hab' : a ≤ b := by grind
    obtain ⟨c,hf⟩ := h b hb hdb
    apply strong_at_flat M ha hb hab' (hc c)
    · intro x; rw [hL b hb x,hf.1]
    · intro x; rw [hU b hb x,hf.2]

/-- The exact P7.1 sharpness conclusion in the rational strict-cut model. -/
theorem strong_translation_continuous_iff (M : Model X V)
    {F : X → X} {z : X} (T : V → V → V)
    (h0 : F (M.j M.C.bot) = M.j M.C.bot) (h1 : F (M.j M.C.top) = z)
    (hc : ∀ c, BoxCont M.C (fun t => T t c))
    (hL : ∀ b, Good b → ∀ x, M.L b (F x) = T (M.L b x) (M.L b z))
    (hU : ∀ b, Good b → ∀ x, M.U b (F x) = T (M.U b x) (M.U b z)) :
    LagBound M 0 F ↔ ∃ c, z = M.j c := by
  rw [strong_translation_lag_iff M (d := 0) (by decide) T h0 h1 hc hL hU]
  constructor
  · intro h
    exact M.sharpness z fun b hb => h b hb hb.1
  · rintro ⟨c,rfl⟩ b hb _
    exact ⟨c,flat_j M hb c⟩

#print axioms no_clopen_split
#print axioms wide_complement_open
#print axioms axis_flat_of_cont
#print axioms flat_fiber_of_cont
#print axioms lag_iff_tests
#print axioms strong_translation_lag_iff
#print axioms strong_translation_continuous_iff

end Hutton78

/-! Concrete endpoint instantiation of the rational-grade cut theorem.
    The chain stands for the entire real unit interval, not merely rational heights.
    The only analytic instantiation assumptions are completeness, density, order,
    reflection x -> 1-x and a coinitial rational-grade embedding. -/
namespace Hutton78
open Std
open Classical
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

universe v
variable {V : Type v} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]

structure UnitChain (V : Type v) [LE V] [LT V] where
  C : Chain V
  neg : V → V
  neg_invol : ∀ x, neg (neg x) = x
  neg_lt : ∀ x y, x < y → neg y < neg x
  neg_bot : neg C.bot = C.top
  neg_top : neg C.top = C.bot
  mid : V
  mid_pos : C.bot < mid
  mid_lt : mid < C.top
  neg_mid : neg mid = mid
  emb : Rat → V
  emb_pos : ∀ a, Good a → C.bot < emb a
  emb_mid : ∀ a, Good a → emb a < mid
  emb_lt : ∀ a b, Good a → Good b → a < b → emb a < emb b
  small : ∀ x y, C.bot < x → C.bot < y → ∃ a, Good a ∧ emb a ≤ x ∧ emb a ≤ y
  between : ∀ x y, x < y → y ≤ mid → ∃ a, Good a ∧ x < emb a ∧ emb a < y

variable (G : UnitChain V)

theorem UnitChain.neg_le {x y : V} (h : x ≤ y) : G.neg y ≤ G.neg x := by
  by_cases he : x=y
  · rw [he]
    exact le_refl _
  · exact le_of_lt (G.neg_lt x y (by grind))

theorem UnitChain.emb_le {a b : Rat} (ha : Good a) (hb : Good b) (h : a ≤ b) :
    G.emb a ≤ G.emb b := by
  by_cases he : a=b
  · rw [he]
    exact le_refl _
  · exact le_of_lt (G.emb_lt a b ha hb (by grind))

theorem UnitChain.emb_neg_mid {a : Rat} (ha : Good a) : G.mid < G.neg (G.emb a) := by
  have h := G.neg_lt _ _ (G.emb_mid a ha)
  rw [G.neg_mid] at h
  exact h

theorem UnitChain.emb_neg_lt_top {a : Rat} (ha : Good a) : G.neg (G.emb a) < G.C.top := by
  have h := G.neg_lt _ _ (G.emb_pos a ha)
  rw [G.neg_bot] at h
  exact h

/-- Source endpoint E, extended at grade zero by the harmless value top.
    The left-limit condition is the order-theoretic infimum characterization. -/
structure Endpoint (G : UnitChain V) where
  E : V → V
  zero : E G.C.bot = G.C.top
  anti : ∀ x y, x ≤ y → E y ≤ E x
  left : ∀ a, G.C.bot < a → ∀ t, E a < t →
    ∃ b, G.C.bot < b ∧ b < a ∧ E b < t

namespace Endpoint

variable {G}

instance : LE (Endpoint G) := ⟨fun x y => ∀ a, x.E a ≤ y.E a⟩

theorem order_apply {x y : Endpoint G} (h : x ≤ y) (a : V) : x.E a ≤ y.E a := h a

theorem ext {x y : Endpoint G} (h : ∀ a, x.E a = y.E a) : x = y := by
  cases x with
  | mk Ex xz xa xl =>
    cases y with
    | mk Ey yz ya yl =>
      have hE : Ex=Ey := funext h
      subst Ey
      rfl

/-- Literal second endpoint S(a)=sup_{g>1-a} E(g). -/
noncomputable def S (x : Endpoint G) (a : V) : V :=
  G.C.sup (fun t => ∃ g, G.neg a < g ∧ x.E g = t)

theorem le_S (x : Endpoint G) {a g : V} (h : G.neg a < g) : x.E g ≤ x.S a :=
  G.C.le_sup ⟨g,h,rfl⟩

theorem S_le (x : Endpoint G) {a t : V} (h : ∀ g, G.neg a < g → x.E g ≤ t) :
    x.S a ≤ t := by
  apply G.C.sup_le
  rintro v ⟨g,hg,rfl⟩
  exact h g hg

theorem S_anti_tail (x : Endpoint G) {a g : V} (h : g ≤ G.neg a) : x.S a ≤ x.E g :=
  x.S_le fun t ht => x.anti g t (le_trans h (le_of_lt ht))

theorem S_mono_grade (x : Endpoint G) {a b : V} (h : a ≤ b) : x.S a ≤ x.S b :=
  x.S_le fun g hg => x.le_S (lt_of_le_of_lt (G.neg_le h) hg)

theorem S_mono_endpoint {x y : Endpoint G} (h : x ≤ y) (a : V) : x.S a ≤ y.S a :=
  x.S_le fun g hg => le_trans (h g) (y.le_S hg)

theorem S_le_E (x : Endpoint G) {a : Rat} (ha : Good a) :
    x.S (G.emb a) ≤ x.E (G.emb a) :=
  x.S_anti_tail (le_of_lt (lt_trans (G.emb_mid a ha) (G.emb_neg_mid ha)))

variable (G)

/-- Sharp elements, including the bottom and top. -/
noncomputable def sharp (c : V) : Endpoint G := by
  classical
  refine ⟨fun a => if a=G.C.bot then G.C.top else c,by simp,?_,?_⟩
  · intro a b hab
    by_cases ha : a=G.C.bot
    · rw [ite_eq_left ha]
      exact G.C.le_top _
    · have hb : b≠G.C.bot := by
        intro h
        rw [h] at hab
        exact ha (le_antisymm hab (G.C.bot_le a))
      simp only [ite_eq_right ha,ite_eq_right hb]
      exact le_refl _
  · intro a ha t ht
    have hne : a≠G.C.bot := by grind
    rw [ite_eq_right hne] at ht
    obtain ⟨b,hb,hba⟩ := G.C.dense ha
    have hbne : b≠G.C.bot := by grind
    exact ⟨b,hb,hba,by rw [ite_eq_right hbne]; exact ht⟩

theorem sharp_E (c : V) {a : V} (ha : G.C.bot < a) : (sharp G c).E a = c := by
  classical
  have hne : a≠G.C.bot := by grind
  simp [sharp,hne]

theorem sharp_S (c : V) {a : Rat} (ha : Good a) : (sharp G c).S (G.emb a) = c := by
  apply le_antisymm
  · apply S_le
    intro g hg
    rw [sharp_E G c (lt_of_le_of_lt (G.C.bot_le _) hg)]
    exact le_refl _
  · have h := (sharp G c).le_S (G.emb_neg_lt_top ha)
    have hp := lt_trans G.mid_pos G.mid_lt
    rw [sharp_E G c hp] at h
    exact h

theorem sharp_bounds (x : Endpoint G) : sharp G G.C.bot ≤ x ∧ x ≤ sharp G G.C.top := by
  constructor <;> intro a
  · by_cases ha : a=G.C.bot
    · rw [ha,(sharp G G.C.bot).zero,x.zero]
      exact le_refl _
    · have hp : G.C.bot<a := by have h := G.C.bot_le a; grind
      rw [sharp_E G _ hp]
      exact G.C.bot_le _
  · by_cases ha : a=G.C.bot
    · rw [ha,(sharp G G.C.top).zero,x.zero]
      exact le_refl _
    · have hp : G.C.bot<a := by have h := G.C.bot_le a; grind
      rw [sharp_E G _ hp]
      exact G.C.le_top _

/-- A lower one-jump envelope with positive cut 1-a. -/
noncomputable def lower (a : Rat) (c : V) : Endpoint G := by
  classical
  let q := G.neg (G.emb a)
  refine ⟨fun t => if t=G.C.bot then G.C.top else if t≤q then c else G.C.bot,by simp,?_,?_⟩
  · intro x y hxy
    by_cases hx : x=G.C.bot
    · rw [ite_eq_left hx]
      exact G.C.le_top _
    · have hy : y≠G.C.bot := by
        intro h; rw [h] at hxy; exact hx (le_antisymm hxy (G.C.bot_le x))
      simp only [ite_eq_right hx,ite_eq_right hy]
      by_cases hyq : y≤q
      · have hxq := le_trans hxy hyq
        simp [hyq,hxq,le_refl]
      · rw [ite_eq_right hyq]
        exact G.C.bot_le _
  · intro t ht v hv
    have htne : t≠G.C.bot := by grind
    rw [ite_eq_right htne] at hv
    by_cases htq : t≤q
    · rw [ite_eq_left htq] at hv
      obtain ⟨b,hb,hbt⟩ := G.C.dense ht
      have hbne : b≠G.C.bot := by grind
      have hbq := le_trans (le_of_lt hbt) htq
      exact ⟨b,hb,hbt,by rw [ite_eq_right hbne,ite_eq_left hbq]; exact hv⟩
    · rw [ite_eq_right htq] at hv
      have hqt : q<t := by grind
      obtain ⟨b,hqb,hbt⟩ := G.C.dense hqt
      have hb := lt_of_le_of_lt (G.C.bot_le q) hqb
      have hbne : b≠G.C.bot := by grind
      exact ⟨b,hb,hbt,by rw [ite_eq_right hbne,ite_eq_right (by grind : ¬b≤q)]; exact hv⟩

/-- An upper one-jump envelope with cut a. -/
noncomputable def upper (a : Rat) (c : V) : Endpoint G := by
  classical
  let q := G.emb a
  refine ⟨fun t => if t≤q then G.C.top else c,?_,?_,?_⟩
  · rw [ite_eq_left (G.C.bot_le q)]
  · intro x y hxy
    by_cases hxq : x≤q
    · rw [ite_eq_left hxq]
      exact G.C.le_top _
    · have hyq : ¬ y≤q := fun h => hxq (le_trans hxy h)
      simp [hxq,hyq,le_refl]
  · intro t ht v hv
    by_cases htq : t≤q
    · rw [ite_eq_left htq] at hv
      exact False.elim ((Std.not_lt.mpr (G.C.le_top v)) hv)
    · rw [ite_eq_right htq] at hv
      have hqt : q<t := by grind
      obtain ⟨b,hqb,hbt⟩ := G.C.dense hqt
      have hb := lt_of_le_of_lt (G.C.bot_le q) hqb
      exact ⟨b,hb,hbt,by rw [ite_eq_right (by grind : ¬b≤q)]; exact hv⟩

theorem lower_E {a : Rat} (c : V) {g : V} (hg : G.C.bot < g) :
    (lower G a c).E g = if g≤G.neg (G.emb a) then c else G.C.bot := by
  classical
  have hne : g≠G.C.bot := by grind
  simp [lower,hne]

theorem upper_E (a : Rat) (c g : V) :
    (upper G a c).E g = if g≤G.emb a then G.C.top else c := by
  classical
  rfl

theorem lower_flat {a b : Rat} (ha : Good a) (hb : Good b) (hab : a<b) (c : V) :
    (lower G a c).S (G.emb b) = c ∧ (lower G a c).E (G.emb b) = c := by
  classical
  have hcut : G.emb b ≤ G.neg (G.emb a) :=
    le_of_lt (lt_trans (G.emb_mid b hb) (G.emb_neg_mid ha))
  constructor
  · apply le_antisymm
    · apply S_le
      intro g hg
      rw [lower_E G c (lt_of_le_of_lt (G.C.bot_le _) hg)]
      split <;> first | exact le_refl _ | exact G.C.bot_le _
    · have h := G.neg_lt _ _ (G.emb_lt a b ha hb hab)
      obtain ⟨g,hg,hga⟩ := G.C.dense h
      have hs := (lower G a c).le_S hg
      rw [lower_E G c (lt_of_le_of_lt (G.C.bot_le _) hg),ite_eq_left (le_of_lt hga)] at hs
      exact hs
  · rw [lower_E G c (G.emb_pos b hb),ite_eq_left hcut]

theorem upper_flat {a b : Rat} (ha : Good a) (hb : Good b) (hab : a<b) (c : V) :
    (upper G a c).S (G.emb b) = c ∧ (upper G a c).E (G.emb b) = c := by
  classical
  have hcut : G.emb a < G.neg (G.emb b) := lt_trans (G.emb_mid a ha) (G.emb_neg_mid hb)
  constructor
  · apply le_antisymm
    · apply S_le
      intro g hg
      have hlt := lt_trans hcut hg
      rw [upper_E,ite_eq_right (by grind : ¬g≤G.emb a)]
      exact le_refl _
    · have hs := (upper G a c).le_S (G.emb_neg_lt_top hb)
      have hlt := lt_trans hcut (G.emb_neg_lt_top hb)
      rw [upper_E,ite_eq_right (by grind : ¬G.C.top≤G.emb a)] at hs
      exact hs
  · have hlt := G.emb_lt a b ha hb hab
    rw [upper_E,ite_eq_right (by grind : ¬G.emb b≤G.emb a)]

theorem lower_bound {a : Rat} {c : V} {x : Endpoint G} (h : c≤x.S (G.emb a)) :
    lower G a c≤x := by
  classical
  intro g
  by_cases hg : g=G.C.bot
  · rw [hg,(lower G a c).zero,x.zero]
    exact le_refl _
  · have hp : G.C.bot<g := by have h := G.C.bot_le g; grind
    rw [lower_E G c hp]
    split
    · exact le_trans h (x.S_anti_tail (by assumption))
    · exact G.C.bot_le _

theorem upper_bound {a : Rat} {c : V} {x : Endpoint G} (h : x.E (G.emb a)≤c) :
    x≤upper G a c := by
  classical
  intro g
  rw [upper_E]
  split
  · exact G.C.le_top _
  · rename_i hn
    exact le_trans (x.anti _ _ (by grind)) h

theorem plateau_value (x : Endpoint G) {a : Rat} {c g : V}
    (hL : x.S (G.emb a)=c) (hU : x.E (G.emb a)=c)
    (hg1 : G.emb a≤g) (hg2 : g≤G.neg (G.emb a)) : x.E g=c := by
  have hl := x.S_anti_tail hg2
  have hu := x.anti _ _ hg1
  rw [hL] at hl
  rw [hU] at hu
  exact le_antisymm hu hl

theorem all_flat_sharp (x : Endpoint G)
    (h : ∀ a, Good a → ∃ c, x.S (G.emb a)=c ∧ x.E (G.emb a)=c) :
    ∃ c, x=sharp G c := by
  let c := x.E G.mid
  have interior : ∀ g, G.C.bot<g → g<G.C.top → x.E g=c := by
    intro g hg hg'
    have hng : G.C.bot<G.neg g := by
      have h := G.neg_lt _ _ hg'
      rw [G.neg_top] at h
      exact h
    obtain ⟨a,ha,ha1,ha2⟩ := G.small g (G.neg g) hg hng
    obtain ⟨d,hL,hU⟩ := h a ha
    have hg2 := G.neg_le ha2
    rw [G.neg_invol] at hg2
    have he := plateau_value G x hL hU ha1 hg2
    have hm := plateau_value G x hL hU (le_of_lt (G.emb_mid a ha)) (le_of_lt (G.emb_neg_mid ha))
    exact he.trans hm.symm
  have top_eq : x.E G.C.top=c := by
    have hle := x.anti _ _ (le_of_lt G.mid_lt)
    by_cases he : x.E G.C.top=c
    · exact he
    · have hlt : x.E G.C.top<c := by dsimp [c] at *; grind
      obtain ⟨b,hb,hbt,hbc⟩ := x.left G.C.top (lt_trans G.mid_pos G.mid_lt) c hlt
      rw [interior b hb hbt] at hbc
      exact False.elim (Std.lt_irrefl hbc)
  refine ⟨c,ext ?_⟩
  intro g
  by_cases hg : g=G.C.bot
  · rw [hg,x.zero,(sharp G c).zero]
  · have hp : G.C.bot<g := by have h := G.C.bot_le g; grind
    rw [sharp_E G c hp]
    by_cases ht : g=G.C.top
    · rw [ht,top_eq]
    · have hlt : g<G.C.top := by have h := G.C.le_top g; grind
      exact interior g hp hlt

end Endpoint

/-- Every field of the abstract model is now supplied by literal endpoints. -/
noncomputable def endpointModel : Model (Endpoint G) V where
  C := G.C
  L a x := x.S (G.emb a)
  U a x := x.E (G.emb a)
  j := Endpoint.sharp G
  lo := Endpoint.lower G
  hi := Endpoint.upper G
  ordered a ha x := x.S_le_E ha
  nestedL a b ha hb hab x := x.S_mono_grade (G.emb_le ha hb hab)
  nestedU a b ha hb hab x := x.anti _ _ (G.emb_le ha hb hab)
  orderL a _ x y h := Endpoint.S_mono_endpoint h (G.emb a)
  orderU a _ _ _ h := h (G.emb a)
  jL a ha c := Endpoint.sharp_S G c ha
  jU a ha c := Endpoint.sharp_E G c (G.emb_pos a ha)
  loFlat _ _ ha hb hab c := Endpoint.lower_flat G ha hb hab c
  hiFlat _ _ ha hb hab c := Endpoint.upper_flat G ha hb hab c
  loBound _ _ _ _ h := Endpoint.lower_bound G h
  hiBound _ _ _ _ h := Endpoint.upper_bound G h
  bounds x := Endpoint.sharp_bounds G x
  sharpness x h := Endpoint.all_flat_sharp G x h

/-- The nonconstant monotone-map theorem on the actual endpoint model. -/
theorem endpoint_lag_iff_tests {d : Rat} (hd : 0≤d) {F : Endpoint G → Endpoint G}
    (hm : MonotoneMap F)
    (hne : F (Endpoint.sharp G G.C.bot) ≠ F (Endpoint.sharp G G.C.top)) :
    LagBound (endpointModel G) d F ↔ Tests (endpointModel G) d F :=
  lag_iff_tests (endpointModel G) hd hm hne

/-- Complete P7.1 defect cut for any actual strong endpoint translation. -/
theorem endpoint_strong_lag_iff {d : Rat} (hd : 0≤d) {F : Endpoint G → Endpoint G}
    {z : Endpoint G} (T : V → V → V)
    (h0 : F (Endpoint.sharp G G.C.bot) = Endpoint.sharp G G.C.bot)
    (h1 : F (Endpoint.sharp G G.C.top) = z)
    (hc : ∀ c, BoxCont G.C (fun t => T t c))
    (hS : ∀ b, Good b → ∀ x, (F x).S (G.emb b) = T (x.S (G.emb b)) (z.S (G.emb b)))
    (hE : ∀ b, Good b → ∀ x, (F x).E (G.emb b) = T (x.E (G.emb b)) (z.E (G.emb b))) :
    LagBound (endpointModel G) d F ↔ ∀ b, Good b → d<b → z.S (G.emb b)=z.E (G.emb b) := by
  rw [strong_translation_lag_iff (endpointModel G) hd T h0 h1 hc hS hE]
  constructor
  · intro h b hb hdb
    obtain ⟨c,hf⟩ := h b hb hdb
    exact hf.1.trans hf.2.symm
  · intro h b hb hdb
    exact ⟨z.E (G.emb b),h b hb hdb,rfl⟩

theorem endpoint_strong_continuous_iff {F : Endpoint G → Endpoint G}
    {z : Endpoint G} (T : V → V → V)
    (h0 : F (Endpoint.sharp G G.C.bot) = Endpoint.sharp G G.C.bot)
    (h1 : F (Endpoint.sharp G G.C.top) = z)
    (hc : ∀ c, BoxCont G.C (fun t => T t c))
    (hS : ∀ b, Good b → ∀ x, (F x).S (G.emb b) = T (x.S (G.emb b)) (z.S (G.emb b)))
    (hE : ∀ b, Good b → ∀ x, (F x).E (G.emb b) = T (x.E (G.emb b)) (z.E (G.emb b))) :
    LagBound (endpointModel G) 0 F ↔ ∃ c, z=Endpoint.sharp G c :=
  strong_translation_continuous_iff (endpointModel G) T h0 h1 hc hS hE

#print axioms Endpoint.all_flat_sharp
#print axioms endpointModel
#print axioms endpoint_lag_iff_tests
#print axioms endpoint_strong_lag_iff
#print axioms endpoint_strong_continuous_iff

end
end Hutton78

/-! A literal continuous scalar t-norm lifting on the complete endpoint chain.
    Strong endpoint identities and translation boundary laws are derived, not axioms. -/
namespace Hutton78
open Std
open Classical
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

universe v
variable {V : Type v} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]

/-- Continuity of a monotone scalar section at the supremum of a nonempty set. -/
theorem section_sup_le (C : Chain V) {P : V → Prop} (hn : ∃ t, P t)
    {f : V → V} (hf : ∀ x y, x≤y → f x≤f y) (hc : BoxCont C f)
    {r : V} (h : ∀ t, P t → f t≤r) : f (C.sup P)≤r := by
  by_cases he : f (C.sup P)≤r
  · exact he
  · exfalso
    let s := C.sup P
    have hr : r<f s := by dsimp [s]; grind
    obtain ⟨l,hrl,hls⟩ := C.dense hr
    have hlne : l≠C.bot := by have hb:=C.bot_le r; grind
    obtain ⟨p,q,hpq,hbox⟩ := hc s l C.top ⟨Or.inl hls,Or.inr rfl⟩
    have ⟨hp,hq⟩ := inside_bounds C hpq
    have hex : ∃ t, P t ∧ p≤t := by
      rcases hpq.1 with hps | hpbot
      · by_cases hEx : ∃ t, P t ∧ p<t
        · obtain ⟨t,ht,hpt⟩ := hEx
          exact ⟨t,ht,le_of_lt hpt⟩
        · exfalso
          have hsup : C.sup P≤p := C.sup_le fun t ht => by
            apply Std.not_lt.mp
            intro hh
            exact hEx ⟨t,ht,hh⟩
          exact (Std.not_lt.mpr hsup) hps
      · obtain ⟨t,ht⟩ := hn
        exact ⟨t,ht,by rw [hpbot]; exact C.bot_le _⟩
    obtain ⟨t,ht,hpt⟩ := hex
    have htq := le_trans (C.le_sup ht) hq
    have hfi := hbox t hpt htq
    rcases hfi.1 with hh | hh
    · have hft := h t ht
      grind
    · exact hlne hh

/-- A continuous scalar function has an upper input neighborhood below a
    strict output threshold, including the boundary input top. -/
theorem section_upper (C : Chain V) {f : V → V} (hc : BoxCont C f)
    {x r : V} (h : f x<r) : ∃ p, x≤p ∧ (x<p ∨ p=C.top) ∧ f p<r := by
  obtain ⟨u,hfu,hur⟩ := C.dense h
  have hune : u≠C.top := by have hb:=C.le_top r; grind
  obtain ⟨l,p,hp,hbox⟩ := hc x C.bot u ⟨Or.inr rfl,Or.inl hfu⟩
  have ⟨hl,hxp⟩ := inside_bounds C hp
  have hfp := hbox p (le_trans hl hxp) (le_refl p)
  refine ⟨p,hxp,hp.2,?_⟩
  rcases hfp.2 with hh | hh
  · exact lt_trans hh hur
  · exact False.elim (hune hh)

structure ScalarTNorm (G : UnitChain V) where
  T : V → V → V
  mono : ∀ x y z w, x≤z → y≤w → T x y≤T z w
  comm : ∀ x y, T x y=T y x
  assoc : ∀ x y z, T (T x y) z=T x (T y z)
  unit : ∀ x, T x G.C.top=x
  cont : ∀ c, BoxCont G.C (fun t => T t c)

variable {G : UnitChain V} (T : ScalarTNorm G)

theorem ScalarTNorm.zero (x : V) : T.T G.C.bot x=G.C.bot := by
  apply le_antisymm
  · have h := T.mono G.C.bot x G.C.bot G.C.top (le_refl _) (G.C.le_top x)
    rw [T.unit] at h
    exact h
  · exact G.C.bot_le _

theorem ScalarTNorm.cont_right (x : V) : BoxCont G.C (fun t => T.T x t) := by
  have he : (fun t => T.T x t) = (fun t => T.T t x) := funext (T.comm x)
  rw [he]
  exact T.cont x

/-- Literal pointwise strong lifting of the first endpoints. -/
def ScalarTNorm.lift (x z : Endpoint G) : Endpoint G := by
  refine ⟨fun a => T.T (x.E a) (z.E a),?_,?_,?_⟩
  · rw [x.zero,z.zero,T.unit]
  · intro a b hab
    exact T.mono _ _ _ _ (x.anti _ _ hab) (z.anti _ _ hab)
  · intro a ha r hr
    obtain ⟨p,hp,hpa,hpr⟩ := section_upper G.C (T.cont (z.E a)) hr
    obtain ⟨q,hq,hqa,hqr⟩ := section_upper G.C (T.cont_right p) hpr
    have prev (w : Endpoint G) (s : V) (hs : w.E a<s ∨ s=G.C.top) :
        ∃ b, G.C.bot<b ∧ b<a ∧ w.E b≤s := by
      rcases hs with hh | hh
      · obtain ⟨b,hb,hba,hbs⟩ := w.left a ha s hh
        exact ⟨b,hb,hba,le_of_lt hbs⟩
      · obtain ⟨b,hb,hba⟩ := G.C.dense ha
        exact ⟨b,hb,hba,by rw [hh]; exact G.C.le_top _⟩
    obtain ⟨b,hb,hba,hbp⟩ := prev x p hpa
    obtain ⟨c,hc,hca,hcq⟩ := prev z q hqa
    rcases (Std.le_total (a:=b) (b:=c)) with hbc | hcb
    · have hxc := le_trans (x.anti b c hbc) hbp
      exact ⟨c,hc,hca,lt_of_le_of_lt (T.mono _ _ _ _ hxc hcq) hqr⟩
    · have hzb := le_trans (z.anti c b hcb) hcq
      exact ⟨b,hb,hba,lt_of_le_of_lt (T.mono _ _ _ _ hbp hzb) hqr⟩

theorem ScalarTNorm.lift_E (x z : Endpoint G) (a : V) :
    (T.lift x z).E a=T.T (x.E a) (z.E a) := rfl

theorem ScalarTNorm.lift_S (x z : Endpoint G) {a : V} (ha : G.C.bot<a) :
    (T.lift x z).S a=T.T (x.S a) (z.S a) := by
  apply le_antisymm
  · apply Endpoint.S_le
    intro g hg
    exact T.mono _ _ _ _ (x.le_S hg) (z.le_S hg)
  · let r := (T.lift x z).S a
    let P (w : Endpoint G) : V→Prop := fun t => ∃ g, G.neg a<g ∧ w.E g=t
    have htop : G.neg a<G.C.top := by
      have h := G.neg_lt _ _ ha
      rw [G.neg_bot] at h
      exact h
    have nonempty (w : Endpoint G) : ∃ t, P w t := ⟨w.E G.C.top,G.C.top,htop,rfl⟩
    have hpair : ∀ g h, G.neg a<g → G.neg a<h → T.T (x.E g) (z.E h)≤r := by
      intro g h hg hh
      rcases (Std.le_total (a:=g) (b:=h)) with hgh | hhg
      · exact le_trans (T.mono _ _ _ _ (le_refl _) (z.anti g h hgh)) ((T.lift x z).le_S hg)
      · exact le_trans (T.mono _ _ _ _ (x.anti h g hhg) (le_refl _)) ((T.lift x z).le_S hh)
    have hg : ∀ t, P x t → T.T t (z.S a)≤r := by
      rintro t ⟨g,hg,rfl⟩
      apply section_sup_le G.C (nonempty z) (f := fun u => T.T (x.E g) u)
        (fun u v huv => T.mono _ _ _ _ (le_refl _) huv) (T.cont_right _)
      rintro u ⟨h,hh,rfl⟩
      exact hpair g h hg hh
    exact section_sup_le G.C (nonempty x) (f := fun t => T.T t (z.S a))
      (fun u v huv => T.mono _ _ _ _ huv (le_refl _)) (T.cont _) hg

theorem ScalarTNorm.lift_bot (z : Endpoint G) :
    T.lift (Endpoint.sharp G G.C.bot) z = Endpoint.sharp G G.C.bot := by
  apply Endpoint.ext
  intro a
  by_cases ha : a=G.C.bot
  · rw [ha,(T.lift _ _).zero,(Endpoint.sharp G G.C.bot).zero]
  · have hp : G.C.bot<a := by have h:=G.C.bot_le a; grind
    rw [T.lift_E,Endpoint.sharp_E G _ hp,T.zero]

theorem ScalarTNorm.lift_top (z : Endpoint G) :
    T.lift (Endpoint.sharp G G.C.top) z=z := by
  apply Endpoint.ext
  intro a
  by_cases ha : a=G.C.bot
  · rw [ha,(T.lift _ _).zero,z.zero]
  · have hp : G.C.bot<a := by have h:=G.C.bot_le a; grind
    rw [T.lift_E,Endpoint.sharp_E G _ hp,T.comm,T.unit]

theorem ScalarTNorm.lift_comm (x z : Endpoint G) : T.lift x z=T.lift z x :=
  Endpoint.ext fun a => T.comm (x.E a) (z.E a)

theorem ScalarTNorm.lift_assoc (x y z : Endpoint G) :
    T.lift (T.lift x y) z = T.lift x (T.lift y z) :=
  Endpoint.ext fun a => T.assoc (x.E a) (y.E a) (z.E a)

theorem ScalarTNorm.lift_mono (z : Endpoint G) : MonotoneMap (fun x => T.lift x z) :=
  fun _ _ h a => T.mono _ _ _ _ (h a) (le_refl _)

/-- The original strong lifting is constructed, including both endpoint families. -/
theorem actual_strong_lag_iff (z : Endpoint G) {d : Rat} (hd : 0≤d) :
    LagBound (endpointModel G) d (fun x => T.lift x z) ↔
    ∀ b, Good b → d<b → z.S (G.emb b)=z.E (G.emb b) :=
  endpoint_strong_lag_iff G hd T.T (T.lift_bot z) (T.lift_top z) T.cont
    (fun b hb x => T.lift_S x z (G.emb_pos b hb)) (fun b _ x => T.lift_E x z (G.emb b))

theorem actual_strong_continuous_iff (z : Endpoint G) :
    LagBound (endpointModel G) 0 (fun x => T.lift x z) ↔ ∃ c, z=Endpoint.sharp G c :=
  endpoint_strong_continuous_iff G T.T (T.lift_bot z) (T.lift_top z) T.cont
    (fun b hb x => T.lift_S x z (G.emb_pos b hb)) (fun b _ x => T.lift_E x z (G.emb b))

#print axioms section_sup_le
#print axioms ScalarTNorm.lift
#print axioms ScalarTNorm.lift_S
#print axioms ScalarTNorm.lift_assoc
#print axioms actual_strong_lag_iff
#print axioms actual_strong_continuous_iff

end
end Hutton78

/-! Literal Shi D and openness, with the strict-cut equivalence proved.
    Real instantiation: V=[0,1], gap(p,q)=max(p-q,0), shift(d,t)=min(1,t+d)
    for d>=0. These numerical laws are listed explicitly, not topology axioms. -/
namespace Hutton78
open Std
open Classical
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

universe v
variable {V : Type v} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]

noncomputable def Chain.inf (C : Chain V) (P : V → Prop) : V :=
  C.sup (fun t => ∀ x, P x → t≤x)

theorem Chain.inf_le (C : Chain V) {P : V → Prop} {x : V} (hx : P x) : C.inf P≤x :=
  C.sup_le fun _ h => h x hx

theorem Chain.le_inf (C : Chain V) {P : V → Prop} {x : V} (hx : ∀ t, P t → x≤t) :
    x≤C.inf P := C.le_sup hx

theorem Chain.lt_sup_witness (C : Chain V) {P : V → Prop} {x : V} (h : x<C.sup P) :
    ∃ t, P t ∧ x<t := by
  by_cases he : ∃ t, P t ∧ x<t
  · exact he
  · exfalso
    have hub : ∀ t, P t → t≤x := by
      intro t ht
      apply Std.not_lt.mp
      intro hh
      exact he ⟨t,ht,hh⟩
    exact (Std.not_lt.mpr (C.sup_le hub)) h

theorem Chain.inf_empty (C : Chain V) {P : V→Prop} (h : ∀ x, ¬ P x) : C.inf P=C.top :=
  le_antisymm (C.le_top _) (C.le_inf fun x hx => False.elim (h x hx))

structure GapData (G : UnitChain V) where
  gap : V → V → V
  positive : ∀ p q, G.C.bot<gap p q ↔ q<p
  mono : ∀ p q p' q', p≤p' → q'≤q → gap p q≤gap p' q'
  near : ∀ c r, G.C.bot<r → ∃ l u, Inside G.C l u c ∧
    ∀ t, Inside G.C l u t → gap t c<r ∧ gap c t<r

variable {G : UnitChain V} (K : GapData G)

theorem GapData.gap_zero {p q : V} (h : p≤q) : K.gap p q=G.C.bot := by
  have hn : ¬ G.C.bot<K.gap p q := fun hh => (Std.not_lt.mpr h) ((K.positive p q).mp hh)
  exact le_antisymm (Std.not_lt.mp hn) (G.C.bot_le _)

def Sep (a : V) (x y : Endpoint G) (r : V) : Prop :=
  r≤K.gap (x.E a) (y.S a) ∨ r≤K.gap (y.E a) (x.S a)

theorem sep_symm {a r : V} {x y : Endpoint G} (h : Sep K a x y r) : Sep K a y x r :=
  h.elim Or.inr Or.inl

theorem sep_anti {a b r : V} {x y : Endpoint G} (hab : a≤b) (h : Sep K b x y r) : Sep K a x y r := by
  rcases h with h | h
  · exact Or.inl (le_trans h (K.mono _ _ _ _ (x.anti _ _ hab) (y.S_mono_grade hab)))
  · exact Or.inr (le_trans h (K.mono _ _ _ _ (y.anti _ _ hab) (x.S_mono_grade hab)))

def FixedOpen (a : V) (A : Endpoint G → Prop) : Prop :=
  ∀ x, A x → ∃ r, G.C.bot<r ∧ ∀ y, ¬ A y → Sep K a x y r

theorem common_radius {r s : V} (hr : G.C.bot<r) (hs : G.C.bot<s) :
    ∃ t, G.C.bot<t ∧ t≤r ∧ t≤s := by
  rcases (Std.le_total (a:=r) (b:=s)) with h | h
  · exact ⟨r,hr,le_refl _,h⟩
  · exact ⟨s,hs,h,le_refl _⟩

theorem wide_separation {a : Rat} (ha : Good a) {x : Endpoint G}
    (hw : x.S (G.emb a)<x.E (G.emb a)) :
    ∃ r, G.C.bot<r ∧ ∀ y, Sep K (G.emb a) x y r := by
  obtain ⟨c,hc1,hc2⟩ := G.C.dense hw
  obtain ⟨r,hr,hr1,hr2⟩ := common_radius
    ((K.positive (x.E (G.emb a)) c).mpr hc2)
    ((K.positive c (x.S (G.emb a))).mpr hc1)
  refine ⟨r,hr,?_⟩
  intro y
  by_cases hy : y.S (G.emb a)≤c
  · exact Or.inl (le_trans hr1 (K.mono _ _ _ _ (le_refl _) hy))
  · have hc : c≤y.E (G.emb a) := le_trans (by grind : c≤y.S (G.emb a)) (y.S_le_E ha)
    exact Or.inr (le_trans hr2 (K.mono _ _ _ _ hc (le_refl _)))

theorem fits_endpoints {a : Rat} (ha : Good a) {l u : V} {y : Endpoint G}
    (h : Fits (endpointModel G) a l u y) :
    Inside G.C l u (y.S (G.emb a)) ∧ Inside G.C l u (y.E (G.emb a)) := by
  have hle := y.S_le_E ha
  exact ⟨⟨h.1,h.2.elim (fun h => Or.inl (lt_of_le_of_lt hle h)) Or.inr⟩,
    ⟨h.1.elim (fun h => Or.inl (lt_of_lt_of_le h hle)) Or.inr,h.2⟩⟩

theorem radius_for_box {a : Rat} {x : Endpoint G} {c l u : V}
    (hx : Flat (endpointModel G) a x c) (hi : Inside G.C l u c) :
    ∃ r, G.C.bot<r ∧ ∀ y, ¬ Sep K (G.emb a) x y r → Fits (endpointModel G) a l u y := by
  let rL := if l=G.C.bot then G.C.top else K.gap c l
  let rU := if u=G.C.top then G.C.top else K.gap u c
  have htop := lt_trans G.mid_pos G.mid_lt
  have hL : G.C.bot<rL := by
    dsimp [rL]
    split
    · exact htop
    · rename_i hn
      exact (K.positive c l).mpr (hi.1.elim id (fun h => False.elim (hn h)))
  have hU : G.C.bot<rU := by
    dsimp [rU]
    split
    · exact htop
    · rename_i hn
      exact (K.positive u c).mpr (hi.2.elim id (fun h => False.elim (hn h)))
  obtain ⟨r,hr,hrL,hrU⟩ := common_radius hL hU
  refine ⟨r,hr,?_⟩
  intro y hn
  constructor
  · by_cases hl : l=G.C.bot
    · exact Or.inr hl
    · apply Or.inl
      by_cases hh : l<y.S (G.emb a)
      · exact hh
      · exfalso
        have hyl : y.S (G.emb a)≤l := Std.not_lt.mp hh
        have hrl : r≤K.gap c l := by simpa [rL,hl] using hrL
        apply hn
        apply Or.inl
        change r≤K.gap (x.E (G.emb a)) (y.S (G.emb a))
        have hxc : x.E (G.emb a)=c := hx.2
        rw [hxc]
        exact le_trans hrl (K.mono _ _ _ _ (le_refl _) hyl)
  · by_cases hu : u=G.C.top
    · exact Or.inr hu
    · apply Or.inl
      by_cases hh : y.E (G.emb a)<u
      · exact hh
      · exfalso
        have huy : u≤y.E (G.emb a) := Std.not_lt.mp hh
        have hru : r≤K.gap u c := by simpa [rU,hu] using hrU
        apply hn
        apply Or.inr
        change r≤K.gap (y.E (G.emb a)) (x.S (G.emb a))
        have hxc : x.S (G.emb a)=c := hx.1
        rw [hxc]
        exact le_trans hru (K.mono _ _ _ _ huy (le_refl _))

theorem fixed_open_iff_grade {a : Rat} (ha : Good a) (A : Endpoint G → Prop) :
    FixedOpen K (G.emb a) A ↔ GradeOpen (endpointModel G) a A := by
  constructor
  · intro h x c hx hflat
    obtain ⟨r,hr,hs⟩ := h x hx
    obtain ⟨l,u,hi,hn⟩ := K.near c r hr
    refine ⟨l,u,hi,?_⟩
    intro y hy
    by_cases hAy : A y
    · exact hAy
    · exfalso
      have ⟨hL,hU⟩ := fits_endpoints ha hy
      have hxL : x.S (G.emb a)=c := hflat.1
      have hxU : x.E (G.emb a)=c := hflat.2
      have hsep := hs y hAy
      rcases hsep with hsep | hsep
      · rw [hxU] at hsep
        exact (Std.not_lt.mpr hsep) (hn _ hL).2
      · rw [hxL] at hsep
        exact (Std.not_lt.mpr hsep) (hn _ hU).1
  · intro h x hx
    by_cases he : x.S (G.emb a)=x.E (G.emb a)
    · let c := x.E (G.emb a)
      have hf : Flat (endpointModel G) a x c := ⟨he,rfl⟩
      obtain ⟨l,u,hi,ho⟩ := h x c hx hf
      obtain ⟨r,hr,hn⟩ := radius_for_box K hf hi
      refine ⟨r,hr,?_⟩
      intro y hy
      by_cases hsep : Sep K (G.emb a) x y r
      · exact hsep
      · exact False.elim (hy (ho y (hn y hsep)))
    · have hle := x.S_le_E ha
      have hw : x.S (G.emb a)<x.E (G.emb a) := by grind
      obtain ⟨r,hr,hs⟩ := wide_separation K ha hw
      exact ⟨r,hr,fun y _ => hs y⟩

/-- The actual D: the sup of all positive grades with separation at least r. -/
def D (x y : Endpoint G) (r : V) : V :=
  G.C.sup (fun a => G.C.bot<a ∧ Sep K a x y r)

def outsideInf (A : Endpoint G→Prop) (x : Endpoint G) (r : V) : V :=
  G.C.inf (fun v => ∃ y, ¬A y ∧ D K x y r=v)

def localOpen (A : Endpoint G→Prop) (x : Endpoint G) : V :=
  G.C.sup (fun v => ∃ r, G.C.bot<r ∧ outsideInf K A x r=v)

/-- Shi 2024 Theorem 5.1(3), with inf/sup/inf in the stated order. -/
def tau (A : Endpoint G→Prop) : V :=
  G.C.inf (fun v => ∃ x, A x ∧ localOpen K A x=v)

theorem fixed_open_le_tau {a : V} (ha : G.C.bot<a) {A : Endpoint G→Prop}
    (h : FixedOpen K a A) : a≤tau K A := by
  apply G.C.le_inf
  rintro v ⟨x,hx,rfl⟩
  obtain ⟨r,hr,hs⟩ := h x hx
  have hInf : a≤outsideInf K A x r := by
    apply G.C.le_inf
    rintro v ⟨y,hy,rfl⟩
    exact G.C.le_sup ⟨ha,hs y hy⟩
  exact le_trans hInf (G.C.le_sup ⟨r,hr,rfl⟩)

theorem tau_strict_fixed_open {a : V} {A : Endpoint G→Prop} (h : a<tau K A) :
    FixedOpen K a A := by
  intro x hx
  have hLocal : a<localOpen K A x := lt_of_lt_of_le h (G.C.inf_le ⟨x,hx,rfl⟩)
  obtain ⟨v,⟨r,hr,rfl⟩,hv⟩ := G.C.lt_sup_witness hLocal
  refine ⟨r,hr,?_⟩
  intro y hy
  have hD : a<D K x y r := lt_of_lt_of_le hv (G.C.inf_le ⟨y,hy,rfl⟩)
  obtain ⟨b,⟨hb,hs⟩,hab⟩ := G.C.lt_sup_witness hD
  exact sep_anti K (le_of_lt hab) hs

theorem tau_empty {A : Endpoint G→Prop} (h : ∀ x, ¬ A x) : tau K A=G.C.top := by
  apply G.C.inf_empty
  rintro v ⟨x,hx,_⟩
  exact h x hx

theorem tau_full {A : Endpoint G→Prop} (h : ∀ x, A x) : tau K A=G.C.top := by
  apply le_antisymm (G.C.le_top _)
  apply G.C.le_inf
  rintro v ⟨x,hx,rfl⟩
  have ho : outsideInf K A x G.C.top=G.C.top := by
    apply G.C.inf_empty
    rintro v ⟨y,hy,_⟩
    exact hy (h y)
  have hs : outsideInf K A x G.C.top≤localOpen K A x :=
    G.C.le_sup ⟨G.C.top,lt_trans G.mid_pos G.mid_lt,rfl⟩
  simpa [ho] using hs

/-- The middle rectangle: its high-grade core overlaps every point. -/
def midRect (G : UnitChain V) : Endpoint G := by
  refine ⟨fun a => if a≤G.mid then G.C.top else G.C.bot,?_,?_,?_⟩
  · rw [ite_eq_left (le_of_lt G.mid_pos)]
  · intro a b hab
    by_cases ha : a≤G.mid
    · rw [ite_eq_left ha]
      exact G.C.le_top _
    · have hb : ¬ b≤G.mid := fun h => ha (le_trans hab h)
      rw [ite_eq_right ha,ite_eq_right hb]
      exact le_refl _
  · intro a ha r hr
    by_cases h : a≤G.mid
    · rw [ite_eq_left h] at hr
      exact False.elim ((Std.not_lt.mpr (G.C.le_top r)) hr)
    · have hma : G.mid<a := by grind
      obtain ⟨b,hb,hba⟩ := G.C.dense hma
      have hn : ¬ b≤G.mid := by grind
      rw [ite_eq_right h] at hr
      exact ⟨b,lt_trans G.mid_pos hb,hba,by rw [ite_eq_right hn]; exact hr⟩

theorem midRect_high {a : V} (ha : G.mid<a) :
    (midRect G).E a=G.C.bot ∧ (midRect G).S a=G.C.top := by
  constructor
  · have h : ¬a≤G.mid := by grind
    change (if a≤G.mid then G.C.top else G.C.bot)=G.C.bot
    rw [ite_eq_right h]
  · apply le_antisymm (G.C.le_top _)
    have h := G.neg_lt _ _ ha
    rw [G.neg_mid] at h
    have hs := (midRect G).le_S h
    have he : (midRect G).E G.mid=G.C.top := by
      change (if G.mid≤G.mid then G.C.top else G.C.bot)=G.C.top
      rw [ite_eq_left (le_refl _)]
    rwa [he] at hs

theorem no_high_sep {a r : V} (ha : G.mid<a) (hr : G.C.bot<r) (y : Endpoint G) :
    ¬ Sep K a (midRect G) y r := by
  have ⟨hE,hS⟩ := midRect_high ha
  intro h
  rcases h with h | h
  · rw [hE,K.gap_zero (G.C.bot_le _)] at h
    exact (Std.not_lt.mpr h) hr
  · rw [hS,K.gap_zero (G.C.le_top _)] at h
    exact (Std.not_lt.mpr h) hr

theorem tau_cap {A : Endpoint G→Prop} (hin : ∃ x, A x) (hout : ∃ y, ¬A y) :
    tau K A≤G.mid := by
  by_cases h : tau K A≤G.mid
  · exact h
  · exfalso
    have hlt : G.mid<tau K A := by grind
    obtain ⟨a,ha,hat⟩ := G.C.dense hlt
    have hopen := tau_strict_fixed_open K hat
    by_cases hm : A (midRect G)
    · obtain ⟨y,hy⟩ := hout
      obtain ⟨r,hr,hs⟩ := hopen (midRect G) hm
      exact no_high_sep K ha hr y (hs y hy)
    · obtain ⟨x,hx⟩ := hin
      obtain ⟨r,hr,hs⟩ := hopen x hx
      exact no_high_sep K ha hr x (sep_symm K (hs (midRect G) hm))

/-- Numerical capped shift, used only to express quantitative defect bounds. -/
structure ShiftData (G : UnitChain V) where
  shift : Rat → V → V
  zero : ∀ x, shift 0 x=x
  expansive : ∀ d, 0≤d → ∀ x, x≤shift d x
  mono : ∀ d, 0≤d → ∀ x y, x≤y → shift d x≤shift d y
  cont : ∀ d, 0≤d → BoxCont G.C (shift d)
  emb_compare : ∀ d, 0≤d → ∀ a b, Good a → Good b →
    (a+d<b ↔ shift d (G.emb a)<G.emb b)

variable (J : ShiftData G)

def DefectLe (d : Rat) (F : Endpoint G→Endpoint G) : Prop :=
  ∀ A, tau K A≤J.shift d (tau K (fun x => A (F x)))

def DContinuous (F : Endpoint G→Endpoint G) : Prop :=
  ∀ A, tau K A≤tau K (fun x => A (F x))

/-- Exact rational defect bound, not an exchange of infima and suprema. -/
theorem defect_iff_lag {d : Rat} (hd : 0≤d) (F : Endpoint G→Endpoint G) :
    DefectLe K J d F ↔ LagBound (endpointModel G) d F := by
  constructor
  · intro h a b ha hb hab A hA
    let B : Endpoint G→Prop := fun x => A (F x)
    have hA' := fixed_open_le_tau K (G.emb_pos b hb) ((fixed_open_iff_grade K hb A).mpr hA)
    have hAB : tau K A≤J.shift d (tau K B) := h A
    have hs := (J.emb_compare d hd a b ha hb).mp hab
    have hlt : G.emb a<tau K B := by
      by_cases he : G.emb a<tau K B
      · exact he
      · exfalso
        have hle : tau K B≤G.emb a := Std.not_lt.mp he
        have hContr := le_trans hA' (le_trans hAB (J.mono d hd _ _ hle))
        exact (Std.not_lt.mpr hContr) hs
    exact (fixed_open_iff_grade K ha B).mp (tau_strict_fixed_open K hlt)
  · intro h A
    let B : Endpoint G→Prop := fun x => A (F x)
    change tau K A≤J.shift d (tau K B)
    by_cases he : tau K A≤J.shift d (tau K B)
    · exact he
    · exfalso
      have hlt : J.shift d (tau K B)<tau K A := by grind
      have hAB : tau K B<tau K A := lt_of_le_of_lt (J.expansive d hd _) hlt
      have hin : ∃ x, A x := by
        by_cases hx : ∃ x, A x
        · exact hx
        · exfalso
          have hempty : ∀ x, ¬ A x := fun x h => hx ⟨x,h⟩
          have hBempty : ∀ x, ¬ B x := fun x => hempty (F x)
          rw [tau_empty K hempty,tau_empty K hBempty] at hAB
          exact Std.lt_irrefl hAB
      have hout : ∃ x, ¬ A x := by
        by_cases hx : ∃ x, ¬ A x
        · exact hx
        · exfalso
          have hfull : ∀ x, A x := fun x => Classical.byContradiction (fun h => hx ⟨x,h⟩)
          have hBfull : ∀ x, B x := fun x => hfull (F x)
          rw [tau_full K hfull,tau_full K hBfull] at hAB
          exact Std.lt_irrefl hAB
      have hcap := tau_cap K hin hout
      obtain ⟨b,hb,hbs,hbA⟩ := G.between _ _ hlt hcap
      have hBmid : tau K B<G.mid := lt_of_lt_of_le hAB hcap
      obtain ⟨q,hq,hqtop,hqs⟩ := section_upper G.C (J.cont d hd) hbs
      have hBq : tau K B<q := hqtop.elim id (fun h => h ▸ lt_trans hBmid G.mid_lt)
      have hex : ∃ a, Good a ∧ tau K B<G.emb a ∧ G.emb a≤q := by
        rcases (Std.le_total (a:=q) (b:=G.mid)) with hqm | hmq
        · obtain ⟨a,ha,hBa,haq⟩ := G.between _ _ hBq hqm
          exact ⟨a,ha,hBa,le_of_lt haq⟩
        · obtain ⟨a,ha,hBa,ham⟩ := G.between _ _ hBmid (le_refl _)
          exact ⟨a,ha,hBa,le_trans (le_of_lt ham) hmq⟩
      obtain ⟨a,ha,hBa,haq⟩ := hex
      have hs : J.shift d (G.emb a)<G.emb b := lt_of_le_of_lt (J.mono d hd _ _ haq) hqs
      have hab := (J.emb_compare d hd a b ha hb).mpr hs
      have hAo := (fixed_open_iff_grade K hb A).mp (tau_strict_fixed_open K hbA)
      have hBo : GradeOpen (endpointModel G) a B := h a b ha hb hab A hAo
      have hB := fixed_open_le_tau K (G.emb_pos a ha) ((fixed_open_iff_grade K ha B).mpr hBo)
      exact (Std.not_lt.mpr hB) hBa

include J in
theorem DContinuous_iff_lag (F : Endpoint G→Endpoint G) :
    DContinuous K F ↔ LagBound (endpointModel G) 0 F := by
  have h : DContinuous K F ↔ DefectLe K J 0 F := by
    simp only [DContinuous,DefectLe,J.zero]
  exact h.trans (defect_iff_lag K J (by decide) F)

/-- Quantitative P7.1, from the literal D-openness and constructed strong lift. -/
theorem literal_P71_defect (T : ScalarTNorm G) (z : Endpoint G) {d : Rat} (hd : 0≤d) :
    DefectLe K J d (fun x => T.lift x z) ↔
    ∀ b, Good b → d<b → z.S (G.emb b)=z.E (G.emb b) :=
  (defect_iff_lag K J hd _).trans (actual_strong_lag_iff T z hd)

include J in
/-- Complete original sharp-multiplier theorem, from the source definitions. -/
theorem literal_P71 (T : ScalarTNorm G) (z : Endpoint G) :
    DContinuous K (fun x => T.lift x z) ↔ ∃ c, z=Endpoint.sharp G c :=
  (DContinuous_iff_lag K J _).trans (actual_strong_continuous_iff T z)

/-- General monotone-map exact-defect theorem, using only two envelope families. -/
theorem literal_monotone_defect {d : Rat} (hd : 0≤d) {F : Endpoint G→Endpoint G}
    (hm : MonotoneMap F)
    (hne : F (Endpoint.sharp G G.C.bot) ≠ F (Endpoint.sharp G G.C.top)) :
    DefectLe K J d F ↔ Tests (endpointModel G) d F :=
  (defect_iff_lag K J hd _).trans (endpoint_lag_iff_tests G hd hm hne)

#print axioms fixed_open_iff_grade
#print axioms fixed_open_le_tau
#print axioms tau_strict_fixed_open
#print axioms tau_cap
#print axioms defect_iff_lag
#print axioms literal_P71_defect
#print axioms literal_P71
#print axioms literal_monotone_defect

end
end Hutton78
