import Std

namespace FairConvex47
variable {α : Type} (r : α → α → Prop)

def Irreflexive := ∀ x, ¬ r x x
def Transitive := ∀ {x y z}, r x y → r y z → r x z
abbrev Le (x y : α) := x = y ∨ r x y
def Inc (x y : α) := x ≠ y ∧ ¬ r x y ∧ ¬ r y x
def Cover (x y : α) := r x y ∧ ¬ ∃ z, r x z ∧ r z y
def Convex (s : α → Prop) := ∀ {x y z}, s x → s y → Le r x z → Le r z y → s z
def Hull (s : α → Prop) (z : α) := ∃ x y, s x ∧ s y ∧ Le r x z ∧ Le r z y

theorem le_trans (ht : Transitive r) {x y z : α} (hxy : Le r x y) (hyz : Le r y z) : Le r x z := by
  rcases hxy with e | h
  · subst y; exact hyz
  rcases hyz with e | h'
  · subst z; exact Or.inr h
  · exact Or.inr (ht h h')

theorem hull_contains {s : α → Prop} {x : α} (hx : s x) : Hull r s x := ⟨x,x,hx,hx,Or.inl rfl,Or.inl rfl⟩

theorem hull_convex (ht : Transitive r) (s : α → Prop) : Convex r (Hull r s) := by
  intro x y z hx hy hxz hzy
  obtain ⟨a,b,ha,hb,hax,hxb⟩ := hx
  obtain ⟨c,d,hc,hd,hcy,hyd⟩ := hy
  exact ⟨a,d,ha,hd,le_trans r ht hax hxz,le_trans r ht hzy hyd⟩

theorem hull_min {s t : α → Prop} (ht : Convex r t) (hst : ∀ x, s x → t x) {z : α} (hz : Hull r s z) : t z := by
  obtain ⟨x,y,hx,hy,hxz,hzy⟩ := hz
  exact ht (hst x hx) (hst y hy) hxz hzy

def NShape (a b c d : α) : Prop := r a b ∧ r c b ∧ r c d ∧ Inc r a c ∧ Inc r a d ∧ Inc r b d
abbrev Four (a b c d z : α) := z = a ∨ z = b ∨ z = c ∨ z = d
def NHull (a b c d : α) := Hull r (Four a b c d)
def ContainsN (s : α → Prop) : Prop := ∃ a b c d, s a ∧ s b ∧ s c ∧ s d ∧ NShape r a b c d

theorem n_asym (hi : Irreflexive r) (ht : Transitive r) {x y : α} (h : r x y) : ¬r y x := fun h' => hi x (ht h h')

theorem n_neq (hi : Irreflexive r) {x y : α} (h : r x y) : x ≠ y := by intro e; subst y; exact hi x h

-- A proper convex hull with a new N is obtained whenever the left wing is not a cover.
theorem left_wing_reduction (hi : Irreflexive r) (ht : Transitive r)
    {a b c d z : α} (hn : NShape r a b c d) (haz : r a z) (hzb : r z b) :
    ∃ a' b' c' d', NShape r a' b' c' d' ∧
      (∀ x, NHull r a' b' c' d' x → NHull r a b c d x) ∧
      ∃ x, NHull r a b c d x ∧ ¬ NHull r a' b' c' d' x := by
  classical
  rcases hn with ⟨hab,hcb,hcd,hac,had,hbd⟩
  have hza : ¬ r z a := n_asym r hi ht haz
  have hzd : Inc r z d := by
    refine ⟨?_,?_,?_⟩
    · intro e; subst z; exact had.2.1 haz
    · intro h; exact had.2.1 (ht haz h)
    · intro h; exact hbd.2.2 (ht h hzb)
  have hnotzc : ¬ r z c := fun h => hac.2.1 (ht haz h)
  have hnezc : z ≠ c := by intro e; subst z; exact hac.2.1 haz
  have hzin : NHull r a b c d z := ⟨a,b,by simp [Four],by simp [Four],Or.inr haz,Or.inr hzb⟩
  by_cases hcz : r c z
  · -- Move the common top down to z; b is lost.
    refine ⟨a,z,c,d,⟨haz,hcz,hcd,hac,had,hzd⟩,?_,b,?_,?_⟩
    · intro x hx
      apply hull_min r (hull_convex r ht _) _ hx
      intro v hv
      rcases hv with e | e | e | e <;> subst v
      · exact hull_contains r (by simp [Four])
      · exact hzin
      · exact hull_contains r (by simp [Four])
      · exact hull_contains r (by simp [Four])
    · exact hull_contains r (by simp [Four])
    · intro hx
      obtain ⟨u,v,hu,hv,hub,hbv⟩ := hx
      rcases hv with e | e | e | e <;> subst v
      · exact (hbv.elim (fun e => n_neq r hi hab e.symm) (n_asym r hi ht hab))
      · exact (hbv.elim (fun e => n_neq r hi hzb e.symm) (n_asym r hi ht hzb))
      · exact (hbv.elim (fun e => n_neq r hi hcb e.symm) (n_asym r hi ht hcb))
      · exact (hbv.elim hbd.1 hbd.2.1)
  · -- Move the left minimum up to z; a is lost.
    refine ⟨z,b,c,d,⟨hzb,hcb,hcd,⟨hnezc,hnotzc,hcz⟩,hzd,hbd⟩,?_,a,?_,?_⟩
    · intro x hx
      apply hull_min r (hull_convex r ht _) _ hx
      intro v hv
      rcases hv with e | e | e | e <;> subst v
      · exact hzin
      · exact hull_contains r (by simp [Four])
      · exact hull_contains r (by simp [Four])
      · exact hull_contains r (by simp [Four])
    · exact hull_contains r (by simp [Four])
    · intro hx
      obtain ⟨u,v,hu,hv,hua,hav⟩ := hx
      rcases hu with e | e | e | e <;> subst u
      · exact (hua.elim (fun e => n_neq r hi haz e.symm) hza)
      · exact (hua.elim (fun e => n_neq r hi hab e.symm) (n_asym r hi ht hab))
      · exact (hua.elim (fun e => hac.1 e.symm) hac.2.2)
      · exact (hua.elim (fun e => had.1 e.symm) had.2.2)

-- A convex-minimal non-N-free order has every N hull equal to its universe.
def MinimalN : Prop := (ContainsN r (fun _ => True)) ∧ ∀ s : α → Prop,
  Convex r s → ContainsN r s → ∀ x, s x

theorem all_in_nhull (ht : Transitive r) (hm : MinimalN r) {a b c d : α}
    (hn : NShape r a b c d) : ∀ x, NHull r a b c d x := by
  apply hm.2 _ (hull_convex r ht _)
  exact ⟨a,b,c,d,hull_contains r (by simp [Four]),hull_contains r (by simp [Four]),hull_contains r (by simp [Four]),hull_contains r (by simp [Four]),hn⟩

theorem minimal_left_cover (hi : Irreflexive r) (ht : Transitive r) (hm : MinimalN r)
    {a b c d : α} (hn : NShape r a b c d) : Cover r a b := by
  refine ⟨hn.1,?_⟩
  rintro ⟨z,haz,hzb⟩
  obtain ⟨a',b',c',d',hn',hs,x,hx,hno⟩ := left_wing_reduction r hi ht hn haz hzb
  exact hno (all_in_nhull r ht hm hn' x)

-- Order reversal sends (a,b,c,d) to (d,c,b,a).
theorem n_dual {a b c d : α} (hn : NShape r a b c d) : NShape (fun x y => r y x) d c b a := by
  rcases hn with ⟨hab,hcb,hcd,hac,had,hbd⟩
  exact ⟨hcd,hcb,hab,⟨Ne.symm hbd.1,hbd.2.1,hbd.2.2⟩,⟨Ne.symm had.1,had.2.1,had.2.2⟩,⟨Ne.symm hac.1,hac.2.1,hac.2.2⟩⟩

theorem convex_dual {s : α → Prop} (h : Convex (fun x y => r y x) s) : Convex r s := by
  intro x y z hx hy hxz hzy
  exact h hy hx (hzy.elim (fun e => Or.inl e.symm) Or.inr) (hxz.elim (fun e => Or.inl e.symm) Or.inr)

theorem minimal_dual (hm : MinimalN r) : MinimalN (fun x y => r y x) := by
  constructor
  · obtain ⟨a,b,c,d,_,_,_,_,hn⟩ := hm.1
    exact ⟨d,c,b,a,trivial,trivial,trivial,trivial,n_dual r hn⟩
  · intro s hs hn
    obtain ⟨a,b,c,d,ha,hb,hc,hd,h⟩ := hn
    exact hm.2 s (convex_dual r hs) ⟨d,c,b,a,hd,hc,hb,ha,n_dual (fun x y => r y x) h⟩

theorem minimal_right_cover (hi : Irreflexive r) (ht : Transitive r) (hm : MinimalN r)
    {a b c d : α} (hn : NShape r a b c d) : Cover r c d := by
  have h := minimal_left_cover (fun x y => r y x) hi (fun h1 h2 => ht h2 h1) (minimal_dual r hm) (n_dual r hn)
  exact ⟨h.1, fun ⟨z,hcz,hzd⟩ => h.2 ⟨z,hzd,hcz⟩⟩

-- The exact vertex set of the hull of an N with both wings covered.
def Interval (c b z : α) := Le r c z ∧ Le r z b

theorem cover_interval (h : Cover r a b) {z : α} (h1 : Le r a z) (h2 : Le r z b) : z = a ∨ z = b := by
  rcases h1 with e | h1
  · exact Or.inl e.symm
  rcases h2 with e | h2
  · exact Or.inr e
  · exact False.elim (h.2 ⟨z,h1,h2⟩)

theorem le_antisymm (hi : Irreflexive r) (ht : Transitive r) {x y : α}
    (hxy : Le r x y) (hyx : Le r y x) : x = y := by
  rcases hxy with e | h
  · exact e
  rcases hyx with e | h'
  · exact e.symm
  · exact False.elim (hi x (ht h h'))

theorem n_hull_exact (hi : Irreflexive r) (ht : Transitive r)
    {a b c d z : α} (hn : NShape r a b c d) (hl : Cover r a b) (hr : Cover r c d) :
    NHull r a b c d z ↔ z = a ∨ z = d ∨ Interval r c b z := by
  rcases hn with ⟨hab,hcb,hcd,hac,had,hbd⟩
  constructor
  · rintro ⟨x,y,hx,hy,hxz,hzy⟩
    have hxy := le_trans r ht hxz hzy
    rcases hx with e | e | e | e <;> subst x <;>
      rcases hy with e | e | e | e <;> subst y
    · exact Or.inl (le_antisymm r hi ht hzy hxz)
    · rcases cover_interval r hl hxz hzy with e | e
      · exact Or.inl e
      · subst z; exact Or.inr (Or.inr ⟨Or.inr hcb,Or.inl rfl⟩)
    · exact False.elim (hxy.elim hac.1 hac.2.1)
    · exact False.elim (hxy.elim had.1 had.2.1)
    · exact False.elim (hxy.elim (Ne.symm (n_neq r hi hab)) (n_asym r hi ht hab))
    · have h := le_antisymm r hi ht hzy hxz
      subst z; exact Or.inr (Or.inr ⟨Or.inr hcb,Or.inl rfl⟩)
    · exact False.elim (hxy.elim (Ne.symm (n_neq r hi hcb)) (n_asym r hi ht hcb))
    · exact False.elim (hxy.elim hbd.1 hbd.2.1)
    · exact False.elim (hxy.elim (Ne.symm hac.1) hac.2.2)
    · exact Or.inr (Or.inr ⟨hxz,hzy⟩)
    · have h := le_antisymm r hi ht hzy hxz
      subst z; exact Or.inr (Or.inr ⟨Or.inl rfl,Or.inr hcb⟩)
    · rcases cover_interval r hr hxz hzy with e | e
      · subst z; exact Or.inr (Or.inr ⟨Or.inl rfl,Or.inr hcb⟩)
      · exact Or.inr (Or.inl e)
    · exact False.elim (hxy.elim (Ne.symm had.1) had.2.2)
    · exact False.elim (hxy.elim (Ne.symm hbd.1) hbd.2.2)
    · exact False.elim (hxy.elim (Ne.symm (n_neq r hi hcd)) (n_asym r hi ht hcd))
    · exact Or.inr (Or.inl (le_antisymm r hi ht hzy hxz))
  · rintro (e | e | hz)
    · subst z; exact hull_contains r (by simp [Four])
    · subst z; exact hull_contains r (by simp [Four])
    · exact ⟨c,b,by simp [Four],by simp [Four],hz.1,hz.2⟩

-- All comparabilities between the wings and the core are exactly the wing edges.
theorem left_wing_inc (_hi : Irreflexive r) (ht : Transitive r)
    {a b c d x : α} (hn : NShape r a b c d) (hl : Cover r a b)
    (hx : Interval r c b x) (hxb : x ≠ b) : Inc r a x := by
  rcases hn with ⟨hab,hcb,hcd,hac,had,hbd⟩
  have hax : ¬r a x := by
    intro h
    rcases hx.2 with e | h'
    · exact hxb e
    · exact hl.2 ⟨x,h,h'⟩
  have hxa : ¬r x a := by
    intro h
    rcases hx.1 with e | h'
    · subst x; exact hac.2.2 h
    · exact hac.2.2 (ht h' h)
  have hne : a ≠ x := by
    intro e; subst x
    exact hx.1.elim (Ne.symm hac.1) hac.2.2
  exact ⟨hne,hax,hxa⟩

theorem right_wing_inc (hi : Irreflexive r) (ht : Transitive r)
    {a b c d x : α} (hn : NShape r a b c d) (hr : Cover r c d)
    (hx : Interval r c b x) (hxc : x ≠ c) : Inc r d x := by
  have h := left_wing_inc (fun x y => r y x) hi (fun h1 h2 => ht h2 h1) (n_dual r hn)
    ⟨hr.1,fun ⟨z,hdz,hzc⟩ => hr.2 ⟨z,hzc,hdz⟩⟩
    ⟨hx.2.elim (fun e => Or.inl e.symm) Or.inr,hx.1.elim (fun e => Or.inl e.symm) Or.inr⟩ hxc
  exact ⟨h.1,h.2.2,h.2.1⟩

-- The exact structural obstruction, ignoring decoration, follows for arbitrary universes.
def WingedCore (a b c d : α) : Prop := NShape r a b c d ∧ Cover r a b ∧ Cover r c d ∧
  (∀ x, x = a ∨ x = d ∨ Interval r c b x) ∧
  (∀ x, Interval r c b x → x ≠ b → Inc r a x) ∧
  (∀ x, Interval r c b x → x ≠ c → Inc r d x) ∧
  ¬ContainsN r (Interval r c b)

theorem minimalN_winged (hi : Irreflexive r) (ht : Transitive r) (hm : MinimalN r) :
    ∃ a b c d, WingedCore r a b c d := by
  obtain ⟨a,b,c,d,_,_,_,_,hn⟩ := hm.1
  have hl := minimal_left_cover r hi ht hm hn
  have hr := minimal_right_cover r hi ht hm hn
  refine ⟨a,b,c,d,hn,hl,hr,?_,?_,?_,?_⟩
  · intro x; exact (n_hull_exact r hi ht hn hl hr).mp (all_in_nhull r ht hm hn x)
  · intro x hx hxb; exact left_wing_inc r hi ht hn hl hx hxb
  · intro x hx hxc; exact right_wing_inc r hi ht hn hr hx hxc
  · intro h
    have hc : Convex r (Interval r c b) := by
      intro x y z hx hy hxz hzy
      exact ⟨le_trans r ht hx.1 hxz,le_trans r ht hzy hy.2⟩
    have ha := hm.2 _ hc h a
    exact ha.1.elim (Ne.symm hn.2.2.2.1.1) hn.2.2.2.1.2.2

theorem n_has_neighbor {a b c d x : α} (hn : NShape r a b c d) (hx : Four a b c d x) :
    ∃ y, Four a b c d y ∧ (r x y ∨ r y x) := by
  rcases hx with e | e | e | e <;> subst x
  · exact ⟨b,by simp [Four],Or.inl hn.1⟩
  · exact ⟨a,by simp [Four],Or.inr hn.1⟩
  · exact ⟨b,by simp [Four],Or.inl hn.2.1⟩
  · exact ⟨c,by simp [Four],Or.inr hn.2.2.1⟩

theorem inc_symm {x y : α} (h : Inc r x y) : Inc r y x := ⟨Ne.symm h.1,h.2.2,h.2.1⟩

theorem n_has_incomparable {a b c d x : α} (hn : NShape r a b c d) (hx : Four a b c d x) :
    ∃ y, Four a b c d y ∧ Inc r x y := by
  rcases hn with ⟨hab,hcb,hcd,hac,had,hbd⟩
  rcases hx with e | e | e | e <;> subst x
  · exact ⟨c,by simp [Four],hac⟩
  · exact ⟨d,by simp [Four],hbd⟩
  · exact ⟨a,by simp [Four],inc_symm r hac⟩
  · exact ⟨b,by simp [Four],inc_symm r hbd⟩

theorem wing_neighbors (hi : Irreflexive r) {a b c d : α} (hw : WingedCore r a b c d) :
    (∀ x, (r a x ∨ r x a) → x = b) ∧ (∀ x, (r d x ∨ r x d) → x = c) := by
  rcases hw with ⟨hn,hl,hr,hall,hleft,hright,hcore⟩
  constructor
  · intro x h
    rcases hall x with e | e | hx
    · subst x; exact False.elim (h.elim (hi a) (hi a))
    · subst x; exact False.elim (h.elim hn.2.2.2.2.1.2.1 hn.2.2.2.2.1.2.2)
    · by_cases hxb : x = b
      · exact hxb
      · have hi' := hleft x hx hxb
        exact False.elim (h.elim hi'.2.1 hi'.2.2)
  · intro x h
    rcases hall x with e | e | hx
    · subst x; exact False.elim (h.elim hn.2.2.2.2.1.2.2 hn.2.2.2.2.1.2.1)
    · subst x; exact False.elim (h.elim (hi d) (hi d))
    · by_cases hxc : x = c
      · exact hxc
      · have hi' := hright x hx hxc
        exact False.elim (h.elim hi'.2.1 hi'.2.2)

theorem endpoints_incomparable (r : α → α → Prop) {a b c d : α} (hw : WingedCore r a b c d) :
    (∀ x, Inc r b x → x = d) ∧ (∀ x, Inc r c x → x = a) := by
  rcases hw with ⟨hn,hl,hr,hall,hleft,hright,hcore⟩
  constructor
  · intro x h
    rcases hall x with e | e | hx
    · subst x; exact False.elim (h.2.2 hn.1)
    · exact e
    · exact False.elim (hx.2.elim (fun e => h.1 e.symm) h.2.2)
  · intro x h
    rcases hall x with e | e | hx
    · exact e
    · subst x; exact False.elim (h.2.1 hn.2.2.1)
    · exact False.elim (hx.1.elim h.1 h.2.1)

theorem winged_minimalN (hi : Irreflexive r) {a b c d : α} (hw : WingedCore r a b c d) : MinimalN r := by
  constructor
  · exact ⟨a,b,c,d,trivial,trivial,trivial,trivial,hw.1⟩
  · intro s hs hN
    obtain ⟨a',b',c',d',ha',hb',hc',hd',hn⟩ := hN
    let f := Four a' b' c' d'
    have hf : ∀ x, f x → s x := by
      intro x hx
      rcases hx with e | e | e | e <;> subst x <;> assumption
    obtain ⟨hnA,hnD⟩ := wing_neighbors r hi hw
    obtain ⟨hiB,hiC⟩ := endpoints_incomparable r hw
    have ha_or_d : f a ∨ f d := by
      classical
      apply Classical.byContradiction
      intro hh
      have hna : ¬f a := fun h => hh (Or.inl h)
      have hnd : ¬f d := fun h => hh (Or.inr h)
      have hc : ∀ x, f x → Interval r c b x := by
        intro x hx
        rcases hw.2.2.2.1 x with e | e | hx'
        · subst x; exact False.elim (hna hx)
        · subst x; exact False.elim (hnd hx)
        · exact hx'
      exact hw.2.2.2.2.2.2 ⟨a',b',c',d',hc _ (by simp [f,Four]),hc _ (by simp [f,Four]),hc _ (by simp [f,Four]),hc _ (by simp [f,Four]),hn⟩
    have both : f a ∧ f d := by
      rcases ha_or_d with ha | hd
      · obtain ⟨v,hv,hcomp⟩ := n_has_neighbor r hn ha
        have e := hnA v hcomp
        subst v
        obtain ⟨w,hw',hinc⟩ := n_has_incomparable r hn hv
        have e := hiB w hinc
        subst w
        exact ⟨ha,hw'⟩
      · obtain ⟨v,hv,hcomp⟩ := n_has_neighbor r hn hd
        have e := hnD v hcomp
        subst v
        obtain ⟨w,hw',hinc⟩ := n_has_incomparable r hn hv
        have e := hiC w hinc
        subst w
        exact ⟨hw',hd⟩
    obtain ⟨v,hv,hcomp⟩ := n_has_neighbor r hn both.1
    have e := hnA v hcomp
    subst v
    obtain ⟨w,hw',hcomp'⟩ := n_has_neighbor r hn both.2
    have e := hnD w hcomp'
    subst w
    intro x
    rcases hw.2.2.2.1 x with e | e | hx
    · subst x; exact hf _ both.1
    · subst x; exact hf _ both.2
    · exact hs (hf _ hw') (hf _ hv) hx.1 hx.2

theorem minimalN_iff_winged (hi : Irreflexive r) (ht : Transitive r) :
    MinimalN r ↔ ∃ a b c d, WingedCore r a b c d := by
  constructor
  · exact minimalN_winged r hi ht
  · rintro ⟨a,b,c,d,h⟩
    exact winged_minimalN r hi h

-- Colors on ambient covers. On a convex restriction these are exactly its own covers.
def RestrictedCover (s : α → Prop) (x y : α) : Prop :=
  s x ∧ s y ∧ r x y ∧ ¬ ∃ z, s z ∧ r x z ∧ r z y

theorem convex_cover_iff {s : α → Prop} (hs : Convex r s) {x y : α} :
    RestrictedCover r s x y ↔ s x ∧ s y ∧ Cover r x y := by
  constructor
  · rintro ⟨hx,hy,hxy,hn⟩
    exact ⟨hx,hy,hxy,fun ⟨z,hxz,hzy⟩ => hn ⟨z,hs hx hy (Or.inr hxz) (Or.inr hzy),hxz,hzy⟩⟩
  · rintro ⟨hx,hy,hxy,hn⟩
    exact ⟨hx,hy,hxy,fun ⟨z,_,hxz,hzy⟩ => hn ⟨z,hxz,hzy⟩⟩

variable {β : Type} (mark : α → α → β)

def MixedOut (s : α → Prop) : Prop := ∃ a b c, s a ∧ s b ∧ s c ∧
  Cover r a b ∧ Cover r a c ∧ mark a b ≠ mark a c

def MixedIn (s : α → Prop) : Prop := ∃ a b c, s a ∧ s b ∧ s c ∧
  Cover r b a ∧ Cover r c a ∧ mark b a ≠ mark c a

def Mixed (s : α → Prop) := MixedOut r mark s ∨ MixedIn r mark s
def Bad (s : α → Prop) := ContainsN r s ∨ Mixed r mark s
def MinimalBad : Prop := Bad r mark (fun _ => True) ∧ ∀ s : α → Prop,
  Convex r s → Bad r mark s → ∀ x, s x
abbrev Three (a b c z : α) := z = a ∨ z = b ∨ z = c

def OutFork : Prop := ∃ a b c, Cover r a b ∧ Cover r a c ∧ mark a b ≠ mark a c ∧ ∀ z, Three a b c z
def InFork : Prop := ∃ a b c, Cover r b a ∧ Cover r c a ∧ mark b a ≠ mark c a ∧ ∀ z, Three a b c z

theorem fork_incomparable {a b c : α} (hb : Cover r a b) (hc : Cover r a c) (hne : b ≠ c) : Inc r b c :=
  ⟨hne,fun h => hc.2 ⟨b,hb.1,h⟩,fun h => hb.2 ⟨c,hc.1,h⟩⟩

theorem fork_convex_out (hi : Irreflexive r) (ht : Transitive r) {a b c : α}
    (hb : Cover r a b) (hc : Cover r a c) (hne : b ≠ c) : Convex r (Three a b c) := by
  have hbc := fork_incomparable r hb hc hne
  intro x y z hx hy hxz hzy
  have hxy := le_trans r ht hxz hzy
  rcases hx with e | e | e <;> subst x <;> rcases hy with e | e | e <;> subst y
  · exact Or.inl (le_antisymm r hi ht hzy hxz)
  · rcases cover_interval r hb hxz hzy with e | e
    · exact Or.inl e
    · exact Or.inr (Or.inl e)
  · rcases cover_interval r hc hxz hzy with e | e
    · exact Or.inl e
    · exact Or.inr (Or.inr e)
  · exact False.elim (hxy.elim (Ne.symm (n_neq r hi hb.1)) (n_asym r hi ht hb.1))
  · exact Or.inr (Or.inl (le_antisymm r hi ht hzy hxz))
  · exact False.elim (hxy.elim hbc.1 hbc.2.1)
  · exact False.elim (hxy.elim (Ne.symm (n_neq r hi hc.1)) (n_asym r hi ht hc.1))
  · exact False.elim (hxy.elim (Ne.symm hbc.1) hbc.2.2)
  · exact Or.inr (Or.inr (le_antisymm r hi ht hzy hxz))

theorem fork_convex_in (hi : Irreflexive r) (ht : Transitive r) {a b c : α}
    (hb : Cover r b a) (hc : Cover r c a) (hne : b ≠ c) : Convex r (Three a b c) := by
  apply convex_dual r (s := Three a b c)
  exact fork_convex_out (fun x y => r y x) hi (fun h1 h2 => ht h2 h1)
    ⟨hb.1,fun ⟨z,h1,h2⟩ => hb.2 ⟨z,h2,h1⟩⟩ ⟨hc.1,fun ⟨z,h1,h2⟩ => hc.2 ⟨z,h2,h1⟩⟩ hne

theorem n_distinct (hi : Irreflexive r) {a b c d : α} (hn : NShape r a b c d) :
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d :=
  ⟨n_neq r hi hn.1, hn.2.2.2.1.1, hn.2.2.2.2.1.1, Ne.symm (n_neq r hi hn.2.1),
    hn.2.2.2.2.2.1, n_neq r hi hn.2.2.1⟩

-- Pigeonhole reasoning is purely equality-based, independent of order or colors.
theorem four_not_three {a b c d u v w : α}
    (hd : a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)
    (ha : Three u v w a) (hb : Three u v w b) (hc : Three u v w c) (hd' : Three u v w d) : False := by
  rcases hd with ⟨h1,h2,h3,h4,h5,h6⟩
  rcases ha with e | e | e <;> rcases hb with f | f | f <;>
    rcases hc with g | g | g <;> rcases hd' with h | h | h <;> grind

theorem three_exhaust {a b c u v w : α}
    (hd : a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (ha : Three u v w a) (hb : Three u v w b) (hc : Three u v w c) :
    ∀ x, Three u v w x → Three a b c x := by
  rcases hd with ⟨h1,h2,h3⟩
  intro x hx
  rcases ha with e | e | e <;> rcases hb with f | f | f <;>
    rcases hc with g | g | g <;> rcases hx with h | h | h <;> grind

theorem mixed_mono {s t : α → Prop} (h : ∀ x, s x → t x) : Mixed r mark s → Mixed r mark t := by
  intro hm
  rcases hm with hm | hm <;> obtain ⟨a,b,c,ha,hb,hc,h1,h2,h3⟩ := hm
  · exact Or.inl ⟨a,b,c,h _ ha,h _ hb,h _ hc,h1,h2,h3⟩
  · exact Or.inr ⟨a,b,c,h _ ha,h _ hb,h _ hc,h1,h2,h3⟩

theorem minimal_bad_mixed (hi : Irreflexive r) (ht : Transitive r) (hm : MinimalBad r mark)
    (h : Mixed r mark (fun _ => True)) : OutFork r mark ∨ InFork r mark := by
  rcases h with h | h <;> obtain ⟨a,b,c,_,_,_,hb,hc,hmark⟩ := h
  · have hne : b ≠ c := by intro e; subst c; exact hmark rfl
    exact Or.inl ⟨a,b,c,hb,hc,hmark,hm.2 _ (fork_convex_out r hi ht hb hc hne)
      (Or.inr (Or.inl ⟨a,b,c,by simp [Three],by simp [Three],by simp [Three],hb,hc,hmark⟩))⟩
  · have hne : b ≠ c := by intro e; subst c; exact hmark rfl
    exact Or.inr ⟨a,b,c,hb,hc,hmark,hm.2 _ (fork_convex_in r hi ht hb hc hne)
      (Or.inr (Or.inr ⟨a,b,c,by simp [Three],by simp [Three],by simp [Three],hb,hc,hmark⟩))⟩

theorem three_bad_is_full (hi : Irreflexive r) {u v w : α} (hall : ∀ z, Three u v w z)
    {s : α → Prop} (hb : Bad r mark s) : ∀ x, s x := by
  rcases hb with hN | hm
  · obtain ⟨a,b,c,d,ha,hb,hc,hd,hn⟩ := hN
    exact False.elim (four_not_three (n_distinct r hi hn) (hall a) (hall b) (hall c) (hall d))
  · rcases hm with hm | hm <;> obtain ⟨a,b,c,ha,hb,hc,h1,h2,h3⟩ := hm
    · have hne : b ≠ c := by intro e; subst c; exact h3 rfl
      intro x
      rcases three_exhaust ⟨n_neq r hi h1.1,n_neq r hi h2.1,hne⟩ (hall a) (hall b) (hall c) x (hall x) with e | e | e <;> subst x <;> assumption
    · have hne : b ≠ c := by intro e; subst c; exact h3 rfl
      intro x
      rcases three_exhaust ⟨Ne.symm (n_neq r hi h1.1),Ne.symm (n_neq r hi h2.1),hne⟩ (hall a) (hall b) (hall c) x (hall x) with e | e | e <;> subst x <;> assumption

def MatchedWinged : Prop := (∃ a b c d, WingedCore r a b c d) ∧ ¬ Mixed r mark (fun _ => True)

-- Full minimal forbidden classification for the hereditary predicate N or a mixed fork.
-- The published finite fair-SP grammar equals the complement of Bad by the N-free
-- characterization and the uniform-cross-cover argument in the manuscript.
theorem minimal_bad_iff (hi : Irreflexive r) (ht : Transitive r) :
    MinimalBad r mark ↔ OutFork r mark ∨ InFork r mark ∨ MatchedWinged r mark := by
  constructor
  · intro hm
    classical
    by_cases h : Mixed r mark (fun _ => True)
    · exact (minimal_bad_mixed r mark hi ht hm h).elim Or.inl (fun h => Or.inr (Or.inl h))
    · have hN : MinimalN r := ⟨hm.1.elim id (fun e => False.elim (h e)),
        fun s hs hN => hm.2 s hs (Or.inl hN)⟩
      exact Or.inr (Or.inr ⟨minimalN_winged r hi ht hN,h⟩)
  · intro h
    rcases h with h | h | h
    · obtain ⟨a,b,c,hb,hc,hm,hall⟩ := h
      exact ⟨Or.inr (Or.inl ⟨a,b,c,trivial,trivial,trivial,hb,hc,hm⟩),fun _ _ hb => three_bad_is_full r mark hi hall hb⟩
    · obtain ⟨a,b,c,hb,hc,hm,hall⟩ := h
      exact ⟨Or.inr (Or.inr ⟨a,b,c,trivial,trivial,trivial,hb,hc,hm⟩),fun _ _ hb => three_bad_is_full r mark hi hall hb⟩
    · obtain ⟨⟨a,b,c,d,hw⟩,hm⟩ := h
      have hN := winged_minimalN r hi hw
      exact ⟨Or.inl hN.1,fun s hs hb => hN.2 s hs (hb.elim id (fun e => False.elim (hm (mixed_mono r mark (fun _ _ => trivial) e))))⟩

-- The absence of mixed forks gives exactly matching colors at the two wing endpoints.
theorem wing_matching {a b c d : α} (hw : WingedCore r a b c d)
    (hm : ¬Mixed r mark (fun _ => True)) :
    (∀ x, Cover r x b → mark x b = mark a b) ∧
    (∀ x, Cover r c x → mark c x = mark c d) := by
  constructor
  · intro x hx
    apply Classical.byContradiction
    intro h
    exact hm (Or.inr ⟨b,x,a,trivial,trivial,trivial,hx,hw.2.1,h⟩)
  · intro x hx
    apply Classical.byContradiction
    intro h
    exact hm (Or.inl ⟨c,x,d,trivial,trivial,trivial,hx,hw.2.2.1,h⟩)

#print axioms hull_convex
#print axioms left_wing_reduction
#print axioms minimal_left_cover
#print axioms minimal_right_cover
#print axioms n_hull_exact
#print axioms minimalN_iff_winged
#print axioms convex_cover_iff
#print axioms fork_convex_out
#print axioms fork_convex_in
#print axioms minimal_bad_iff
#print axioms wing_matching
end FairConvex47
