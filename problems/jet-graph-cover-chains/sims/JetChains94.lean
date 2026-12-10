import Std

/-! Independent semantic proof of Galetto--Helmick--Walsh Q6.3.
    Predicates on arbitrary finite vertex types; no enumeration bound.
    Graph is simple and undirected. No Mathlib needed. -/
namespace JetChains94

abbrev Edge (V : Type) := V → V → Prop
abbrev SetV (V : Type) := V → Prop
variable {V : Type} (E : Edge V)

def Symmetric : Prop := ∀ u v, E u v → E v u
def Loopless : Prop := ∀ v, ¬ E v v

def Sub (I J : SetV V) : Prop := ∀ v, I v → J v
def Independent (I : SetV V) : Prop := ∀ u v, I u → I v → ¬ E u v
def Near (I : SetV V) (v : V) : Prop := ∃ w, I w ∧ E v w
def Rem (I : SetV V) (v : V) : Prop := ¬ I v ∧ ¬ Near E I v

def Good (I : SetV V) : Prop := Independent E I ∧
  ∀ v, Rem E I v → ∃ w, Rem E I w ∧ E v w

def MaxInd (I : SetV V) : Prop := Independent E I ∧ ∀ v, ¬ I v → Near E I v

def Inters (I : SetV V) : Prop := ∃ F : SetV V → Prop,
  (∃ J, F J) ∧ (∀ J, F J → MaxInd E J) ∧
  (∀ v, I v ↔ ∀ J, F J → J v)

theorem near_mono {I J : SetV V} (h : Sub I J) : Sub (Near E I) (Near E J) := by
  intro v hv
  obtain ⟨w, hw, he⟩ := hv
  exact ⟨w, h w hw, he⟩

theorem ind_not_near {I : SetV V} (hi : Independent E I) {v : V} (hv : I v) : ¬ Near E I v := by
  rintro ⟨w, hw, he⟩
  exact hi v w hv hw he

theorem independent_insert (hs : Symmetric E) (hl : Loopless E)
    {I : SetV V} (hi : Independent E I) {v : V} (hn : ¬ Near E I v) :
    Independent E (fun w => I w ∨ w = v) := by
  intro a b ha hb he
  rcases ha with ha | rfl <;> rcases hb with hb | rfl
  · exact hi _ _ ha hb he
  · exact hn ⟨a, ha, hs _ _ he⟩
  · exact hn ⟨b, hb, he⟩
  · exact hl _ he

-- Extend independent sets by scanning an arbitrary finite exhaustive list.
theorem extend_list (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (I : SetV V) (hi : Independent E I) :
    ∃ J : SetV V, Independent E J ∧ Sub I J ∧
      ∀ v, v ∈ L → J v ∨ Near E J v := by
  classical
  induction L generalizing I with
  | nil => exact ⟨I, hi, fun _ h => h, by simp⟩
  | cons a L ih =>
    by_cases h : I a ∨ Near E I a
    · obtain ⟨J,hJ,hsub,hdom⟩ := ih I hi
      refine ⟨J,hJ,hsub,?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with rfl | hv
      · exact h.elim (fun h => Or.inl (hsub _ h)) (fun h => Or.inr (near_mono E hsub _ h))
      · exact hdom _ hv
    · have hnot : ¬ Near E I a := fun hn => h (Or.inr hn)
      let I' : SetV V := fun w => I w ∨ w = a
      have hi' : Independent E I' := independent_insert E hs hl hi hnot
      obtain ⟨J,hJ,hsub,hdom⟩ := ih I' hi'
      refine ⟨J,hJ,fun v hv => hsub v (Or.inl hv),?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with rfl | hv
      · exact Or.inl (hsub _ (Or.inr rfl))
      · exact hdom _ hv

theorem extend_max (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (all : ∀ v, v ∈ L) {I : SetV V} (hi : Independent E I) :
    ∃ J, MaxInd E J ∧ Sub I J := by
  obtain ⟨J,hj,hsub,hdom⟩ := extend_list E hs hl L I hi
  exact ⟨J,⟨hj,fun v hv => (hdom v (all v)).resolve_left hv⟩,hsub⟩

-- The actual intersection-poset characterization, not an assumed axiom.
theorem good_iff_intersections (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (all : ∀ v, v ∈ L) (I : SetV V) : Good E I ↔ Inters E I := by
  classical
  constructor
  · intro ⟨hi,hr⟩
    let F : SetV V → Prop := fun J => MaxInd E J ∧ Sub I J
    have ex : ∃ J, F J := extend_max E hs hl L all hi
    refine ⟨F,ex,fun J h => h.1,?_⟩
    intro v
    constructor
    · intro hv J hJ
      exact hJ.2 _ hv
    · intro h
      apply Classical.byContradiction
      intro hv
      by_cases hn : Near E I v
      · obtain ⟨J,hJ,hsub⟩ := ex
        obtain ⟨w,hw,he⟩ := hn
        exact hJ.1 v w (h J ⟨hJ,hsub⟩) (hsub _ hw) he
      · obtain ⟨w,hw,he⟩ := hr v ⟨hv,hn⟩
        obtain ⟨J,hJ,hsub⟩ := extend_max E hs hl L all (independent_insert E hs hl hi hw.2)
        have hI : Sub I J := fun z hz => hsub z (Or.inl hz)
        exact hJ.1 v w (h J ⟨hJ,hI⟩) (hsub _ (Or.inr rfl)) he
  · rintro ⟨F,⟨J0,h0⟩,hF,hI⟩
    have hsub : ∀ J, F J → Sub I J := fun J hJ v hv => (hI v).mp hv J hJ
    refine ⟨fun u v hu hv => (hF J0 h0).1 u v (hsub _ h0 _ hu) (hsub _ h0 _ hv),?_⟩
    intro v hv
    have hex : ∃ J, F J ∧ ¬ J v := by
      apply Classical.byContradiction
      intro hh
      apply hv.1
      apply (hI v).mpr
      intro J hJ
      apply Classical.byContradiction
      intro hnv
      exact hh ⟨J,hJ,hnv⟩
    obtain ⟨J,hJ,hnv⟩ := hex
    obtain ⟨w,hw,he⟩ := (hF J hJ).2 v hnv
    refine ⟨w,⟨?_,?_⟩,he⟩
    · exact fun h => hv.2 ⟨w,h,he⟩
    · rintro ⟨z,hz,hez⟩
      exact (hF J hJ).1 w z hw (hsub _ hJ _ hz) hez

def Cover (k : Nat) (x : V → Nat) : Prop := ∀ u v, E u v → k ≤ x u + x v
def Basic (k : Nat) (x : V → Nat) : Prop := (∀ v, x v ≤ k) ∧ Cover E k x ∧
  ∀ v, 0 < x v → ∃ w, E v w ∧ x v + x w = k

def Low (x : V → Nat) (t : Nat) : SetV V := fun v => x v ≤ t

theorem near_low_iff {k : Nat} {x : V → Nat} (hb : Basic E k x)
    {t : Nat} (ht : t < k) (v : V) : Near E (Low x t) v ↔ k - t ≤ x v := by
  constructor
  · rintro ⟨w,hw,he⟩
    have hc := hb.2.1 v w he
    simp [Low] at hw
    omega
  · intro hv
    have hx : 0 < x v := by omega
    obtain ⟨w,he,htight⟩ := hb.2.2 v hx
    exact ⟨w,by simp [Low]; omega,he⟩

theorem low_good {k : Nat} {x : V → Nat} (hb : Basic E k x)
    {t : Nat} (ht : 2*t < k) : Good E (Low x t) := by
  have htk : t < k := by omega
  refine ⟨?_,?_⟩
  · intro u v hu hv he
    have hc := hb.2.1 u v he
    simp [Low] at hu hv
    omega
  · intro v hv
    have h1 : t < x v := by simpa [Low] using hv.1
    have h2 : x v < k-t := Nat.lt_of_not_ge (fun h => hv.2 ((near_low_iff E hb htk v).2 h))
    obtain ⟨w,he,hwt⟩ := hb.2.2 v (by omega)
    refine ⟨w,⟨?_,?_⟩,he⟩
    · simp [Low]; omega
    · intro hn
      have h := (near_low_iff E hb htk w).1 hn
      omega

def Half (k : Nat) := (k-1)/2

def GoodChain (k : Nat) (I : Nat → SetV V) : Prop :=
  (∀ s t, s ≤ t → t ≤ Half k → Sub (I s) (I t)) ∧
  (∀ t, t ≤ Half k → Good E (I t)) ∧
  (k % 2 = 1 → MaxInd E (I (Half k)))

theorem half_lt {k t : Nat} (hk : 0 < k) (ht : t ≤ Half k) : 2*t < k := by
  unfold Half at ht
  omega

theorem basic_to_chain {k : Nat} (hk : 0 < k) {x : V → Nat} (hb : Basic E k x) :
    GoodChain E k (Low x) := by
  refine ⟨fun s t hst _ v hv => Nat.le_trans hv hst,fun t ht => low_good E hb (half_lt hk ht),?_⟩
  intro hp
  have hh : Half k < k := by unfold Half; omega
  refine ⟨(low_good E hb (half_lt hk (Nat.le_refl (Half k)))).1,?_⟩
  intro v hv
  have hv' : Half k < x v := by simpa [Low] using hv
  apply (near_low_iff E hb hh v).2
  unfold Half at *
  omega

-- Pure monotone threshold coding. This lemma constructs a first-entry time
-- or proves that the vertex never enters the bounded chain.
theorem first_exists (P : Nat → Prop) (h : Nat) (hex : ∃ i, i ≤ h ∧ P i) :
    ∃ i, i ≤ h ∧ P i ∧ ∀ j, j < i → ¬ P j := by
  classical
  induction h with
  | zero =>
    obtain ⟨i,hi,hp⟩ := hex
    have hi0 : i = 0 := by omega
    subst i
    exact ⟨0,Nat.le_refl 0,hp,by omega⟩
  | succ h ih =>
    by_cases he : ∃ i, i ≤ h ∧ P i
    · obtain ⟨i,hi,hp,hmin⟩ := ih he
      exact ⟨i,by omega,hp,hmin⟩
    · obtain ⟨i,hi,hp⟩ := hex
      have hi' : i = h+1 := by
        apply Classical.byContradiction
        intro hn
        exact he ⟨i,by omega,hp⟩
      subst i
      refine ⟨h+1,Nat.le_refl _,hp,?_⟩
      intro j hj hpj
      exact he ⟨j,by omega,hpj⟩

def First (P : Nat → Prop) (h i : Nat) : Prop := i ≤ h ∧ P i ∧ ∀ j, j < i → ¬ P j

theorem first_iff {P : Nat → Prop} {h i t : Nat} (hf : First P h i)
    (hm : ∀ s t, s ≤ t → t ≤ h → P s → P t) (ht : t ≤ h) : P t ↔ i ≤ t := by
  constructor
  · intro hp
    apply Classical.byContradiction
    intro hn
    exact hf.2.2 t (by omega) hp
  · intro hit
    exact hm i t hit ht hf.2.1

-- We avoid an opaque chosen inverse: prove a local unique weight characterized
-- simultaneously by membership in the low and high threshold sets.
def Codes (k : Nat) (I : Nat → SetV V) (v : V) (z : Nat) : Prop :=
  z ≤ k ∧ ∀ t, t ≤ Half k → (I t v ↔ z ≤ t) ∧ (Near E (I t) v ↔ k-t ≤ z)

theorem codes_exist {k : Nat} (hk : 0 < k) {I : Nat → SetV V}
    (hc : GoodChain E k I) (v : V) : ∃ z, Codes E k I v z := by
  classical
  let h := Half k
  have hmono : ∀ s t, s ≤ t → t ≤ h → I s v → I t v := fun s t hst ht => hc.1 s t hst ht v
  have hnmono : ∀ s t, s ≤ t → t ≤ h → Near E (I s) v → Near E (I t) v :=
    fun s t hst ht => near_mono E (hc.1 s t hst ht) v
  have hnot : ¬(I h v ∧ Near E (I h) v) := fun hh => ind_not_near E (hc.2.1 h (Nat.le_refl _)).1 hh.1 hh.2
  have hhk : 2*h < k := half_lt hk (Nat.le_refl (Half k))
  by_cases hi : ∃ t, t ≤ h ∧ I t v
  · obtain ⟨i,hfi⟩ := first_exists (fun t => I t v) h hi
    have hih : i ≤ h := hfi.1
    have hiv : I h v := hmono i h hih (Nat.le_refl _) hfi.2.1
    have hn : ∀ t, t ≤ h → ¬ Near E (I t) v := fun t ht hn => hnot ⟨hiv,hnmono t h ht (Nat.le_refl _) hn⟩
    refine ⟨i,by omega,?_⟩
    intro t ht
    refine ⟨first_iff (P := fun t => I t v) hfi hmono ht,?_⟩
    constructor
    · intro hx; exact False.elim (hn t ht hx)
    · intro hx; omega
  · by_cases hn : ∃ t, t ≤ h ∧ Near E (I t) v
    · obtain ⟨i,hfi⟩ := first_exists (fun t => Near E (I t) v) h hn
      have hih : i ≤ h := hfi.1
      refine ⟨k-i,by omega,?_⟩
      intro t ht
      refine ⟨?_,?_⟩
      · constructor
        · intro hp
          exact False.elim (hi ⟨t,ht,hp⟩)
        · intro hp
          omega
      · have heq := first_iff (P := fun t => Near E (I t) v) hfi hnmono ht
        constructor
        · intro hp
          have hit := heq.mp hp
          omega
        · intro hp
          apply heq.mpr
          omega
    · have heven : k % 2 = 0 := by
        apply Classical.byContradiction
        intro he
        have ho : k % 2 = 1 := by omega
        have hm := hc.2.2 ho
        have hi' : ¬ I h v := fun hv => hi ⟨h,Nat.le_refl _,hv⟩
        exact hn ⟨h,Nat.le_refl _,hm.2 v hi'⟩
      have hrel : h+1 = k/2 := by dsimp [h,Half]; omega
      refine ⟨k/2,by omega,?_⟩
      intro t ht
      constructor <;> constructor
      · intro hp; exact False.elim (hi ⟨t,ht,hp⟩)
      · intro hp; omega
      · intro hp; exact False.elim (hn ⟨t,ht,hp⟩)
      · intro hp; omega

theorem codes_unique {k : Nat} (hk : 0 < k) {I : Nat → SetV V} {v : V}
    {a b : Nat} (ha : Codes E k I v a) (hb : Codes E k I v b) : a = b := by
  have ah := ha.1
  have bh := hb.1
  let h := Half k
  apply Classical.byContradiction
  intro hab
  rcases Nat.lt_or_gt_of_ne hab with hlt | hgt
  · by_cases hl : a ≤ h
    · have hI := ((ha.2 a hl).1).2 (Nat.le_refl _)
      have h' := ((hb.2 a hl).1).1 hI
      omega
    · have hih : k-b ≤ h := by dsimp [h,Half] at *; omega
      have hn := ((hb.2 (k-b) hih).2).2 (by omega)
      have h' := ((ha.2 (k-b) hih).2).1 hn
      omega
  · by_cases hl : b ≤ h
    · have hI := ((hb.2 b hl).1).2 (Nat.le_refl _)
      have h' := ((ha.2 b hl).1).1 hI
      omega
    · have hih : k-a ≤ h := by dsimp [h,Half] at *; omega
      have hn := ((ha.2 (k-a) hih).2).2 (by omega)
      have h' := ((hb.2 (k-a) hih).2).1 hn
      omega


theorem codes_basic {k : Nat} (hk : 0 < k) (hs : Symmetric E)
    {I : Nat → SetV V} (hc : GoodChain E k I) {x : V → Nat}
    (hx : ∀ v, Codes E k I v (x v)) : Basic E k x := by
  let h := Half k
  have hhk : 2*h < k := half_lt hk (Nat.le_refl (Half k))
  have hh2 : k ≤ 2*(h+1) := by dsimp [h,Half]; omega
  have lowedge : ∀ u v, E u v → x u ≤ h → k ≤ x u + x v := by
    intro u v he hu
    have hi := ((hx u).2 (x u) hu).1.mpr (Nat.le_refl _)
    have hn : Near E (I (x u)) v := ⟨u,hi,hs _ _ he⟩
    have hv := ((hx v).2 (x u) hu).2.mp hn
    omega
  have hcov : Cover E k x := by
    intro u v he
    by_cases hu : x u ≤ h
    · exact lowedge _ _ he hu
    · by_cases hv : x v ≤ h
      · have he' := lowedge _ _ (hs _ _ he) hv
        omega
      · omega
  refine ⟨fun v => (hx v).1,hcov,?_⟩
  intro v hv
  by_cases hlo : x v ≤ h
  · let t := x v - 1
    have ht : t ≤ h := by omega
    have ht' : t < x v := by omega
    have hr : Rem E (I t) v := by
      refine ⟨?_,?_⟩
      · intro hi
        have hv' := ((hx v).2 t ht).1.mp hi
        omega
      · intro hn
        have hv' := ((hx v).2 t ht).2.mp hn
        omega
    obtain ⟨w,hw,he⟩ := (hc.2.1 t ht).2 v hr
    have hiv := ((hx v).2 (x v) hlo).1.mpr (Nat.le_refl _)
    have hnear : Near E (I (x v)) w := ⟨v,hiv,hs _ _ he⟩
    have hw1 := ((hx w).2 (x v) hlo).2.mp hnear
    have hw2 : x w < k-t := Nat.lt_of_not_ge (fun hw' => hw.2 (((hx w).2 t ht).2.mpr hw'))
    exact ⟨w,he,by omega⟩
  · by_cases hhi : k - h ≤ x v
    · let t := k - x v
      have ht : t ≤ h := by omega
      have hvk := (hx v).1
      have hn := ((hx v).2 t ht).2.mpr (by omega)
      obtain ⟨w,hiw,he⟩ := hn
      have hw := ((hx w).2 t ht).1.mp hiw
      have hc' := hcov v w he
      exact ⟨w,he,by omega⟩
    · have hmid : 2*x v = k := by omega
      have hr : Rem E (I h) v := by
        refine ⟨?_,?_⟩
        · intro hi; exact hlo (((hx v).2 h (Nat.le_refl _)).1.mp hi)
        · intro hn; exact hhi (((hx v).2 h (Nat.le_refl _)).2.mp hn)
      obtain ⟨w,hw,he⟩ := (hc.2.1 h (Nat.le_refl _)).2 v hr
      have hw1 : h < x w := Nat.lt_of_not_ge (fun hp => hw.1 (((hx w).2 h (Nat.le_refl _)).1.mpr hp))
      have hw2 : x w < k-h := Nat.lt_of_not_ge (fun hp => hw.2 (((hx w).2 h (Nat.le_refl _)).2.mpr hp))
      exact ⟨w,he,by omega⟩

-- Full existence and uniqueness of the inverse. The value in the input
-- chain after Half k is immaterial and deliberately unconstrained.
theorem chain_iff_unique_basic {k : Nat} (hk : 0 < k) (hs : Symmetric E)
    (I : Nat → SetV V) : GoodChain E k I ↔
    ∃ x : V → Nat, Basic E k x ∧
      (∀ t, t ≤ Half k → ∀ v, I t v ↔ x v ≤ t) ∧
      ∀ y : V → Nat, Basic E k y →
        (∀ t, t ≤ Half k → ∀ v, I t v ↔ y v ≤ t) → y = x := by
  classical
  constructor
  · intro hc
    let x : V → Nat := fun v => Classical.choose (codes_exist E hk hc v)
    have hx : ∀ v, Codes E k I v (x v) := fun v => Classical.choose_spec (codes_exist E hk hc v)
    have hb := codes_basic E hk hs hc hx
    refine ⟨x,hb,fun t ht v => ((hx v).2 t ht).1,?_⟩
    intro y hy hyI
    funext v
    apply codes_unique E hk (b := x v) _ (hx v)
    refine ⟨hy.1 v,?_⟩
    intro t ht
    have he : Near E (I t) v ↔ Near E (Low y t) v := by
      constructor <;> rintro ⟨w,hw,he⟩
      · exact ⟨w,(hyI t ht w).mp hw,he⟩
      · exact ⟨w,(hyI t ht w).mpr hw,he⟩
    exact ⟨hyI t ht v,he.trans (near_low_iff E hy (by have hp := half_lt hk ht; omega) v)⟩
  · rintro ⟨x,hx,hI,_⟩
    have hc := basic_to_chain E hk hx
    have heq : ∀ t, t ≤ Half k → I t = Low x t := by
      intro t ht
      funext v
      exact propext (hI t ht v)
    refine ⟨?_,?_,?_⟩
    · intro s t hst ht
      rw [heq s (Nat.le_trans hst ht),heq t ht]
      exact hc.1 s t hst ht
    · intro t ht
      rw [heq t ht]
      exact hc.2.1 t ht
    · intro ho
      rw [heq (Half k) (Nat.le_refl _)]
      exact hc.2.2 ho

-- Literal jet graph, with layers 0,...,k-1, and its actual minimal covers.
abbrev JetV (V : Type) (k : Nat) := V × Fin k

def JetEdge (k : Nat) (p q : JetV V k) : Prop := E p.1 q.1 ∧ p.2.val + q.2.val < k

def VertexCover (k : Nat) (C : SetV (JetV V k)) : Prop :=
  ∀ p q, JetEdge E k p q → C p ∨ C q

def MinCover (k : Nat) (C : SetV (JetV V k)) : Prop :=
  VertexCover E k C ∧ ∀ D, VertexCover E k D → Sub D C → Sub C D

def Prefix {k : Nat} (x : V → Nat) (p : JetV V k) : Prop := p.2.val < x p.1

theorem jet_symm {k : Nat} (hs : Symmetric E) : Symmetric (JetEdge E k) := by
  intro p q hp
  exact ⟨hs _ _ hp.1,by have h := hp.2; omega⟩

theorem jet_loopless {k : Nat} (hl : Loopless E) : Loopless (JetEdge E k) := by
  intro p hp
  exact hl _ hp.1

theorem mincover_witness {k : Nat} (hs : Symmetric E) (hl : Loopless E)
    (C : SetV (JetV V k)) : MinCover E k C ↔
      VertexCover E k C ∧ ∀ p, C p → ∃ q, JetEdge E k p q ∧ ¬ C q := by
  classical
  constructor
  · intro hm
    refine ⟨hm.1,?_⟩
    intro p hp
    apply Classical.byContradiction
    intro hn
    let D : SetV (JetV V k) := fun q => C q ∧ q ≠ p
    have hn' : ∀ q, JetEdge E k p q → C q := by
      intro q he
      apply Classical.byContradiction
      intro hq
      exact hn ⟨q,he,hq⟩
    have hD : VertexCover E k D := by
      intro a b he
      by_cases ha : a = p
      · subst a
        exact Or.inr ⟨hn' b he,fun hb => jet_loopless E hl p (hb ▸ he)⟩
      · by_cases hb : b = p
        · subst b
          exact Or.inl ⟨hn' a (jet_symm E hs a p he),ha⟩
        · exact (hm.1 a b he).elim (fun h => Or.inl ⟨h,ha⟩) (fun h => Or.inr ⟨h,hb⟩)
    exact (hm.2 D hD (fun q hq => hq.1) p hp).2 rfl
  · rintro ⟨hc,hw⟩
    refine ⟨hc,?_⟩
    intro D hD hsub p hp
    obtain ⟨q,he,hnq⟩ := hw p hp
    exact (hD p q he).resolve_right (fun h => hnq (hsub q h))

theorem mincover_downward {k : Nat} (hs : Symmetric E) (hl : Loopless E)
    {C : SetV (JetV V k)} (hc : MinCover E k C) (v : V) (i j : Fin k)
    (hij : i.val ≤ j.val) (hj : C (v,j)) : C (v,i) := by
  obtain ⟨q,he,hnq⟩ := ((mincover_witness E hs hl C).mp hc).2 (v,j) hj
  have h := he.2
  exact (hc.1 (v,i) q ⟨he.1,by simp at h ⊢; omega⟩).resolve_right hnq

theorem mincover_prefix {k : Nat} (hs : Symmetric E) (hl : Loopless E)
    {C : SetV (JetV V k)} (hc : MinCover E k C) :
    ∃ x : V → Nat, (∀ v, x v ≤ k) ∧ ∀ p, C p ↔ Prefix x p := by
  classical
  have hex : ∀ v : V, ∃ z, z ≤ k ∧ ∀ i : Fin k, C (v,i) ↔ i.val < z := by
    intro v
    let P : Nat → Prop := fun j => ∃ i : Fin k, i.val = j ∧ ¬ C (v,i)
    by_cases h : ∃ j, j ≤ k ∧ P j
    · obtain ⟨z,hz,hP,hmin⟩ := first_exists P k h
      obtain ⟨j,hj,hnot⟩ := hP
      refine ⟨z,hz,?_⟩
      intro i
      constructor
      · intro hi
        apply Classical.byContradiction
        intro hni
        exact hnot (mincover_downward E hs hl hc v j i (by omega) hi)
      · intro hi
        apply Classical.byContradiction
        intro hni
        exact hmin i.val hi ⟨i,rfl,hni⟩
    · refine ⟨k,Nat.le_refl _,?_⟩
      intro i
      constructor
      · intro _; exact i.isLt
      · intro _
        apply Classical.byContradiction
        intro hni
        exact h ⟨i.val,by omega,i,rfl,hni⟩
  let x : V → Nat := fun v => Classical.choose (hex v)
  exact ⟨x,fun v => (Classical.choose_spec (hex v)).1,fun p => (Classical.choose_spec (hex p.1)).2 p.2⟩

theorem prefix_cover_iff {k : Nat} (x : V → Nat) : VertexCover E k (Prefix x) ↔ Cover E k x := by
  constructor
  · intro hc u v he
    apply Classical.byContradiction
    intro h
    let p : JetV V k := (u,⟨x u,by omega⟩)
    let q : JetV V k := (v,⟨x v,by omega⟩)
    have hpq : JetEdge E k p q := ⟨he,by dsimp [p,q]; omega⟩
    rcases hc p q hpq with hp | hq
    · exact Nat.lt_irrefl _ hp
    · exact Nat.lt_irrefl _ hq
  · intro hc p q he
    by_cases hp : Prefix x p
    · exact Or.inl hp
    · apply Or.inr
      have hh := hc p.1 q.1 he.1
      have hh' := he.2
      unfold Prefix at *
      omega

theorem prefix_basic_iff {k : Nat} (hs : Symmetric E) (hl : Loopless E)
    (x : V → Nat) (hb : ∀ v, x v ≤ k) : MinCover E k (Prefix x) ↔ Basic E k x := by
  rw [mincover_witness E hs hl, prefix_cover_iff E x]
  constructor
  · rintro ⟨hc,hw⟩
    refine ⟨hb,hc,?_⟩
    intro v hv
    let p : JetV V k := (v,⟨x v-1,by have hk := hb v; omega⟩)
    have hp : Prefix x p := by unfold Prefix; dsimp [p]; omega
    obtain ⟨q,he,hq⟩ := hw p hp
    have hcov := hc p.1 q.1 he.1
    have hlt := he.2
    refine ⟨q.1,he.1,?_⟩
    unfold Prefix at hq
    dsimp [p] at hcov hlt
    omega
  · intro h
    refine ⟨h.2.1,?_⟩
    intro p hp
    have hpos : 0 < x p.1 := by unfold Prefix at hp; omega
    obtain ⟨w,he,ht⟩ := h.2.2 p.1 hpos
    let q : JetV V k := (w,⟨x w,by omega⟩)
    refine ⟨q,⟨he,?_⟩,?_⟩
    · unfold Prefix at hp
      dsimp [q]
      omega
    · exact Nat.lt_irrefl _

-- Direct statement using only intersections of maximal independent sets of G.
def InterChain (k : Nat) (I : Nat → SetV V) : Prop :=
  (∀ s t, s ≤ t → t ≤ Half k → Sub (I s) (I t)) ∧
  (∀ t, t ≤ Half k → Inters E (I t)) ∧
  (k % 2 = 1 → MaxInd E (I (Half k)))

theorem interchain_iff_good (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (all : ∀ v, v ∈ L) (k : Nat) (I : Nat → SetV V) :
    InterChain E k I ↔ GoodChain E k I := by
  constructor
  · intro h
    exact ⟨h.1,fun t ht => (good_iff_intersections E hs hl L all (I t)).mpr (h.2.1 t ht),h.2.2⟩
  · intro h
    exact ⟨h.1,fun t ht => (good_iff_intersections E hs hl L all (I t)).mp (h.2.1 t ht),h.2.2⟩

-- Exact bijection, expressed as existence/uniqueness in both directions.
theorem literal_to_interchain {k : Nat} (hk : 0 < k) (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (all : ∀ v, v ∈ L) (C : SetV (JetV V k)) (hc : MinCover E k C) :
    ∃ x : V → Nat, Basic E k x ∧ (∀ p, C p ↔ Prefix x p) ∧ InterChain E k (Low x) := by
  obtain ⟨x,hb,hp⟩ := mincover_prefix E hs hl hc
  have heq : C = Prefix x := by funext p; exact propext (hp p)
  have hx : Basic E k x := (prefix_basic_iff E hs hl x hb).mp (heq ▸ hc)
  exact ⟨x,hx,hp,(interchain_iff_good E hs hl L all k (Low x)).mpr (basic_to_chain E hk hx)⟩

theorem interchain_to_literal {k : Nat} (hk : 0 < k) (hs : Symmetric E) (hl : Loopless E)
    (L : List V) (all : ∀ v, v ∈ L) (I : Nat → SetV V) (hc : InterChain E k I) :
    ∃ x : V → Nat, (∀ v, x v ≤ k) ∧ MinCover E k (Prefix x) ∧
      (∀ t, t ≤ Half k → ∀ v, I t v ↔ x v ≤ t) ∧
      ∀ y : V → Nat, (∀ v, y v ≤ k) → MinCover E k (Prefix y) →
        (∀ t, t ≤ Half k → ∀ v, I t v ↔ y v ≤ t) → y = x := by
  obtain ⟨x,hb,hi,hu⟩ := (chain_iff_unique_basic E hk hs I).mp
    ((interchain_iff_good E hs hl L all k I).mp hc)
  exact ⟨x,hb.1,(prefix_basic_iff E hs hl x hb.1).mpr hb,hi,
    fun y hy hm hI => hu y ((prefix_basic_iff E hs hl y hy).mp hm) hI⟩

-- Different bounded weight vectors really give different literal covers.
theorem prefix_injective {k : Nat} {x y : V → Nat}
    (hx : ∀ v, x v ≤ k) (hy : ∀ v, y v ≤ k)
    (hp : ∀ p : JetV V k, Prefix x p ↔ Prefix y p) : x = y := by
  funext v
  have h1 := hx v
  have h2 := hy v
  apply Classical.byContradiction
  intro hn
  rcases Nat.lt_or_gt_of_ne hn with h | h
  · let p : JetV V k := (v,⟨x v,by omega⟩)
    exact Nat.lt_irrefl _ ((hp p).mpr h)
  · let p : JetV V k := (v,⟨y v,by omega⟩)
    exact Nat.lt_irrefl _ ((hp p).mp h)

-- Maximal independent is the literal maximality condition; its complement is
-- an inclusion-minimal base vertex cover, as required by the source.
def BaseCover (C : SetV V) : Prop := ∀ u v, E u v → C u ∨ C v

def BaseMinCover (C : SetV V) : Prop := BaseCover E C ∧
  ∀ D, BaseCover E D → Sub D C → Sub C D

theorem complement_mincover_iff (hs : Symmetric E) (hl : Loopless E)
    (I : SetV V) : BaseMinCover E (fun v => ¬ I v) ↔ MaxInd E I := by
  classical
  constructor
  · intro hm
    have hi : Independent E I := by
      intro u v hu hv he
      exact (hm.1 u v he).elim (fun h => h hu) (fun h => h hv)
    refine ⟨hi,?_⟩
    intro v hv
    apply Classical.byContradiction
    intro hn
    let J : SetV V := fun w => I w ∨ w = v
    have hj := independent_insert E hs hl hi hn
    let D : SetV V := fun w => ¬ J w
    have hD : BaseCover E D := by
      intro u w he
      by_cases hu : J u
      · exact Or.inr (fun hw => hj u w hu hw he)
      · exact Or.inl hu
    have hsub : Sub D (fun w => ¬ I w) := fun w hw hiw => hw (Or.inl hiw)
    exact hm.2 D hD hsub v hv (Or.inr rfl)
  · intro hi
    have hc : BaseCover E (fun v => ¬ I v) := by
      intro u v he
      by_cases hu : I u
      · exact Or.inr (fun hv => hi.1 u v hu hv he)
      · exact Or.inl hu
    refine ⟨hc,?_⟩
    intro D hD hsub v hv
    obtain ⟨w,hw,he⟩ := hi.2 v hv
    exact (hD v w he).resolve_right (fun hd => hsub w hd hw)

#print axioms complement_mincover_iff
#print axioms good_iff_intersections
#print axioms basic_to_chain
#print axioms codes_exist
#print axioms codes_unique
#print axioms codes_basic
#print axioms chain_iff_unique_basic
#print axioms mincover_prefix
#print axioms prefix_basic_iff
#print axioms literal_to_interchain
#print axioms interchain_to_literal
#print axioms prefix_injective

end JetChains94
