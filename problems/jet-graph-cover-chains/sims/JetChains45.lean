import Std
set_option maxHeartbeats 3000000

namespace JetChains45

variable {V : Type} (E : V → V → Prop)

/-- The order-(k-1) jet of a graph, with only genuine layer vertices. -/
abbrev Layer (V : Type) (k : Nat) := V × Fin k

def JetAdj (k : Nat) (a b : Layer V k) : Prop := E a.1 b.1 ∧ a.2.val + b.2.val < k

def JetCover (k : Nat) (C : Layer V k → Prop) : Prop :=
  ∀ a b, JetAdj E k a b → C a ∨ C b

def JetMinimal (k : Nat) (C : Layer V k → Prop) : Prop :=
  JetCover E k C ∧ ∀ D, JetCover E k D → (∀ a, D a → C a) → ∀ a, C a → D a

def Independent (I : V → Prop) : Prop := ∀ u v, I u → I v → ¬ E u v

def Neigh (I : V → Prop) (v : V) : Prop := ∃ u, I u ∧ E u v

def Resid (I : V → Prop) (v : V) : Prop := ¬ I v ∧ ¬ Neigh E I v

def NoIsolated (I : V → Prop) : Prop := ∀ v, Resid E I v → ∃ u, Resid E I u ∧ E v u

def MaxIndependent (I : V → Prop) : Prop := Independent E I ∧ ∀ v, ¬ I v → Neigh E I v

def Basic (k : Nat) (x : V → Nat) : Prop :=
  (∀ v, x v ≤ k) ∧ (∀ u v, E u v → k ≤ x u + x v) ∧
  (∀ v, 0 < x v → ∃ u, E v u ∧ x v + x u = k)

def Low (x : V → Nat) (t : Nat) (v : V) : Prop := x v ≤ t

def Prefix (k : Nat) (x : V → Nat) (v : Layer V k) : Prop := v.2.val < x v.1

variable (sym : ∀ u v, E u v → E v u)

/-- Low level sets are independent whenever twice the threshold is below k. -/
theorem low_independent (k t : Nat) (x : V → Nat) (hb : Basic E k x) (ht : 2*t < k) :
    Independent E (Low x t) := by
  intro u v hu hv he
  have h := hb.2.1 u v he
  simp [Low] at hu hv
  omega

include sym in
/-- Exact, two-way high-weight characterization using tight edge witnesses. -/
theorem neigh_low_iff (k t : Nat) (x : V → Nat) (hb : Basic E k x) (ht : 2*t < k) (v : V) :
    Neigh E (Low x t) v ↔ k-t ≤ x v := by
  constructor
  · rintro ⟨u,hu,he⟩
    have h := hb.2.1 u v he
    simp [Low] at hu
    omega
  · intro h
    obtain ⟨u,he,hs⟩ := hb.2.2 v (by omega)
    exact ⟨u,by unfold Low; omega,sym v u he⟩

include sym in
theorem resid_low_iff (k t : Nat) (x : V → Nat) (hb : Basic E k x) (ht : 2*t < k) (v : V) :
    Resid E (Low x t) v ↔ t < x v ∧ x v < k-t := by
  unfold Resid
  rw [neigh_low_iff E sym k t x hb ht v]
  unfold Low
  omega

include sym in
theorem residual_no_isolated (k t : Nat) (x : V → Nat) (hb : Basic E k x) (ht : 2*t < k) :
    NoIsolated E (Low x t) := by
  intro v hv
  have h := (resid_low_iff E sym k t x hb ht v).mp hv
  obtain ⟨u,he,hs⟩ := hb.2.2 v (by omega)
  exact ⟨u,(resid_low_iff E sym k t x hb ht u).mpr ⟨by omega,by omega⟩,he⟩

include sym in
theorem odd_final_maximal (h : Nat) (x : V → Nat) (hb : Basic E (2*h+1) x) :
    MaxIndependent E (Low x h) := by
  refine ⟨low_independent E _ _ x hb (by omega),?_⟩
  intro v hv
  apply (neigh_low_iff E sym _ _ x hb (by omega) v).mpr
  unfold Low at hv
  omega

/-- A minimal jet cover has a downclosed prefix in each fiber. -/
theorem minimal_prefix (k : Nat) (C : Layer V k → Prop) (hc : JetMinimal E k C)
    (v : V) (i j : Fin k) (hij : i.val < j.val) (hj : C (v,j)) : C (v,i) := by
  classical
  by_cases hi : C (v,i)
  · exact hi
  exfalso
  let D : Layer V k → Prop := fun a => C a ∧ a ≠ (v,j)
  have hD : JetCover E k D := by
    intro a b hab
    have hab' := hc.1 a b hab
    by_cases ha : a = (v,j)
    · subst a
      have hsum : j.val + b.2.val < k := hab.2
      have hb : C b := (hc.1 (v,i) b ⟨hab.1,by change i.val + b.2.val < k; omega⟩).resolve_left hi
      have hneq : b ≠ (v,j) := by
        intro h
        subst b
        have hsum2 : j.val + j.val < k := hab.2
        have hx := (hc.1 (v,i) (v,i) ⟨hab.1,by change i.val + i.val < k; omega⟩)
        exact hi (hx.elim id id)
      exact Or.inr ⟨hb,hneq⟩
    · by_cases hb : b = (v,j)
      · subst b
        have hsum : a.2.val + j.val < k := hab.2
        have ha' : C a := (hc.1 a (v,i) ⟨hab.1,by change a.2.val + i.val < k; omega⟩).resolve_right hi
        exact Or.inl ⟨ha',ha⟩
      · exact hab'.elim (fun h => Or.inl ⟨h,ha⟩) (fun h => Or.inr ⟨h,hb⟩)
  have h := hc.2 D hD (fun _ h => h.1) (v,j) hj
  exact h.2 rfl

/-- An elementary bound on the prefix weight is enough for the iff. -/
theorem prefix_is_cover_iff (k : Nat) (x : V → Nat) (_hx : ∀ v, x v ≤ k) :
    JetCover E k (Prefix k x) ↔ ∀ u v, E u v → k ≤ x u + x v := by
  constructor
  · intro hc u v he
    by_cases hn : k ≤ x u + x v
    · exact hn
    exfalso
    have hu : x u < k := by omega
    have hv : x v < k := by omega
    have h := hc (u,⟨x u,hu⟩) (v,⟨x v,hv⟩) ⟨he,by change x u + x v < k; omega⟩
    simp [Prefix] at h
  · intro hc a b hab
    have h := hc a.1 b.1 hab.1
    have hj := hab.2
    simp [Prefix]
    omega


/-- The actual prefixes of a basic weight are inclusion-minimal. -/
theorem basic_prefix_minimal (k : Nat) (x : V → Nat) (hb : Basic E k x) :
    JetMinimal E k (Prefix k x) := by
  refine ⟨(prefix_is_cover_iff E k x hb.1).mpr hb.2.1, ?_⟩
  intro D hD hsub a ha
  have hpos : 0 < x a.1 := by unfold Prefix at ha; omega
  obtain ⟨u,he,ht⟩ := hb.2.2 a.1 hpos
  have hu : x u < k := by omega
  let b : Layer V k := (u,⟨x u,hu⟩)
  have hn : ¬ D b := by
    intro h
    have hh := hsub b h
    simp [Prefix,b] at hh
  exact (hD a b ⟨he,by change a.2.val + x u < k; unfold Prefix at ha; omega⟩).resolve_right hn

/-- Finite initial segments of any linearly ordered layer fiber have a cutoff. -/
theorem exists_threshold (k : Nat) (A : Fin k → Prop)
    (down : ∀ i j : Fin k, i.val < j.val → A j → A i) :
    ∃ x : Nat, x ≤ k ∧ ∀ i : Fin k, A i ↔ i.val < x := by
  classical
  induction k with
  | zero => exact ⟨0,by omega,fun i => Fin.elim0 i⟩
  | succ k ih =>
    by_cases h : A (Fin.last k)
    · refine ⟨k+1,by omega,fun i => ⟨fun _ => i.isLt,?_⟩⟩
      intro hi
      by_cases he : i.val = k
      · have hh : i = Fin.last k := Fin.ext he
        rw [hh]; exact h
      · exact down i (Fin.last k) (by change i.val < k; omega) h
    · let B : Fin k → Prop := fun i => A i.castSucc
      obtain ⟨x,hx,hcut⟩ := ih B (fun i j hij hj => down i.castSucc j.castSucc hij hj)
      refine ⟨x,by omega,fun i => ?_⟩
      by_cases hi : i.val < k
      · let i' : Fin k := ⟨i.val,hi⟩
        have he : i'.castSucc = i := Fin.ext rfl
        have hh := hcut i'
        change A i'.castSucc ↔ i.val < x at hh
        rw [he] at hh
        exact hh
      · have he : i = Fin.last k := Fin.ext (by change i.val = k; have := i.isLt; omega)
        rw [he]
        exact ⟨fun hh => False.elim (h hh),fun hh => False.elim (by change k < x at hh; omega)⟩

/-- A minimal jet cover has a globally defined prefix weight. -/
theorem minimal_has_prefix (k : Nat) (C : Layer V k → Prop) (hc : JetMinimal E k C) :
    ∃ x : V → Nat, (∀ v, x v ≤ k) ∧ C = Prefix k x := by
  classical
  have h : ∀ v : V, ∃ n : Nat, n ≤ k ∧ ∀ i : Fin k, C (v,i) ↔ i.val < n := by
    intro v
    exact exists_threshold k (fun i => C (v,i)) (minimal_prefix E k C hc v)
  let x : V → Nat := fun v => Classical.choose (h v)
  refine ⟨x,fun v => (Classical.choose_spec (h v)).1,?_⟩
  funext a
  exact propext ((Classical.choose_spec (h a.1)).2 a.2)

include sym in
/-- A selected vertex of a minimal cover has an omitted neighbor, in a simple graph. -/
theorem minimal_tight_neighbor (k : Nat) (C : Layer V k → Prop) (hc : JetMinimal E k C)
    (irr : ∀ v, ¬ E v v) (a : Layer V k) (ha : C a) :
    ∃ b, JetAdj E k a b ∧ ¬ C b := by
  classical
  by_cases h : ∃ b, JetAdj E k a b ∧ ¬ C b
  · exact h
  exfalso
  let D : Layer V k → Prop := fun b => C b ∧ b ≠ a
  have hd : JetCover E k D := by
    intro b c he
    by_cases hb : b = a
    · subst b
      exact Or.inr ⟨by
        by_cases hc' : C c
        · exact hc'
        · exact False.elim (h ⟨c,he,hc'⟩), by
          intro heq; subst c; exact irr a.1 he.1⟩
    · by_cases hc' : c = a
      · subst c
        exact Or.inl ⟨by
          by_cases hcb : C b
          · exact hcb
          · exact False.elim (h ⟨b,⟨sym b.1 a.1 he.1,by have := he.2; omega⟩,hcb⟩),hb⟩
      · exact (hc.1 b c he).elim (fun h => Or.inl ⟨h,hb⟩) (fun h => Or.inr ⟨h,hc'⟩)
  exact (hc.2 D hd (fun _ h => h.1) a ha).2 rfl

include sym in
theorem minimal_prefix_basic (k : Nat) (x : V → Nat) (hx : ∀ v, x v ≤ k)
    (hm : JetMinimal E k (Prefix k x)) (irr : ∀ v, ¬ E v v) : Basic E k x := by
  refine ⟨hx,(prefix_is_cover_iff E k x hx).mp hm.1,?_⟩
  intro v hv
  let a : Layer V k := (v,⟨x v - 1,by have := hx v; omega⟩)
  have ha : Prefix k x a := by change x v - 1 < x v; omega
  obtain ⟨b,he,hn⟩ := minimal_tight_neighbor E sym k (Prefix k x) hm irr a ha
  refine ⟨b.1,he.1,?_⟩
  have hh := (prefix_is_cover_iff E k x hx).mp hm.1 v b.1 he.1
  have hj : x v - 1 + b.2.val < k := he.2
  change ¬ b.2.val < x b.1 at hn
  omega

include sym in
theorem jet_minimal_iff_basic (k : Nat) (C : Layer V k → Prop) (irr : ∀ v, ¬ E v v) :
    JetMinimal E k C ↔ ∃ x : V → Nat, Basic E k x ∧ C = Prefix k x := by
  constructor
  · intro hm
    obtain ⟨x,hx,he⟩ := minimal_has_prefix E k C hm
    exact ⟨x,minimal_prefix_basic E sym k x hx (he ▸ hm) irr,he⟩
  · rintro ⟨x,hx,rfl⟩
    exact basic_prefix_minimal E k x hx


/-- A nested chain, with exactly the odd terminal condition. -/
def Chain (k h : Nat) (I : Nat → V → Prop) : Prop :=
  (k = 2*h+1 ∨ k = 2*h+2) ∧
  (∀ t, t ≤ h → Independent E (I t) ∧ NoIsolated E (I t)) ∧
  (∀ s t, s ≤ t → t ≤ h → ∀ v, I s v → I t v) ∧
  (k = 2*h+1 → MaxIndependent E (I h))

/-- Low/high membership encodes a weight, even at the middle layer. -/
def Spec (k h : Nat) (I : Nat → V → Prop) (x : V → Nat) : Prop :=
  ∀ v, x v ≤ k ∧ ∀ t, t ≤ h → (I t v ↔ x v ≤ t) ∧ (Neigh E (I t) v ↔ k-t ≤ x v)

include sym in
theorem basic_to_chain (k h : Nat) (x : V → Nat) (hb : Basic E k x)
    (hk : k = 2*h+1 ∨ k = 2*h+2) : Chain E k h (Low x) ∧ Spec E k h (Low x) x := by
  refine ⟨⟨hk, ?_, ?_, ?_⟩, ?_⟩
  · intro t ht
    have hkt : 2*t < k := by rcases hk with h|h <;> omega
    exact ⟨low_independent E k t x hb hkt,residual_no_isolated E sym k t x hb hkt⟩
  · intro s t hst ht v hv
    unfold Low at *
    omega
  · intro hodd
    subst k
    exact odd_final_maximal E sym h x hb
  · intro v
    refine ⟨hb.1 v, fun t ht => ⟨Iff.rfl,?_⟩⟩
    exact neigh_low_iff E sym k t x hb (by rcases hk with h|h <;> omega) v

/-- Earliest true stage, with a proof of absence before that stage. -/
theorem first_true (P : Nat → Prop) (h : Nat) (hex : ∃ t, t ≤ h ∧ P t) :
    ∃ t, t ≤ h ∧ P t ∧ ∀ u, u < t → ¬ P u := by
  classical
  induction h with
  | zero =>
    obtain ⟨t,ht,hp⟩ := hex
    have he : t = 0 := by omega
    subst t
    exact ⟨0,by omega,hp,fun u hu => False.elim (by omega)⟩
  | succ h ih =>
    by_cases hpre : ∃ t, t ≤ h ∧ P t
    · obtain ⟨t,ht,hp,hfirst⟩ := ih hpre
      exact ⟨t,by omega,hp,hfirst⟩
    · obtain ⟨t,ht,hp⟩ := hex
      have he : t = h+1 := by
        by_cases he : t = h+1
        · exact he
        · exact False.elim (hpre ⟨t,by omega,hp⟩)
      subst t
      exact ⟨h+1,by omega,hp,fun u hu hpu => hpre ⟨u,by omega,hpu⟩⟩

theorem neigh_mono (I J : V → Prop) (hm : ∀ v, I v → J v) (v : V) :
    Neigh E I v → Neigh E J v := by
  rintro ⟨u,hu,he⟩
  exact ⟨u,hm u hu,he⟩

theorem chain_low_high_disjoint (k h : Nat) (I : Nat → V → Prop)
    (hc : Chain E k h I) (s t : Nat) (hs : s ≤ h) (ht : t ≤ h) (v : V) :
    I s v → ¬ Neigh E (I t) v := by
  intro hv hn
  obtain ⟨u,hu,he⟩ := hn
  have hu' := hc.2.2.1 t h ht (by omega) u hu
  have hv' := hc.2.2.1 s h hs (by omega) v hv
  exact (hc.2.1 h (by omega)).1 u v hu' hv' he

/-- Existence of the inverse weight, without any finite enumeration of graphs. -/
theorem chain_has_spec (k h : Nat) (I : Nat → V → Prop) (hc : Chain E k h I) :
    ∃ x : V → Nat, Spec E k h I x := by
  classical
  have hw : ∀ v : V, ∃ n : Nat, n ≤ k ∧ ∀ t, t ≤ h →
      (I t v ↔ n ≤ t) ∧ (Neigh E (I t) v ↔ k-t ≤ n) := by
    intro v
    by_cases hlo : ∃ t, t ≤ h ∧ I t v
    · obtain ⟨i,hi,hiv,hfirst⟩ := first_true (fun t => I t v) h hlo
      refine ⟨i,by rcases hc.1 with h|h <;> omega,fun t ht => ⟨?_,?_⟩⟩
      · constructor
        · intro hv
          by_cases hle : i ≤ t
          · exact hle
          · exact False.elim (hfirst t (by omega) hv)
        · intro hh
          exact hc.2.2.1 i t hh ht v hiv
      · constructor
        · intro hn
          exact False.elim (chain_low_high_disjoint E k h I hc i t hi ht v hiv hn)
        · intro hh
          rcases hc.1 with h|h <;> omega
    · by_cases hhi : ∃ t, t ≤ h ∧ Neigh E (I t) v
      · obtain ⟨i,hi,hiv,hfirst⟩ := first_true (fun t => Neigh E (I t) v) h hhi
        refine ⟨k-i,by omega,fun t ht => ⟨?_,?_⟩⟩
        · constructor
          · intro hv
            exact False.elim (hlo ⟨t,ht,hv⟩)
          · intro hh
            rcases hc.1 with h|h <;> omega
        · constructor
          · intro hv
            by_cases hle : i ≤ t
            · omega
            · exact False.elim (hfirst t (by omega) hv)
          · intro hh
            have hit : i ≤ t := by rcases hc.1 with h|h <;> omega
            exact neigh_mono E (I i) (I t) (fun u hu => hc.2.2.1 i t hit ht u hu) v hiv
      · have heven : k = 2*h+2 := by
          rcases hc.1 with ho|he
          · have hn := (hc.2.2.2 ho).2 v (fun hv => hlo ⟨h,by omega,hv⟩)
            exact False.elim (hhi ⟨h,by omega,hn⟩)
          · exact he
        refine ⟨h+1,by omega,fun t ht => ⟨?_,?_⟩⟩
        · exact ⟨fun hv => False.elim (hlo ⟨t,ht,hv⟩),fun hh => False.elim (by omega)⟩
        · exact ⟨fun hv => False.elim (hhi ⟨t,ht,hv⟩),fun hh => False.elim (by omega)⟩
  exact ⟨fun v => Classical.choose (hw v),fun v => Classical.choose_spec (hw v)⟩

include sym in
/-- The inverse satisfies every edge inequality and all positive weights have tight edges. -/
theorem spec_basic (k h : Nat) (I : Nat → V → Prop) (x : V → Nat)
    (hc : Chain E k h I) (hs : Spec E k h I x) : Basic E k x := by
  have hcov : ∀ u v, E u v → k ≤ x u + x v := by
    intro u v he
    by_cases hu : x u ≤ h
    · have hI := ((hs u).2 (x u) hu).1.mpr (by omega)
      have hn : Neigh E (I (x u)) v := ⟨u,hI,he⟩
      have hh := ((hs v).2 (x u) hu).2.mp hn
      omega
    · by_cases hv : x v ≤ h
      · have hI := ((hs v).2 (x v) hv).1.mpr (by omega)
        have hn : Neigh E (I (x v)) u := ⟨v,hI,sym u v he⟩
        have hh := ((hs u).2 (x v) hv).2.mp hn
        omega
      · rcases hc.1 with ho|he <;> omega
  refine ⟨fun v => (hs v).1,hcov,?_⟩
  intro v hvpos
  by_cases hvlo : x v ≤ h
  · let t := x v - 1
    have ht : t ≤ h := by dsimp [t]; omega
    have hres : Resid E (I t) v := by
      refine ⟨fun hh => ?_,fun hh => ?_⟩
      · have h := ((hs v).2 t ht).1.mp hh
        dsimp [t] at h
        omega
      · have h := ((hs v).2 t ht).2.mp hh
        dsimp [t] at h
        rcases hc.1 with ho|he <;> omega
    obtain ⟨u,hu,he⟩ := (hc.2.1 t ht).2 v hres
    have hhi : ¬ k-t ≤ x u := fun h => hu.2 (((hs u).2 t ht).2.mpr h)
    have h := hcov v u he
    refine ⟨u,he,?_⟩
    dsimp [t] at hhi
    omega
  · by_cases hvhi : k-h ≤ x v
    · let t := k-x v
      have ht : t ≤ h := by dsimp [t]; omega
      have hn : Neigh E (I t) v := ((hs v).2 t ht).2.mpr (by dsimp [t]; omega)
      obtain ⟨u,hu,he⟩ := hn
      have h := ((hs u).2 t ht).1.mp hu
      have h' := hcov u v he
      have hb := (hs v).1
      exact ⟨u,sym u v he,by dsimp [t] at h; omega⟩
    · have hx : k = 2*h+2 ∧ x v = h+1 := by rcases hc.1 with ho|he <;> omega
      have hres : Resid E (I h) v := ⟨fun hh => hvlo (((hs v).2 h (by omega)).1.mp hh),fun hh => hvhi (((hs v).2 h (by omega)).2.mp hh)⟩
      obtain ⟨u,hu,he⟩ := (hc.2.1 h (by omega)).2 v hres
      have hlu : ¬ x u ≤ h := fun hh => hu.1 (((hs u).2 h (by omega)).1.mpr hh)
      have hhu : ¬ k-h ≤ x u := fun hh => hu.2 (((hs u).2 h (by omega)).2.mpr hh)
      exact ⟨u,he,by omega⟩

/-- The threshold and neighborhood data determine a unique bounded weight. -/
theorem spec_unique (k h : Nat) (I : Nat → V → Prop) (x y : V → Nat)
    (hk : k = 2*h+1 ∨ k = 2*h+2) (hx : Spec E k h I x) (hy : Spec E k h I y) : x = y := by
  funext v
  have hxb := (hx v).1
  have hyb := (hy v).1
  by_cases hlo : x v ≤ h
  · have hylo := ((hy v).2 (x v) hlo).1.mp (((hx v).2 (x v) hlo).1.mpr (by omega))
    have hyh : y v ≤ h := by omega
    have hxlo := ((hx v).2 (y v) hyh).1.mp (((hy v).2 (y v) hyh).1.mpr (by omega))
    omega
  · by_cases hhi : k-h ≤ x v
    · let t := k-x v
      have ht : t ≤ h := by dsimp [t]; omega
      have hyhi := ((hy v).2 t ht).2.mp (((hx v).2 t ht).2.mpr (by dsimp [t]; omega))
      have ht' : k-y v ≤ h := by dsimp [t] at hyhi; omega
      have hxhi := ((hx v).2 (k-y v) ht').2.mp (((hy v).2 (k-y v) ht').2.mpr (by omega))
      dsimp [t] at hyhi
      omega
    · have hylo : ¬ y v ≤ h := fun hh => hlo (((hx v).2 h (by omega)).1.mp (((hy v).2 h (by omega)).1.mpr hh))
      have hyhi : ¬ k-h ≤ y v := fun hh => hhi (((hx v).2 h (by omega)).2.mp (((hy v).2 h (by omega)).2.mpr hh))
      rcases hk with ho|he <;> omega

include sym in
theorem chain_unique_basic (k h : Nat) (I : Nat → V → Prop) (hc : Chain E k h I) :
    ∃ x : V → Nat, Basic E k x ∧ Spec E k h I x ∧ ∀ y, Spec E k h I y → y = x := by
  obtain ⟨x,hx⟩ := chain_has_spec E k h I hc
  exact ⟨x,spec_basic E sym k h I x hc hx,hx,fun y hy => spec_unique E k h I y x hc.1 hy hx⟩


/-- Intersection-poset membership, expressed solely in terms of maximal independent sets.
The family of maximal independent sets used in the intersection is required nonempty. -/
def IntersectionOfMax (I : V → Prop) : Prop :=
  ∃ F : (V → Prop) → Prop, (∃ J, F J) ∧
    (∀ J, F J → MaxIndependent E J) ∧ ∀ v, I v ↔ ∀ J, F J → J v

/-- Every independent set extends to a maximal one in a finite graph.
We expose the extension property explicitly, allowing the result for infinite graphs too. -/
def MaxExtension : Prop := ∀ I : V → Prop, Independent E I →
  ∃ J : V → Prop, MaxIndependent E J ∧ ∀ v, I v → J v

include sym in
theorem intersection_iff_residual (I : V → Prop) (ext : MaxExtension E)
    (irr : ∀ v, ¬ E v v) :
    IntersectionOfMax E I ↔ Independent E I ∧ NoIsolated E I := by
  classical
  constructor
  · rintro ⟨F,⟨J0,hJ0⟩,hmax,hI⟩
    refine ⟨?_,?_⟩
    · intro u v hu hv he
      exact (hmax J0 hJ0).1 u v ((hI u).mp hu J0 hJ0) ((hI v).mp hv J0 hJ0) he
    · intro v hv
      by_cases hn : ∃ u, Resid E I u ∧ E v u
      · exact hn
      · exfalso
        apply hv.1
        apply (hI v).mpr
        intro J hJ
        by_cases hj : J v
        · exact hj
        · obtain ⟨u,hu,he⟩ := (hmax J hJ).2 v hj
          have hui : ¬ I u := fun h => hv.2 ⟨u,h,he⟩
          have hun : ¬ Neigh E I u := by
            rintro ⟨w,hw,hwu⟩
            exact (hmax J hJ).1 w u ((hI w).mp hw J hJ) hu hwu
          exact False.elim (hn ⟨u,⟨hui,hun⟩,sym u v he⟩)
  · rintro ⟨hi,hr⟩
    let F : (V → Prop) → Prop := fun J => MaxIndependent E J ∧ ∀ v, I v → J v
    obtain ⟨J0,hJ0,hinc⟩ := ext I hi
    refine ⟨F,⟨J0,hJ0,hinc⟩,fun J hJ => hJ.1,fun v => ⟨?_,?_⟩⟩
    · intro hv J hJ
      exact hJ.2 v hv
    · intro hall
      by_cases hv : I v
      · exact hv
      · exfalso
        by_cases hn : Neigh E I v
        · obtain ⟨u,hu,he⟩ := hn
          exact hJ0.1 u v (hinc u hu) (hall J0 ⟨hJ0,hinc⟩) he
        · obtain ⟨w,hw,he⟩ := hr v ⟨hv,hn⟩
          let K : V → Prop := fun u => I u ∨ u = w
          have hk : Independent E K := by
            intro a b ha hb hab
            rcases ha with ha|ha <;> rcases hb with hb|hb
            · exact hi a b ha hb hab
            · subst b; exact hw.2 ⟨a,ha,hab⟩
            · subst a; exact hw.2 ⟨b,hb,sym w b hab⟩
            · subst a; subst b; exact irr w hab
          obtain ⟨J,hJ,hKJ⟩ := ext K hk
          have hF : F J := ⟨hJ,fun a ha => hKJ a (Or.inl ha)⟩
          exact hJ.1 v w (hall J hF) (hKJ w (Or.inr rfl)) he

include sym in
/-- Finite graph extension lemma with an explicit vertex enumeration, not a graph oracle. -/
theorem extend_finite_list (irr : ∀ v, ¬ E v v) (L : List V) (I : V → Prop)
    (hi : Independent E I) : ∃ J : V → Prop, Independent E J ∧
    (∀ v, I v → J v) ∧ (∀ v, v ∈ L → ¬ J v → Neigh E J v) := by
  classical
  induction L generalizing I with
  | nil => exact ⟨I,hi,fun _ h => h,by simp⟩
  | cons a L ih =>
    by_cases ha : I a ∨ Neigh E I a
    · obtain ⟨J,hJ,hinc,hdom⟩ := ih I hi
      refine ⟨J,hJ,hinc,?_⟩
      intro v hv hjv
      rcases List.mem_cons.mp hv with h|h
      · subst v
        exact ha.elim (fun h => False.elim (hjv (hinc a h))) (neigh_mono E I J hinc a)
      · exact hdom v h hjv
    · let K : V → Prop := fun v => I v ∨ v = a
      have hk : Independent E K := by
        intro u v hu hv he
        rcases hu with hu|hu <;> rcases hv with hv|hv
        · exact hi u v hu hv he
        · subst v; exact ha (Or.inr ⟨u,hu,he⟩)
        · subst u; exact ha (Or.inr ⟨v,hv,sym a v he⟩)
        · subst u; subst v; exact irr a he
      obtain ⟨J,hJ,hinc,hdom⟩ := ih K hk
      refine ⟨J,hJ,fun v hv => hinc v (Or.inl hv),?_⟩
      intro v hv hjv
      rcases List.mem_cons.mp hv with h|h
      · subst v; exact False.elim (hjv (hinc a (Or.inr rfl)))
      · exact hdom v h hjv

include sym in
theorem finite_max_extension (irr : ∀ v, ¬ E v v) (L : List V) (hL : ∀ v : V, v ∈ L) :
    MaxExtension E := by
  intro I hi
  obtain ⟨J,hJ,hinc,hdom⟩ := extend_finite_list E sym irr L I hi
  exact ⟨J,⟨hJ,fun v hv => hdom v (hL v) hv⟩,hinc⟩

/-- A chain written exclusively in the original graph's maximal-independent-set intersection poset. -/
def OriginalChain (k h : Nat) (I : Nat → V → Prop) : Prop :=
  (k = 2*h+1 ∨ k = 2*h+2) ∧
  (∀ t, t ≤ h → IntersectionOfMax E (I t)) ∧
  (∀ s t, s ≤ t → t ≤ h → ∀ v, I s v → I t v) ∧
  (k = 2*h+1 → MaxIndependent E (I h))

include sym in
theorem original_chain_iff (k h : Nat) (I : Nat → V → Prop) (ext : MaxExtension E)
    (irr : ∀ v, ¬ E v v) : OriginalChain E k h I ↔ Chain E k h I := by
  constructor
  · rintro ⟨hk,hi,hm,ho⟩
    exact ⟨hk,fun t ht => (intersection_iff_residual E sym (I t) ext irr).mp (hi t ht),hm,ho⟩
  · rintro ⟨hk,hi,hm,ho⟩
    exact ⟨hk,fun t ht => (intersection_iff_residual E sym (I t) ext irr).mpr (hi t ht),hm,ho⟩

/-- Injectivity of bounded prefix weights. -/
theorem prefix_unique (k : Nat) (x y : V → Nat) (hx : ∀ v, x v ≤ k) (hy : ∀ v, y v ≤ k)
    (he : Prefix k x = Prefix k y) : x = y := by
  funext v
  by_cases h : x v < y v
  · have hlt : x v < k := by have := hy v; omega
    have hb : Prefix k y (v,⟨x v,hlt⟩) := h
    rw [← he] at hb
    exact False.elim (Nat.lt_irrefl _ hb)
  · by_cases h' : y v < x v
    · have hlt : y v < k := by have := hx v; omega
      have hb : Prefix k x (v,⟨y v,hlt⟩) := h'
      rw [he] at hb
      exact False.elim (Nat.lt_irrefl _ hb)
    · omega

include sym in
/-- The actual minimal jet covers and the original intersection chains correspond in both directions.
The proof requires an enumeration covering the vertex type, not a particular finite graph. -/
theorem original_chain_to_unique_cover (k h : Nat) (I : Nat → V → Prop)
    (irr : ∀ v, ¬ E v v) (L : List V) (hL : ∀ v : V, v ∈ L)
    (hc : OriginalChain E k h I) : ∃ x : V → Nat,
    JetMinimal E k (Prefix k x) ∧ Spec E k h I x ∧ ∀ y, Spec E k h I y → y = x := by
  have hch := (original_chain_iff E sym k h I (finite_max_extension E sym irr L hL) irr).mp hc
  obtain ⟨x,hx,hsp,hu⟩ := chain_unique_basic E sym k h I hch
  exact ⟨x,basic_prefix_minimal E k x hx,hsp,hu⟩

include sym in
theorem cover_to_original_chain (k h : Nat) (C : Layer V k → Prop)
    (irr : ∀ v, ¬ E v v) (L : List V) (hL : ∀ v : V, v ∈ L)
    (hk : k = 2*h+1 ∨ k = 2*h+2) (hm : JetMinimal E k C) : ∃ x : V → Nat,
    C = Prefix k x ∧ OriginalChain E k h (Low x) ∧ Spec E k h (Low x) x ∧
    ∀ y : V → Nat, (∀ v, y v ≤ k) → C = Prefix k y → y = x := by
  obtain ⟨x,hx,he⟩ := (jet_minimal_iff_basic E sym k C irr).mp hm
  obtain ⟨hc,hs⟩ := basic_to_chain E sym k h x hx hk
  refine ⟨x,he,(original_chain_iff E sym k h (Low x) (finite_max_extension E sym irr L hL) irr).mpr hc,hs,?_⟩
  intro y hy he'
  exact prefix_unique k y x hy hx.1 (he'.symm.trans he)

end JetChains45

#print axioms JetChains45.jet_minimal_iff_basic
#print axioms JetChains45.basic_to_chain
#print axioms JetChains45.chain_unique_basic
#print axioms JetChains45.intersection_iff_residual
#print axioms JetChains45.finite_max_extension
#print axioms JetChains45.original_chain_to_unique_cover
#print axioms JetChains45.cover_to_original_chain
