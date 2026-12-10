import FiniteRepair56

/-! Safe saturation of every finite edge list at the ORIGINAL residual suffices.
The graph-theoretic interface consists of cut parity of valid circuits and the
standard equivalence between no singleton positive cut and bridgeless support.
The finite planar covering theorem remains an explicit premise. -/
namespace FiniteRepair56
namespace SafeSaturation

abbrev Ends := Edge -> Nat × Nat
abbrev Cut := Nat -> Prop

def Cross (E : Ends) (X : Cut) (e : Edge) : Prop := ¬ (X (E e).1 ↔ X (E e).2)
def CircuitCuts (E : Ends) (V : Valid) : Prop :=
  ∀ C, V C -> ∀ X e, e ∈ C -> Cross E X e ->
    ∃ f, f ∈ C ∧ f ≠ e ∧ Cross E X f

def NoSingleton (E : Ends) (w : Weight) : Prop :=
  ∀ X e, 0 < w e -> Cross E X e -> ∃ f, 0 < w f ∧ f ≠ e ∧ Cross E X f

def CutToSupport (E : Ends) (V : Valid) : Prop := ∀ w, NoSingleton E w -> SupportOK V w

inductive Reach (E : Ends) (u : Weight) : Nat -> Nat -> Prop
  | refl (x : Nat) : Reach E u x x
  | edge {e : Edge} : 0 < u e -> Reach E u (E e).1 (E e).2
  | symm {x y : Nat} : Reach E u x y -> Reach E u y x
  | trans {x y z : Nat} : Reach E u x y -> Reach E u y z -> Reach E u x z

theorem reach_witness {E : Ends} {u : Weight} {x y : Nat} (h : Reach E u x y) :
    ∃ L : List Edge, (∀ f ∈ L, 0 < u f) ∧
      ∀ X : Cut, ¬ (X x ↔ X y) -> ∃ f ∈ L, Cross E X f := by
  induction h with
  | refl x =>
    refine ⟨[],by simp,?_⟩
    intro X hn; exact False.elim (hn Iff.rfl)
  | @edge e he =>
    refine ⟨[e],?_,?_⟩
    · intro f hf; have : f=e := List.mem_singleton.mp hf; simpa [this] using he
    · intro X hX; exact ⟨e,by simp,hX⟩
  | symm _ ih =>
    obtain ⟨L,hpos,hL⟩ := ih
    refine ⟨L,hpos,?_⟩
    intro X hX; exact hL X (fun h => hX h.symm)
  | @trans x y z _ _ ih1 ih2 =>
    obtain ⟨L,hpL,hL⟩ := ih1
    obtain ⟨M,hpM,hM⟩ := ih2
    refine ⟨L++M,?_,?_⟩
    · intro f hf; rcases List.mem_append.mp hf with h | h
      · exact hpL f h
      · exact hpM f h
    · intro X hX
      classical
      by_cases hxy : X x ↔ X y
      · obtain ⟨f,hf,hcross⟩ := hM X (fun hyz => hX (hxy.trans hyz))
        exact ⟨f,List.mem_append.mpr (Or.inr hf),hcross⟩
      · obtain ⟨f,hf,hcross⟩ := hL X hxy
        exact ⟨f,List.mem_append.mpr (Or.inl hf),hcross⟩

theorem row_connectors (E : Ends) (u : Weight) (x : Nat) (T : List Nat) :
    ∃ L : List Edge, (∀ f ∈ L, 0 < u f) ∧
      ∀ y ∈ T, Reach E u x y -> ∀ X : Cut, ¬ (X x ↔ X y) -> ∃ f ∈ L, Cross E X f := by
  classical
  induction T with
  | nil => exact ⟨[],by simp,by simp⟩
  | cons y T ih =>
    obtain ⟨L,hpL,hL⟩ := ih
    by_cases hr : Reach E u x y
    · obtain ⟨M,hpM,hM⟩ := reach_witness hr
      refine ⟨M++L,?_,?_⟩
      · intro f hf; rcases List.mem_append.mp hf with h | h
        · exact hpM f h
        · exact hpL f h
      · intro z hz hreach X hX
        rcases List.mem_cons.mp hz with rfl | hz
        · obtain ⟨f,hf,hcross⟩ := hM X hX
          exact ⟨f,List.mem_append.mpr (Or.inl hf),hcross⟩
        · obtain ⟨f,hf,hcross⟩ := hL z hz hreach X hX
          exact ⟨f,List.mem_append.mpr (Or.inr hf),hcross⟩
    · refine ⟨L,hpL,?_⟩
      intro z hz hreach X hX
      rcases List.mem_cons.mp hz with rfl | hz
      · exact False.elim (hr hreach)
      · exact hL z hz hreach X hX

theorem terminal_connectors (E : Ends) (u : Weight) (A B : List Nat) :
    ∃ L : List Edge, (∀ f ∈ L, 0 < u f) ∧
      ∀ x ∈ A, ∀ y ∈ B, Reach E u x y ->
        ∀ X : Cut, ¬ (X x ↔ X y) -> ∃ f ∈ L, Cross E X f := by
  induction A with
  | nil => exact ⟨[],by simp,by simp⟩
  | cons x A ih =>
    obtain ⟨L,hpL,hL⟩ := ih
    obtain ⟨M,hpM,hM⟩ := row_connectors E u x B
    refine ⟨M++L,?_,?_⟩
    · intro f hf; rcases List.mem_append.mp hf with h | h
      · exact hpM f h
      · exact hpL f h
    · intro z hz y hy hr X hX
      rcases List.mem_cons.mp hz with rfl | hz
      · obtain ⟨f,hf,hcross⟩ := hM y hy hr X hX
        exact ⟨f,List.mem_append.mpr (Or.inl hf),hcross⟩
      · obtain ⟨f,hf,hcross⟩ := hL z hz y hy hr X hX
        exact ⟨f,List.mem_append.mpr (Or.inr hf),hcross⟩

def terminals (E : Ends) (D : List Edge) : List Nat := D.flatMap (fun e => [(E e).1,(E e).2])

theorem terminal_left {E : Ends} {D : List Edge} {e : Edge} (he : e ∈ D) : (E e).1 ∈ terminals E D := by
  unfold terminals; apply List.mem_flatMap.mpr; exact ⟨e,he,by simp⟩

theorem terminal_right {E : Ends} {D : List Edge} {e : Edge} (he : e ∈ D) : (E e).2 ∈ terminals E D := by
  unfold terminals; apply List.mem_flatMap.mpr; exact ⟨e,he,by simp⟩

def Guarded (V : Valid) (u : Weight) (L : List Edge) (e : Edge) : Prop :=
  ∃ C, V C ∧ e ∈ C ∧ ∀ f ∈ C, f ∈ L ∧ 0 < u f

def Scaffold (E : Ends) (V : Valid) (u : Weight) (D L : List Edge) : Prop :=
  (∀ e ∈ D, 0 < u e -> Guarded V u L e) ∧
  (∀ x ∈ terminals E D, ∀ y ∈ terminals E D, Reach E u x y -> ∀ X : Cut,
    ¬ (X x ↔ X y) -> ∃ f, Cross E X f ∧ Guarded V u L f)

-- The scaffold is finite and chosen solely from u and D, before seeing a finite cover of w.
theorem scaffold_exists {E : Ends} {V : Valid} {u : Weight} (hu : SupportOK V u) (D : List Edge) :
    ∃ L, Scaffold E V u D L := by
  obtain ⟨K,hpK,hK⟩ := terminal_connectors E u (terminals E D) (terminals E D)
  obtain ⟨L,hL⟩ := finite_bypasses hu u (fun e => Nat.le_refl _) (D++K)
  refine ⟨L,?_,?_⟩
  · intro e he hp; exact hL e (List.mem_append.mpr (Or.inl he)) hp
  · intro x hx y hy hr X hX
    obtain ⟨f,hf,hcross⟩ := hK x hx y hy hr X hX
    exact ⟨f,hcross,hL f (List.mem_append.mpr (Or.inr hf)) (hpK f hf)⟩

def correct (a w u : Weight) : Weight := fun e => a e + u e - w e

theorem correction {a w u : Weight} {D L : List Edge}
    (hd : ∀ e, w e ≠ u e -> e ∈ D) (ha : ∀ e, a e ≤ w e)
    (hs : ∀ e ∈ D++L, a e = w e) :
    (∀ e, correct a w u e + w e = a e + u e) ∧
    (∀ e, correct a w u e ≤ u e) ∧
    (∀ e ∈ D++L, correct a w u e = u e) ∧
    (∀ e, e ∉ D -> correct a w u e = a e) := by
  have hsat : ∀ e ∈ D++L, correct a w u e = u e := by
    intro e he; unfold correct; rw [hs e he]; omega
  have hoff : ∀ e, e ∉ D -> correct a w u e = a e := by
    intro e he
    have hw : w e = u e := by
      by_cases h : w e = u e
      · exact h
      · exact False.elim (he (hd e h))
    unfold correct; rw [hw]; omega
  refine ⟨?_,?_,hsat,hoff⟩
  · intro e; by_cases he : e ∈ D
    · have he' : e ∈ D++L := List.mem_append.mpr (Or.inl he)
      rw [hsat e he',hs e he']; omega
    · have h := hoff e he
      have hw : w e = u e := by
        by_cases h : w e = u e
        · exact h
        · exact False.elim (he (hd e h))
      rw [h,hw]
  · intro e; by_cases he : e ∈ D
    · rw [hsat e (List.mem_append.mpr (Or.inl he))]; exact Nat.le_refl _
    · rw [hoff e he]
      have hw : w e = u e := by
        by_cases h : w e = u e
        · exact h
        · exact False.elim (he (hd e h))
      rw [← hw]; exact ha e

-- A finite terminal scaffold repairs ANY finite covered a saturating D and L.
theorem scaffold_repairs {E : Ends} {V : Valid} {a w u : Weight} {D L : List Edge}
    (hc : CircuitCuts E V) (hb : CutToSupport E V)
    (hd : ∀ e, w e ≠ u e -> e ∈ D) (ha : ∀ e, a e ≤ w e)
    (hs : ∀ e ∈ D++L, a e = w e) (hcov : SupportOK V a)
    (hguard : Scaffold E V u D L) : SupportOK V (correct a w u) := by
  classical
  obtain ⟨_,_,hon,hoff⟩ := correction hd ha hs
  apply hb
  intro X e he hcross
  apply Classical.byContradiction; intro hno
  have huniq : ∀ f, 0 < correct a w u f -> Cross E X f -> f=e := by
    intro f hf hx; by_cases h : f=e
    · exact h
    · exact False.elim (hno ⟨f,hf,h,hx⟩)
  have no_guard_cross : ∀ f, Guarded V u L f -> ¬ Cross E X f := by
    intro f hg hX
    obtain ⟨C,hC,hfC,hall⟩ := hg
    have hpos : ∀ g ∈ C, 0 < correct a w u g := by
      intro g hg; rw [hon g (List.mem_append.mpr (Or.inr (hall g hg).1))]
      exact (hall g hg).2
    obtain ⟨g,hgC,hne,hgX⟩ := hc C hC X f hfC hX
    exact hne ((huniq g (hpos g hgC) hgX).trans (huniq f (hpos f hfC) hX).symm)
  have heD : e ∉ D := by
    intro hD
    have heu : 0 < u e := by simpa [hon e (List.mem_append.mpr (Or.inl hD))] using he
    exact no_guard_cross e (hguard.1 e hD heu) hcross
  have hea : 0 < a e := by simpa [hoff e heD] using he
  have weu : w e = u e := by
    by_cases h : w e = u e
    · exact h
    · exact False.elim (heD (hd e h))
  have heu : 0 < u e := by have := ha e; omega
  let x := (E e).1
  have hsame : ∀ v ∈ terminals E D, ∀ q ∈ terminals E D,
      Reach E u x v -> Reach E u x q -> (X v ↔ X q) := by
    intro v hv q hq hrv hrq
    apply Classical.byContradiction; intro hn
    obtain ⟨f,hf,fg⟩ := hguard.2 v hv q hq (Reach.trans (Reach.symm hrv) hrq) X hn
    exact no_guard_cross f fg hf
  obtain ⟨side,hsides⟩ : ∃ side : Prop,
      ∀ v ∈ terminals E D, Reach E u x v -> (X v ↔ side) := by
    by_cases ht : ∃ v, v ∈ terminals E D ∧ Reach E u x v
    · obtain ⟨v,hv,hrv⟩ := ht
      exact ⟨X v,fun q hq hrq => hsame q hq v hv hrq hrv⟩
    · refine ⟨False,?_⟩
      intro v hv hr; exact False.elim (ht ⟨v,hv,hr⟩)
  let Y : Cut := fun v => Reach E u x v ∧ ¬ (X v ↔ side)
  have hYterm : ∀ v ∈ terminals E D, ¬ Y v := by
    intro v hv hy; exact hy.2 (hsides v hv hy.1)
  have hYe : Cross E Y e := by
    have hl : Reach E u x (E e).1 := Reach.refl _
    have hr : Reach E u x (E e).2 := Reach.edge heu
    unfold Cross at hcross |-; dsimp [Y]; simp only [hl,hr,true_and]
    by_cases hs : side <;> by_cases h1 : X (E e).1 <;> by_cases h2 : X (E e).2 <;> simp_all
  obtain ⟨C,hC,heC,hall⟩ := hcov e hea
  obtain ⟨g,hgC,hgne,hgY⟩ := hc C hC Y e heC hYe
  have hgD : g ∉ D := by
    intro hgD; apply hgY
    exact iff_of_false (hYterm _ (terminal_left hgD)) (hYterm _ (terminal_right hgD))
  have hga := hall g hgC
  have hgb : 0 < correct a w u g := by rw [hoff g hgD]; exact hga
  have hgu : 0 < u g := by
    have hw : w g = u g := by
      by_cases h : w g = u g
      · exact h
      · exact False.elim (hgD (hd g h))
    have := ha g; omega
  have hgX : Cross E X g := by
    intro hiff
    apply hgY
    have hreach : Reach E u x (E g).1 ↔ Reach E u x (E g).2 :=
      ⟨fun hl => Reach.trans hl (Reach.edge hgu),fun hr => Reach.trans hr (Reach.symm (Reach.edge hgu))⟩
    exact and_congr hreach (not_congr (iff_congr hiff Iff.rfl))
  exact hgne (huniq g hgb hgX)


def residual (P : Family) (w : Weight) (N : Nat) : Weight := fun e => w e - tally P N e

def SafeSaturable (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  ∀ F : List Edge, ∃ P : Family, ∃ N : Nat,
    FamilyOK V P ∧ (∀ e, tally P N e ≤ w e) ∧ (∀ e ∈ F, tally P N e = w e) ∧
      Admissible V I (residual P w N)

theorem finite_prefix_support {V : Valid} {P : Family} (hp : FamilyOK V P) (N : Nat) :
    SupportOK V (tally P N) := by
  intro e he
  obtain ⟨i,hi,hei⟩ := prefix_witness P N e he
  have hv : V (P i) := by
    rcases hp i with h | h
    · rw [h] at hei; simp at hei
    · exact h
  refine ⟨P i,hv,hei,?_⟩
  intro f hf
  have hm := tally_mono P f (n:=i+1) (m:=N) (by omega)
  change tally P i f + hit (P i) f ≤ tally P N f at hm
  have hh := (hit_pos _ _).mpr hf
  omega

theorem residual_balance {P : Family} {w : Weight} {N : Nat}
    (ha : ∀ e, tally P N e ≤ w e) (e : Edge) : residual P w N e + tally P N e = w e := by
  unfold residual; have := ha e; omega

theorem covered_tail {V : Valid} {P : Family} {w : Weight}
    (hp : FamilyOK V P) (hs : Stable P w) (N : Nat) : Covered V (residual P w N) := by
  refine ⟨replace P P N 0,?_,?_⟩
  · intro i; unfold replace; split <;> exact hp _
  · intro e
    obtain ⟨K,hK⟩ := hs e
    refine ⟨K,?_⟩
    intro m hm
    have hb := replace_balance P P N 0 m e
    simp only [Nat.zero_add,tally] at hb
    have hstable := hK (N+m) (by omega)
    rw [hstable] at hb
    unfold residual; omega

theorem covered_safe {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hw : Admissible V I w) (hc : Covered V w) : SafeSaturable V I w := by
  obtain ⟨P,hP,hs⟩ := hc
  intro F
  obtain ⟨N,hN⟩ := stable_on_list hs F
  have hle := tally_le_weight hs N
  refine ⟨P,N,hP,hle,(fun e he => hN e he N (Nat.le_refl _)),?_⟩
  refine ⟨?_,?_,covered_support (covered_tail hP hs N)⟩
  · intro e; have := hw.1 e; unfold residual; omega
  · exact even_balance I _ (tally P N) w (fun _ => 0)
      (by intro e; rw [residual_balance hle,Nat.add_zero])
      (tally_even hp hP N) hw.2.1 (zero_even I)

-- Transfer the whole finite-safe-saturation property without presupposing a global cover.
theorem safe_transfer {E : Ends} {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I)
    (hc : CircuitCuts E V) (hb : CutToSupport E V)
    (hw : Admissible V I w) (hu : Admissible V I u)
    (hd : FiniteDiff w u) (hs : SafeSaturable V I w) : SafeSaturable V I u := by
  obtain ⟨D,hD⟩ := hd
  obtain ⟨L,hguard⟩ := scaffold_exists (E:=E) hu.2.2 D
  intro F
  obtain ⟨P,N,hP,ha,hsat,hres⟩ := hs ((D++L)++F)
  have hsDL : ∀ e ∈ D++L, tally P N e = w e := by
    intro e he; exact hsat e (List.mem_append.mpr (Or.inl he))
  obtain ⟨hbal,hble,hon,hoff⟩ := correction hD ha hsDL
  let b := correct (tally P N) w u
  have hsafe : SupportOK V b := scaffold_repairs hc hb hD ha hsDL (finite_prefix_support hP N) hguard
  have hfinite : FiniteSupp b := by
    refine ⟨D++prefixEdges P N,?_⟩
    intro e he
    by_cases h : e ∈ D
    · exact List.mem_append.mpr (Or.inl h)
    · have he' : 0 < tally P N e := by simpa [b,hoff e h] using he
      exact List.mem_append.mpr (Or.inr ((prefix_pos P N e).mp he'))
  have heven : EvenWeight I b := even_balance I _ w (tally P N) u hbal hw.2.1 (tally_even hp hP N) hu.2.1
  have hadm : Admissible V I b := ⟨fun e => Nat.le_trans (hble e) (hu.1 e),heven,hsafe⟩
  obtain ⟨Q,K,hQ,hQb⟩ := hf b hfinite hadm
  refine ⟨Q,K,hQ,?_,?_,?_⟩
  · intro e; rw [hQb]; exact hble e
  · intro e he
    rw [hQb]; have h := hbal e
    have hh := hsat e (List.mem_append.mpr (Or.inr he))
    change b e + w e = tally P N e + u e at h
    omega
  · have hEq : residual Q u K = residual P w N := by
      funext e
      unfold residual; rw [hQb]
      have h := hbal e
      change b e + w e = tally P N e + u e at h
      omega
    rw [hEq]; exact hres

theorem safe_invariant {E : Ends} {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I)
    (hc : CircuitCuts E V) (hb : CutToSupport E V)
    (hw : Admissible V I w) (hu : Admissible V I u) (hd : FiniteDiff w u) :
    SafeSaturable V I w ↔ SafeSaturable V I u := by
  constructor
  · exact safe_transfer hp hf hc hb hw hu hd
  · apply safe_transfer hp hf hc hb hu hw
    obtain ⟨D,hD⟩ := hd
    exact ⟨D,fun e he => hD e (Ne.symm he)⟩

-- A finite safe saturation through e supplies a removable circuit through e.
theorem safe_local {V : Valid} {I : Incidence} {u : Weight} (hs : SafeSaturable V I u) : LocalRemovable V u := by
  intro e he
  obtain ⟨P,N,hP,ha,hsat,hres⟩ := hs [e]
  have he' : 0 < tally P N e := by rw [hsat e (by simp)]; exact he
  obtain ⟨i,hi,hei⟩ := prefix_witness P N e he'
  have hv : V (P i) := by
    rcases hP i with hn | hv
    · rw [hn] at hei; simp at hei
    · exact hv
  have hp0 : ∀ f ∈ P i, 0 < u f := by
    intro f hf
    have hh := (hit_pos _ _).mpr hf
    have hm := tally_mono P f (n:=i+1) (m:=N) (by omega)
    change tally P i f + hit (P i) f ≤ tally P N f at hm
    have := ha f; omega
  refine ⟨P i,⟨hv,hp0,?_⟩,hei⟩
  -- Removing one occurrence from the finite safe cover leaves its other occurrences
  -- and the safe residual; either supplies a witness circuit through every positive edge.
  let Q := replace P P (i+1) i
  let K := N-1
  have hQ : FamilyOK V Q := by intro j; dsimp [Q,replace]; split <;> exact hP _
  have hrel : ∀ f, tally Q K f + hit (P i) f = tally P N f := by
    intro f
    let k := N-(i+1)
    have hN : i+1+k=N := by dsimp [k]; omega
    have hK : i+k=K := by dsimp [K,k]; omega
    have h := replace_balance P P (i+1) i k f
    change tally Q (i+k) f + (tally P i f + hit (P i) f) = tally P i f + tally P (i+1+k) f at h
    rw [hN,hK] at h; omega
  intro f hfp
  by_cases hz : 0 < residual P u N f
  · obtain ⟨C,hC,hfC,hall⟩ := hres.2.2 f hz
    refine ⟨C,hC,hfC,?_⟩
    intro g hg
    have h := hall g hg
    have hh := hrel g
    have hb := residual_balance ha g
    unfold subtract; omega
  · have hq : 0 < tally Q K f := by
      have hh := hrel f
      have hb := residual_balance ha f
      unfold subtract at hfp; omega
    obtain ⟨C,hC,hfC,hall⟩ := finite_prefix_support hQ K f hq
    refine ⟨C,hC,hfC,?_⟩
    intro g hg
    have h := hall g hg
    have hh := hrel g
    have hle := ha g
    unfold subtract; omega

-- The promised criterion at just the original weight, without universal perturbations.
theorem safe_saturation_iff {E : Ends} {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I)
    (hc : CircuitCuts E V) (hb : CutToSupport E V)
    (hw : Admissible V I w) : Covered V w ↔ SafeSaturable V I w := by
  constructor
  · exact covered_safe hp hw
  · intro hs
    have hall : AllReachable V w := by
      intro u hr
      obtain ⟨hu,hd⟩ := reachable_adm_diff hp hw hr
      exact safe_local (safe_transfer hp hf hc hb hw hu hd hs)
    exact greedy_implies_covered hw.1 (greedy_exists hall)

#print axioms reach_witness
#print axioms terminal_connectors
#print axioms scaffold_exists
#print axioms scaffold_repairs
#print axioms covered_safe
#print axioms safe_transfer
#print axioms safe_invariant
#print axioms safe_local
#print axioms safe_saturation_iff

end SafeSaturation
end FiniteRepair56
