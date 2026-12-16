import Std

namespace JetCoverAgent55

abbrev Vec (n : Nat) := Fin n → Nat
abbrev Edge (n : Nat) := List (Fin n)
abbrev Demands (n : Nat) := List (Edge n × Nat)

def leV {n : Nat} (a b : Vec n) : Prop := ∀ v, a v ≤ b v
def addV {n : Nat} (a b : Vec n) : Vec n := fun v => a v + b v
def subV {n : Nat} (a b : Vec n) : Vec n := fun v => a v - b v

def mass {n : Nat} (a : Vec n) (e : Edge n) : Nat := (e.map a).sum

def feasible {n : Nat} (D : Demands n) (a : Vec n) : Prop :=
  ∀ p ∈ D, p.2 ≤ mass a p.1

def minimal {n : Nat} (P : Vec n → Prop) (a : Vec n) : Prop :=
  P a ∧ ∀ b, P b → leV b a → leV a b

def score {n : Nat} (a : Vec n) : Nat := (List.ofFn a).sum

theorem mass_add {n} (a b : Vec n) (e : Edge n) :
    mass (addV a b) e = mass a e + mass b e := by
  induction e with
  | nil => simp [mass]
  | cons v e ih =>
    simp [mass, addV] at ih ⊢
    omega

theorem mass_mono {n} {a b : Vec n} (e : Edge n) (h : leV a b) :
    mass a e ≤ mass b e := by
  induction e with
  | nil => simp [mass]
  | cons v e ih =>
    have hv := h v
    simp [mass] at ih ⊢
    omega

theorem mass_pos {n} (a : Vec n) (e : Edge n) :
    0 < mass a e ↔ ∃ v ∈ e, 0 < a v := by
  induction e with
  | nil => simp [mass]
  | cons v e ih =>
    simp only [mass, List.map_cons, List.sum_cons] at ⊢
    change (0 < a v + mass a e) ↔ _
    simp only [List.mem_cons]
    constructor
    · intro h
      by_cases hv : 0 < a v
      · exact ⟨v, Or.inl rfl, hv⟩
      · have ht : 0 < mass a e := by omega
        obtain ⟨w, hw, hp⟩ := ih.mp ht
        exact ⟨w, Or.inr hw, hp⟩
    · rintro ⟨w, hw, hp⟩
      rcases hw with rfl | hw
      · omega
      · have ht := ih.mpr ⟨w, hw, hp⟩
        omega

theorem score_mono {n} {a b : Vec n} (h : leV a b) : score a ≤ score b := by
  induction n with
  | zero => simp [score]
  | succ n ih =>
    have htail : leV (fun i : Fin n => a i.succ) (fun i => b i.succ) := fun i => h i.succ
    have ht := ih htail
    have h0 := h 0
    simp [score, List.ofFn_succ] at ht ⊢
    omega

theorem score_strict {n} {a b : Vec n} (h : leV a b) (v : Fin n)
    (hv : a v < b v) : score a < score b := by
  induction n with
  | zero => exact Fin.elim0 v
  | succ n ih =>
    have htail : leV (fun i : Fin n => a i.succ) (fun i => b i.succ) := fun i => h i.succ
    have h0 := h 0
    refine Fin.cases ?_ (fun i => ?_) v hv
    · intro h0s
      have ht := score_mono htail
      simp [score, List.ofFn_succ] at ht ⊢
      omega
    · intro his
      have ht := ih htail i his
      simp [score, List.ofFn_succ] at ht ⊢
      omega

theorem minimal_below {n} (P : Vec n → Prop) (a : Vec n) (ha : P a) :
    ∃ b, minimal P b ∧ leV b a := by
  classical
  suffices h : ∀ m (a : Vec n), score a = m → P a → ∃ b, minimal P b ∧ leV b a from
    h (score a) a rfl ha
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro a hm ha
    by_cases hmin : minimal P a
    · exact ⟨a, hmin, fun _ => Nat.le_refl _⟩
    · have hbad : ∃ b, P b ∧ leV b a ∧ ¬ leV a b := by
        apply Classical.byContradiction
        intro hn
        apply hmin
        refine ⟨ha, ?_⟩
        intro b hb hba
        apply Classical.byContradiction
        intro hab
        exact hn ⟨b, hb, hba, hab⟩
      obtain ⟨b, hb, hba, hab⟩ := hbad
      have hv : ∃ v, b v < a v := by
        apply Classical.byContradiction
        intro hn
        apply hab
        intro v
        apply Classical.byContradiction
        intro hc
        exact hn ⟨v, by omega⟩
      obtain ⟨v, hv⟩ := hv
      have hlt : score b < m := hm ▸ score_strict hba v hv
      obtain ⟨c, hc, hcb⟩ := ih (score b) hlt b rfl hb
      exact ⟨c, hc, fun v => Nat.le_trans (hcb v) (hba v)⟩

def unitDemands {n} (D : Demands n) : Demands n :=
  D.map (fun p => (p.1, if p.2 > 0 then 1 else 0))

def residual {n} (D : Demands n) (u : Vec n) : Demands n :=
  D.map (fun p => (p.1, p.2 - mass u p.1))

def ordinary {n} (D : Demands n) (u : Vec n) : Prop :=
  minimal (feasible (unitDemands D)) u ∧ ∀ v, u v ≤ 1

def candidate {n} (D : Demands n) (a : Vec n) : Prop :=
  ∃ u b, ordinary D u ∧ minimal (feasible (residual D u)) b ∧ a = addV u b

theorem unit_feasible_iff {n} (D : Demands n) (u : Vec n) :
    feasible (unitDemands D) u ↔ ∀ p ∈ D, 0 < p.2 → 0 < mass u p.1 := by
  simp only [feasible, unitDemands, List.mem_map]
  constructor
  · intro h p hp hpos
    have h' := h (p.1, if p.2 > 0 then 1 else 0) ⟨p, hp, rfl⟩
    simp [hpos] at h'
    omega
  · intro h p hp
    obtain ⟨q, hq, rfl⟩ := hp
    by_cases hpos : 0 < q.2
    · have h' := h q hq hpos
      simp [hpos]
      omega
    · simp [hpos]

theorem residual_feasible_iff {n} (D : Demands n) (u b : Vec n) :
    feasible (residual D u) b ↔ feasible D (addV u b) := by
  simp only [feasible, residual, List.mem_map]
  constructor
  · intro h p hp
    have h' := h (p.1, p.2 - mass u p.1) ⟨p, hp, rfl⟩
    rw [mass_add]
    simp at h'
    omega
  · intro h p hp
    obtain ⟨q, hq, rfl⟩ := hp
    have h' := h q hq
    rw [mass_add] at h'
    simp
    omega

def support {n} (a : Vec n) : Vec n := fun v => if 0 < a v then 1 else 0

theorem support_active {n} (D : Demands n) (a : Vec n) (ha : feasible D a) :
    feasible (unitDemands D) (support a) := by
  apply (unit_feasible_iff D (support a)).mpr
  intro p hp hpos
  have h := ha p hp
  have hmass : 0 < mass a p.1 := by omega
  obtain ⟨v, hv, hav⟩ := (mass_pos a p.1).mp hmass
  apply (mass_pos (support a) p.1).mpr
  exact ⟨v, hv, by simp [support, hav]⟩

theorem ordinary_below {n} (D : Demands n) (a : Vec n) (ha : feasible D a) :
    ∃ u, ordinary D u ∧ leV u a := by
  obtain ⟨u, hmin, hle⟩ := minimal_below (feasible (unitDemands D)) (support a) (support_active D a ha)
  have hs : ∀ v, support a v ≤ 1 ∧ support a v ≤ a v := by
    intro v
    unfold support
    split <;> omega
  exact ⟨u, ⟨hmin, fun v => Nat.le_trans (hle v) (hs v).1⟩,
    fun v => Nat.le_trans (hle v) (hs v).2⟩

theorem candidate_feasible {n} (D : Demands n) (a : Vec n) (h : candidate D a) :
    feasible D a := by
  obtain ⟨u, b, _, hb, rfl⟩ := h
  exact (residual_feasible_iff D u b).mp hb.1

theorem minimal_is_candidate {n} (D : Demands n) (a : Vec n)
    (ha : minimal (feasible D) a) : candidate D a := by
  obtain ⟨u, hu, hua⟩ := ordinary_below D a ha.1
  let b := subV a u
  have heq : a = addV u b := by
    funext v
    have h := hua v
    simp [addV, b, subV]
    omega
  have hb : feasible (residual D u) b := (residual_feasible_iff D u b).mpr (heq ▸ ha.1)
  have hbmin : minimal (feasible (residual D u)) b := by
    refine ⟨hb, ?_⟩
    intro c hc hcb v
    have huc : feasible D (addV u c) := (residual_feasible_iff D u c).mp hc
    have huca : leV (addV u c) a := by
      intro w
      have h := hcb w
      have he := congrFun heq w
      simp [addV] at he ⊢
      omega
    have h := ha.2 (addV u c) huc huca v
    have he := congrFun heq v
    simp [addV] at h he
    omega
  exact ⟨u, b, hu, hbmin, heq⟩

-- Exact antichain recurrence, including the zero-demand case.
theorem residual_recursion {n} (D : Demands n) (a : Vec n) :
    minimal (feasible D) a ↔ minimal (candidate D) a := by
  constructor
  · intro ha
    refine ⟨minimal_is_candidate D a ha, ?_⟩
    intro b hb hba
    exact ha.2 b (candidate_feasible D b hb) hba
  · intro ha
    refine ⟨candidate_feasible D a ha.1, ?_⟩
    intro b hb hba
    obtain ⟨c, hc, hcb⟩ := minimal_below (feasible D) b hb
    have hca : leV c a := fun v => Nat.le_trans (hcb v) (hba v)
    have hac := ha.2 c (minimal_is_candidate D c hc) hca
    exact fun v => Nat.le_trans (hac v) (hcb v)

-- Every positive-demand edge loses at least one unit, uniformly.
theorem residual_bound {n} (D : Demands n) (u : Vec n) (m : Nat)
    (hu : ordinary D u) (hD : ∀ p ∈ D, p.2 ≤ m + 1) :
    ∀ p ∈ residual D u, p.2 ≤ m := by
  intro p hp
  unfold residual at hp
  obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
  have h := hD q hq
  have hu' := (unit_feasible_iff D u).mp hu.1.1 q hq
  simp
  by_cases hpos : 0 < q.2
  · have hm := hu' hpos
    omega
  · omega

-- A fuel-bounded predicate represents the actual recursion, rather than a
-- circular appeal to minimal residual vectors. It pads zero-demand states
-- with zero choices, equivalent to stopping immediately at zero demand.
def zeroV {n : Nat} : Vec n := fun _ => 0

def zeroDemands {n : Nat} (D : Demands n) : Prop := ∀ p ∈ D, p.2 = 0

def enumerateMin {n : Nat} : Nat → Demands n → Vec n → Prop
  | 0, D, a => zeroDemands D ∧ a = zeroV
  | m+1, D, a => minimal (fun x => ∃ u b, ordinary D u ∧
      enumerateMin m (residual D u) b ∧ x = addV u b) a

theorem minimal_congr {n} (P Q : Vec n → Prop) (h : ∀ a, P a ↔ Q a) (a : Vec n) :
    minimal P a ↔ minimal Q a := by
  constructor
  · intro hm
    exact ⟨(h a).mp hm.1, fun b hb hba => hm.2 b ((h b).mpr hb) hba⟩
  · intro hm
    exact ⟨(h a).mpr hm.1, fun b hb hba => hm.2 b ((h b).mp hb) hba⟩

theorem minimal_zeroDemands {n} (D : Demands n) (a : Vec n) (hD : zeroDemands D) :
    minimal (feasible D) a ↔ a = zeroV := by
  have hz : feasible D zeroV := by
    intro p hp
    rw [hD p hp]
    exact Nat.zero_le _
  constructor
  · intro hm
    funext v
    have h := hm.2 zeroV hz (fun _ => Nat.zero_le _) v
    exact Nat.eq_zero_of_le_zero h
  · rintro rfl
    exact ⟨hz, fun _ _ _ _ => Nat.zero_le _⟩

-- For demand maximum <= m, m recursive levels suffice, no circular oracle.
theorem enumerateMin_correct {n} (m : Nat) (D : Demands n) (a : Vec n)
    (hD : ∀ p ∈ D, p.2 ≤ m) :
    enumerateMin m D a ↔ minimal (feasible D) a := by
  induction m generalizing D a with
  | zero =>
    have hz : zeroDemands D := fun p hp => Nat.eq_zero_of_le_zero (hD p hp)
    simp only [enumerateMin]
    rw [minimal_zeroDemands D a hz]
    exact ⟨fun h => h.2, fun h => ⟨hz, h⟩⟩
  | succ m ih =>
    rw [residual_recursion]
    unfold enumerateMin
    apply minimal_congr
    intro x
    constructor
    · rintro ⟨u,b,hu,hb,hx⟩
      exact ⟨u,b,hu,(ih (residual D u) b (residual_bound D u m hu hD)).mp hb,hx⟩
    · rintro ⟨u,b,hu,hb,hx⟩
      exact ⟨u,b,hu,(ih (residual D u) b (residual_bound D u m hu hD)).mpr hb,hx⟩

-- A jet edge has an index vector f with total degree <= s on the edge.
def jetCover {n} (E : List (Edge n)) (s : Nat) (W : Fin n → Nat → Prop) : Prop :=
  ∀ e ∈ E, ∀ f : Vec n, mass f e ≤ s → ∃ v ∈ e, W v (f v)

def minimalJet {n} (E : List (Edge n)) (s : Nat) (W : Fin n → Nat → Prop) : Prop :=
  jetCover E s W ∧ ∀ Z, jetCover E s Z → (∀ v i, Z v i → W v i) → ∀ v i, W v i → Z v i

def pref {n} (a : Vec n) : Fin n → Nat → Prop := fun v i => i < a v

def uniform {n} (E : List (Edge n)) (k : Nat) : Demands n := E.map (fun e => (e, k))

theorem mass_mono_on {n} {a b : Vec n} (e : Edge n) (h : ∀ v ∈ e, a v ≤ b v) :
    mass a e ≤ mass b e := by
  induction e with
  | nil => simp [mass]
  | cons v e ih =>
    have hv := h v (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    simp [mass] at ht ⊢
    omega

theorem mass_ge_coordinate {n} (a : Vec n) (e : Edge n) (v : Fin n) (h : v ∈ e) :
    a v ≤ mass a e := by
  induction e with
  | nil => simp at h
  | cons w e ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp [mass]
    · have ht := ih h
      simp [mass] at ht ⊢
      omega

theorem prefix_cover_iff {n} (E : List (Edge n)) (s : Nat) (a : Vec n) :
    jetCover E s (pref a) ↔ feasible (uniform E (s+1)) a := by
  classical
  constructor
  · intro h p hp
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp hp
    apply Classical.byContradiction
    intro hn
    have hmass : mass a e ≤ s := by simp at hn; omega
    obtain ⟨v, _, hv⟩ := h e he a hmass
    exact Nat.lt_irrefl _ hv
  · intro h e he f hf
    have hm := h (e,s+1) (List.mem_map.mpr ⟨e, he, rfl⟩)
    apply Classical.byContradiction
    intro hn
    have hmono : mass a e ≤ mass f e := by
      apply mass_mono_on
      intro v hv
      apply Classical.byContradiction
      intro hh
      exact hn ⟨v, hv, by unfold pref; omega⟩
    simp at hm
    omega

-- Removing a jet vertex above the jet order preserves the cover.
theorem minimalJet_bounded {n} (E : List (Edge n)) (s : Nat)
    (W : Fin n → Nat → Prop) (h : minimalJet E s W) :
    ∀ v i, W v i → i ≤ s := by
  intro v i hvi
  let Z : Fin n → Nat → Prop := fun v j => W v j ∧ j ≤ s
  have hZ : jetCover E s Z := by
    intro e he f hf
    obtain ⟨w, hw, hW⟩ := h.1 e he f hf
    exact ⟨w, hw, hW, Nat.le_trans (mass_ge_coordinate f e w hw) hf⟩
  exact (h.2 Z hZ (fun _ _ hz => hz.1) v i hvi).2

-- Exchange one index downward; minimality forces downward closure.
theorem minimalJet_downward {n} (E : List (Edge n)) (s : Nat)
    (W : Fin n → Nat → Prop) (h : minimalJet E s W) :
    ∀ v i j, j < i → W v i → W v j := by
  classical
  intro v i j hji hvi
  apply Classical.byContradiction
  intro hWj
  let Z : Fin n → Nat → Prop := fun w t => W w t ∧ ¬(w = v ∧ t = i)
  have hZ : jetCover E s Z := by
    intro e he f hf
    let g : Vec n := fun w => if w = v ∧ f w = i then j else f w
    have hgf : leV g f := by
      intro w
      unfold g
      split
      · rename_i hcond
        omega
      · omega
    obtain ⟨w, hw, hwg⟩ := h.1 e he g (Nat.le_trans (mass_mono e hgf) hf)
    by_cases hcond : w = v ∧ f w = i
    · have hg : g w = j := ite_eq_left hcond
      rw [hg, hcond.1] at hwg
      exact False.elim (hWj hwg)
    · have hg : g w = f w := ite_eq_right hcond
      exact ⟨w, hw, hg ▸ hwg, hcond⟩
  have hz := h.2 Z hZ (fun _ _ hz => hz.1) v i hvi
  exact hz.2 ⟨rfl,rfl⟩

-- Every bounded downset of Nat is a unique pref. This existence version
-- is sufficient for the source's minimal-cover correspondence.
theorem prefix_of_downset (P : Nat → Prop) (s : Nat)
    (hb : ∀ i, P i → i ≤ s) (hd : ∀ i j, j < i → P i → P j) :
    ∃ a ≤ s+1, ∀ i, P i ↔ i < a := by
  classical
  suffices h : ∀ m, ¬ P m → ∃ a ≤ m, ∀ i, P i ↔ i < a by
    apply h (s+1)
    intro hp
    have h' := hb (s+1) hp
    omega
  intro m
  induction m with
  | zero =>
    intro h0
    refine ⟨0, Nat.le_refl _, ?_⟩
    intro i
    constructor
    · intro hp
      by_cases hi : i = 0
      · exact False.elim (h0 (hi ▸ hp))
      · exact False.elim (h0 (hd i 0 (by omega) hp))
    · omega
  | succ m ih =>
    intro hm
    by_cases hpm : P m
    · refine ⟨m+1, Nat.le_refl _, ?_⟩
      intro i
      constructor
      · intro hp
        apply Classical.byContradiction
        intro hn
        by_cases hi : i = m+1
        · exact hm (hi ▸ hp)
        · exact hm (hd i (m+1) (by omega) hp)
      · intro hi
        by_cases hie : i = m
        · exact hie.symm ▸ hpm
        · exact hd m i (by omega) hpm
    · obtain ⟨a, ha, hp⟩ := ih hpm
      exact ⟨a, Nat.le_trans ha (Nat.le_succ _), hp⟩

theorem minimalJet_prefix {n} (E : List (Edge n)) (s : Nat)
    (W : Fin n → Nat → Prop) (h : minimalJet E s W) :
    ∃ a : Vec n, (∀ v, a v ≤ s+1) ∧ (∀ v i, W v i ↔ pref a v i) := by
  classical
  have hh : ∀ v : Fin n, ∃ a ≤ s+1, ∀ i, W v i ↔ i < a := fun v =>
    prefix_of_downset (W v) s (minimalJet_bounded E s W h v) (minimalJet_downward E s W h v)
  let a : Vec n := fun v => Classical.choose (hh v)
  exact ⟨a, fun v => (Classical.choose_spec (hh v)).1,
    fun v i => (Classical.choose_spec (hh v)).2 i⟩

-- Source Proposition 2.7 + Corollary 4.4, stated for literal indexed
-- hyperedge lists. A source clutter is a list of nonempty duplicate-free
-- edges with no proper containment, a subclass of this representation.
theorem prefix_minimal_iff {n} (E : List (Edge n)) (s : Nat) (a : Vec n) :
    minimalJet E s (pref a) ↔ minimal (feasible (uniform E (s+1))) a := by
  classical
  constructor
  · intro h
    refine ⟨(prefix_cover_iff E s a).mp h.1, ?_⟩
    intro b hb hba v
    apply Classical.byContradiction
    intro hn
    have hsub : ∀ v i, pref b v i → pref a v i := by
      intro w i hi
      have h := hba w
      unfold pref at hi ⊢
      omega
    have hmem : pref a v (b v) := by unfold pref; omega
    have hbad := h.2 (pref b) ((prefix_cover_iff E s b).mpr hb) hsub v (b v) hmem
    exact Nat.lt_irrefl _ hbad
  · intro h
    refine ⟨(prefix_cover_iff E s a).mpr h.1, ?_⟩
    intro Z hZ hZA
    -- Minimize the arbitrary subcover Z on the finite relevant jet vertices.
    -- Equivalently, if Z omits some pref member, a missing vertex in Z
    -- has a private jet edge witnessing minimality of the integer vector.
    intro v i hvi
    apply Classical.byContradiction
    intro hZi
    let b : Vec n := fun w => if w = v then a w - 1 else a w
    have hba : leV b a := by intro w; unfold b; split <;> omega
    have hnot : ¬ feasible (uniform E (s+1)) b := by
      intro hb
      have hh := h.2 b hb hba v
      simp [b] at hh
      unfold pref at hvi
      omega
    have hn : ∃ e ∈ E, mass b e ≤ s := by
      apply Classical.byContradiction
      intro hh
      apply hnot
      intro p hp
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hp
      simp
      apply Classical.byContradiction
      intro hbad
      exact hh ⟨e, he, by omega⟩
    obtain ⟨e, he, hbe⟩ := hn
    let f : Vec n := fun w => if w = v then i else a w
    have hfb : leV f b := by
      intro w
      by_cases hw : w = v
      · subst w
        simp [f,b]
        unfold pref at hvi
        omega
      · simp [f,b,hw]
    obtain ⟨w, hw, hzw⟩ := hZ e he f (Nat.le_trans (mass_mono e hfb) hbe)
    by_cases hwv : w = v
    · subst w
      have hf : f v = i := by simp [f]
      rw [hf] at hzw
      exact hZi hzw
    · have hpa := hZA w (f w) hzw
      have hf : f w = a w := by simp [f,hwv]
      rw [hf] at hpa
      exact Nat.lt_irrefl _ hpa

-- End-to-end exact formulation of the source's varying-subclutter answer.
theorem jet_cover_recursion {n} (E : List (Edge n)) (s : Nat)
    (W : Fin n → Nat → Prop) :
    minimalJet E s W ↔ ∃ a : Vec n,
      (∀ v i, W v i ↔ pref a v i) ∧ minimal (candidate (uniform E (s+1))) a := by
  constructor
  · intro h
    obtain ⟨a, _, hp⟩ := minimalJet_prefix E s W h
    have heq : W = pref a := by funext v i; exact propext (hp v i)
    exact ⟨a, hp, (residual_recursion _ _).mp ((prefix_minimal_iff E s a).mp (heq ▸ h))⟩
  · rintro ⟨a, hp, ha⟩
    have heq : W = pref a := by funext v i; exact propext (hp v i)
    exact heq.symm ▸ (prefix_minimal_iff E s a).mpr ((residual_recursion _ _).mpr ha)

-- Literal finite-depth source statement: the generated vectors depend
-- only on ordinary covers of residual active subclutters.
theorem jet_cover_finite_recursion {n} (E : List (Edge n)) (s : Nat)
    (W : Fin n → Nat → Prop) :
    minimalJet E s W ↔ ∃ a : Vec n,
      (∀ v i, W v i ↔ pref a v i) ∧ enumerateMin (s+1) (uniform E (s+1)) a := by
  have hb : ∀ p ∈ uniform E (s+1), p.2 ≤ s+1 := by
    intro p hp
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hp
    simp
  rw [jet_cover_recursion]
  constructor
  · rintro ⟨a,hp,ha⟩
    exact ⟨a,hp,(enumerateMin_correct (s+1) (uniform E (s+1)) a hb).mpr
      ((residual_recursion _ _).mpr ha)⟩
  · rintro ⟨a,hp,ha⟩
    exact ⟨a,hp,(residual_recursion _ _).mp
      ((enumerateMin_correct (s+1) (uniform E (s+1)) a hb).mp ha)⟩

#print axioms residual_recursion
#print axioms residual_bound
#print axioms jet_cover_recursion
#print axioms enumerateMin_correct
#print axioms jet_cover_finite_recursion

end JetCoverAgent55
