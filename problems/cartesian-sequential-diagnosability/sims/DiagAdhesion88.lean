import Std

/-! Model-faithful, unbounded combinatorial core of precise sequential PMC
    diagnosis, and the many-cell separator witness. No graph finiteness is
    needed for the consistency statements. In the finite cardinal bound
    `universe` is a duplicate-free list of all vertices. -/
namespace Diag88

noncomputable section
open Classical

variable {V C I : Type}

-- A true syndrome bit means the tester declares the tested vertex faulty.
def Consistent (E : V → V → Prop) (σ : V → V → Bool)
    (F : V → Prop) : Prop :=
  ∀ u v, E u v → ¬ F u → (σ u v = true ↔ F v)

def CoversHealthy (H : I → V → Prop) : Prop := ∀ v, ∃ i, H i v

def FamilyCompatible (E : V → V → Prop) (H : I → V → Prop) : Prop :=
  ∃ σ : V → V → Bool, ∀ i, Consistent E σ (fun v => ¬ H i v)

def EqualOrDisjoint (H : I → V → Prop) (u v : V) : Prop :=
  (∀ i, H i u ↔ H i v) ∨ (∀ i, ¬ (H i u ∧ H i v))

-- The exact family condition: adjacent healthy-incidence labels either
-- coincide or are disjoint. Both directions use the actual directed tests.
theorem compatible_iff_labels (E : V → V → Prop) (hSym : ∀ u v, E u v → E v u)
    (H : I → V → Prop) :
    FamilyCompatible E H ↔ ∀ u v, E u v → EqualOrDisjoint H u v := by
  classical
  constructor
  · rintro ⟨σ, hc⟩ u v huv
    by_cases h : ∃ i, H i u ∧ H i v
    · obtain ⟨j, hju, hjv⟩ := h
      have h0uv : σ u v ≠ true := by
        intro h1
        exact ((hc j u v huv (by simpa using hju)).mp h1) hjv
      have h0vu : σ v u ≠ true := by
        intro h1
        exact ((hc j v u (hSym u v huv) (by simpa using hjv)).mp h1) hju
      left
      intro i
      constructor
      · intro hi
        apply Classical.byContradiction
        intro hn
        exact h0uv ((hc i u v huv (by simpa using hi)).mpr hn)
      · intro hi
        apply Classical.byContradiction
        intro hn
        exact h0vu ((hc i v u (hSym u v huv) (by simpa using hi)).mpr hn)
    · right
      intro i hi
      exact h ⟨i, hi⟩
  · intro h
    let σ : V → V → Bool := fun u v => if ∃ i, H i u ∧ H i v then false else true
    refine ⟨σ, ?_⟩
    intro i u v huv hfu
    have hiu : H i u := by simpa using hfu
    rcases h u v huv with heq | hdis
    · have hiv : H i v := (heq i).mp hiu
      have hw : ∃ j, H j u ∧ H j v := ⟨i, hiu, hiv⟩
      simp [σ, hw, hiv]
    · have hw : ¬ ∃ j, H j u ∧ H j v := by
        rintro ⟨j, hj⟩
        exact hdis j hj
      have hiv : ¬ H i v := fun hv => hdis i ⟨hiu, hv⟩
      simp [σ, hw, hiv]

-- If no vertex is certainly faulty, all actual edge-test bits are symmetric.
theorem symmetry_of_ambiguous (E : V → V → Prop)
    (hSym : ∀ u v, E u v → E v u) (σ : V → V → Bool)
    (H : I → V → Prop) (hc : ∀ i, Consistent E σ (fun v => ¬ H i v))
    (hCover : CoversHealthy H) : ∀ u v, E u v → σ u v = σ v u := by
  classical
  intro u v huv
  obtain ⟨i, hi⟩ := hCover u
  obtain ⟨j, hj⟩ := hCover v
  cases h₁ : σ u v <;> cases h₂ : σ v u
  · rfl
  · exfalso
    have hiv : H i v := by
      apply Classical.byContradiction
      intro hn
      have ht := (hc i u v huv (by simpa using hi)).mpr hn
      simp [h₁] at ht
    exact ((hc i v u (hSym u v huv) (by simpa using hiv)).mp h₂) hi
  · exfalso
    have hju : H j u := by
      apply Classical.byContradiction
      intro hn
      have ht := (hc j v u (hSym u v huv) (by simpa using hj)).mpr hn
      simp [h₂] at ht
    exact ((hc j u v huv (by simpa using hju)).mp h₁) hj
  · rfl

-- A partial cell label: none is the separator; some c is a cell.
def Separated (E : V → V → Prop) (label : V → Option C) : Prop :=
  ∀ u v a b, E u v → label u = some a → label v = some b → a = b

def Touch (E : V → V → Prop) (label : V → Option C) (s : V) (c : C) : Prop :=
  ∃ w, E s w ∧ label w = some c

def Base (label : V → Option C) (v : V) : Prop := label v = none

def Exclude (E : V → V → Prop) (label : V → Option C) (s v : V) : Prop :=
  (label v = none ∧ v ≠ s) ∨ ∃ c, label v = some c ∧ Touch E label s c

noncomputable def CellSyndrome (label : V → Option C) (u v : V) : Bool :=
  by classical exact if ∃ c, label u = some c ∧ label v = some c then false else true

theorem consistent_base (E : V → V → Prop) (label : V → Option C)
    (hsep : Separated E label) : Consistent E (CellSyndrome label) (Base label) := by
  classical
  intro u v huv hu
  cases huL : label u with
  | none => exact (hu huL).elim
  | some a =>
    cases hvL : label v with
    | none => simp [CellSyndrome, Base, huL, hvL]
    | some b =>
      have hab := hsep u v a b huv huL hvL
      subst b
      simp [CellSyndrome, Base, huL, hvL]

-- Unlike the earlier one-cell witness, this construction makes every cell
-- adjacent to s faulty. It works for ANY number of such cells.
theorem consistent_exclude (E : V → V → Prop)
    (hSym : ∀ u v, E u v → E v u) (hLoop : ∀ v, ¬ E v v)
    (label : V → Option C) (hsep : Separated E label) (s : V)
    (hs : label s = none) : Consistent E (CellSyndrome label) (Exclude E label s) := by
  classical
  intro u v huv hu
  cases huL : label u with
  | none =>
    have hus : u = s := by
      apply Classical.byContradiction
      intro hn
      exact hu (Or.inl ⟨huL, hn⟩)
    subst u
    have hvs : v ≠ s := by
      intro h
      subst v
      exact hLoop s huv
    cases hvL : label v with
    | none => simp [CellSyndrome, Exclude, hs, hvL, hvs]
    | some b =>
      have ht : Touch E label s b := ⟨v, huv, hvL⟩
      simp [CellSyndrome, Exclude, hs, hvL, ht]
  | some a =>
    have hnta : ¬ Touch E label s a := fun ht => hu (Or.inr ⟨a, huL, ht⟩)
    cases hvL : label v with
    | none =>
      have hvs : v ≠ s := by
        intro h
        subst v
        exact hnta ⟨u, hSym u s huv, huL⟩
      simp [CellSyndrome, Exclude, huL, hvL, hvs]
    | some b =>
      have hab := hsep u v a b huv huL hvL
      subst b
      simp [CellSyndrome, Exclude, huL, hvL, hnta]

theorem excludes_self (E : V → V → Prop) (label : V → Option C)
    (s : V) (hs : label s = none) : ¬ Exclude E label s s := by
  simp [Exclude, hs]

-- Every vertex is healthy in at least one of the constructed explanations.
-- The base explanation contains each s, but its own exclusion does not.
theorem no_certain_fault (E : V → V → Prop)
    (hSym : ∀ u v, E u v → E v u) (hLoop : ∀ v, ¬ E v v)
    (label : V → Option C) (hsep : Separated E label) :
    ∀ v, ∃ F : V → Prop, Consistent E (CellSyndrome label) F ∧ ¬ F v := by
  intro v
  cases hv : label v with
  | none => exact ⟨Exclude E label v, consistent_exclude E hSym hLoop label hsep v hv,
      excludes_self E label v hv⟩
  | some c => exact ⟨Base label, consistent_base E label hsep, by simp [Base, hv]⟩

-- Cardinality of a predicate on a finite enumeration (with multiplicities if
-- a non-Nodup enumeration is used). The intended universe lists each vertex once.
noncomputable def card (vs : List V) (P : V → Prop) : Nat := by
  classical exact vs.countP (fun v => decide (P v))

theorem card_nil (P : V → Prop) : card [] P = 0 := by simp [card]

theorem card_cons (vs : List V) (P : V → Prop) (v : V) :
    card (v :: vs) P = card vs P + (if P v then 1 else 0) := by
  classical
  simp [card, List.countP_cons]

theorem card_mono (vs : List V) (P R : V → Prop) (h : ∀ v, P v → R v) :
    card vs P ≤ card vs R := by
  classical
  induction vs with
  | nil => simp [card]
  | cons v vs ih =>
    rw [card_cons, card_cons]
    by_cases hp : P v
    · have hr := h v hp
      simp [hp, hr]
      exact ih
    · by_cases hr : R v <;> simp [hp, hr] <;> omega

theorem card_union (vs : List V) (P R : V → Prop) :
    card vs (fun v => P v ∨ R v) ≤ card vs P + card vs R := by
  classical
  induction vs with
  | nil => simp [card]
  | cons v vs ih =>
    rw [card_cons, card_cons, card_cons]
    by_cases hp : P v <;> by_cases hr : R v <;> simp [hp, hr] <;> omega

theorem card_true (vs : List V) : card vs (fun _ => True) = vs.length := by
  classical
  induction vs with
  | nil => simp [card]
  | cons v vs ih => rw [card_cons, ih]; simp

theorem card_false (vs : List V) : card vs (fun _ => False) = 0 := by
  classical
  induction vs with
  | nil => simp [card]
  | cons v vs ih => rw [card_cons, ih]; simp

def InCells (label : V → Option C) (cs : List C) (v : V) : Prop :=
  ∃ c ∈ cs, label v = some c

theorem card_cells_le (vs : List V) (label : V → Option C) (cs : List C)
    (k : Nat) (hk : ∀ c, card vs (fun v => label v = some c) ≤ k) :
    card vs (InCells label cs) ≤ cs.length * k := by
  classical
  induction cs with
  | nil => simp [InCells, card]
  | cons c cs ih =>
    have heq : InCells label (c :: cs) =
        (fun v => label v = some c ∨ InCells label cs v) := by
      funext v
      apply propext
      simp [InCells, List.mem_cons]
    rw [heq]
    calc
      card vs (fun v => label v = some c ∨ InCells label cs v) ≤
          card vs (fun v => label v = some c) + card vs (InCells label cs) :=
        card_union vs _ _
      _ ≤ k + cs.length * k := Nat.add_le_add (hk c) ih
      _ = (c :: cs).length * k := by simp [Nat.succ_mul, Nat.add_comm]

-- The exact paper's failure criterion: >=2 admissible consistent sets, no
-- vertex in all such sets. Distinctness is witnessed in one direction.
def AmbiguousAt (E : V → V → Prop) (vs : List V) (σ : V → V → Bool) (t : Nat) : Prop :=
  (∃ F G : V → Prop, Consistent E σ F ∧ card vs F ≤ t ∧
      Consistent E σ G ∧ card vs G ≤ t ∧ ∃ v, F v ∧ ¬ G v) ∧
  (∀ v, ∃ F : V → Prop, Consistent E σ F ∧ card vs F ≤ t ∧ ¬ F v)

def BadAt (E : V → V → Prop) (vs : List V) (t : Nat) : Prop :=
  ∃ σ : V → V → Bool, AmbiguousAt E vs σ t

-- A finite form of the many-cell separator lemma, with actual fault counts
-- and actual multiplicity of distinct consistent explanations.
theorem adhesion_bad (E : V → V → Prop)
    (hSym : ∀ u v, E u v → E v u) (hLoop : ∀ v, ¬ E v v)
    (vs : List V) (label : V → Option C) (hsep : Separated E label)
    (hne : ∃ s, label s = none) (touches : V → List C) (L k : Nat)
    (hc : ∀ s c, label s = none → Touch E label s c → c ∈ touches s)
    (hL : ∀ s, label s = none → (touches s).length ≤ L)
    (hk : ∀ c, card vs (fun v => label v = some c) ≤ k) :
    BadAt E vs (card vs (Base label) + L*k) := by
  classical
  let t := card vs (Base label) + L*k
  have hbase : card vs (Base label) ≤ t := by dsimp [t]; omega
  have hex : ∀ s, label s = none → card vs (Exclude E label s) ≤ t := by
    intro s hs
    calc
      card vs (Exclude E label s) ≤ card vs (fun v => Base label v ∨ InCells label (touches s) v) := by
        apply card_mono
        intro v hv
        rcases hv with ⟨hv, _⟩ | ⟨c, hv, ht⟩
        · exact Or.inl hv
        · exact Or.inr ⟨c, hc s c hs ht, hv⟩
      _ ≤ card vs (Base label) + card vs (InCells label (touches s)) := card_union vs _ _
      _ ≤ t := Nat.add_le_add_left (Nat.le_trans (card_cells_le vs label _ k hk)
          (Nat.mul_le_mul_right k (hL s hs))) _
  refine ⟨CellSyndrome label, ?_, ?_⟩
  · obtain ⟨s, hs⟩ := hne
    exact ⟨Base label, Exclude E label s, consistent_base E label hsep, hbase,
      consistent_exclude E hSym hLoop label hsep s hs, hex s hs,
      s, hs, excludes_self E label s hs⟩
  · intro v
    cases hv : label v with
    | none => exact ⟨Exclude E label v, consistent_exclude E hSym hLoop label hsep v hv,
        hex v hv, excludes_self E label v hv⟩
    | some c => exact ⟨Base label, consistent_base E label hsep, hbase, by simp [Base, hv]⟩

-- Reachability inside a predicate P, including a zero-length walk.
inductive Reach (E : V → V → Prop) (P : V → Prop) : V → V → Prop where
  | refl {u} : P u → Reach E P u u
  | tail {u v w} : Reach E P u v → E v w → P w → Reach E P u w

theorem reach_end (E : V → V → Prop) (P : V → Prop) {u v : V}
    (h : Reach E P u v) : P v := by
  cases h with
  | refl h => exact h
  | tail _ _ h => exact h

-- A path inside any known fault-free region propagates health for every
-- other explanation that has a healthy starting vertex.
theorem propagate_health (E : V → V → Prop) (σ : V → V → Bool)
    (F G P : V → Prop) (hf : Consistent E σ F) (hg : Consistent E σ G)
    (hp : ∀ v, P v → ¬ F v) {u v : V}
    (hr : Reach E P u v) (hu : ¬ G u) : ¬ G v := by
  induction hr with
  | refl _ => exact hu
  | @tail b c hr hab hpc ih =>
    intro hgc
    have hb : P b := reach_end E P hr
    have htest := (hg b c hab ih).mpr hgc
    exact hp c hpc ((hf b c hab (hp b hb)).mp htest)

-- A useful connectivity formulation: every nontrivial vertex cut has an edge.
def ConnectedCuts (E : V → V → Prop) : Prop :=
  ∀ P : V → Prop, (∃ u, P u) → (∃ v, ¬ P v) →
    ∃ u v, P u ∧ ¬ P v ∧ E u v

-- Complete lower-bound mechanism: in any genuinely ambiguous syndrome with
-- <N faults, every healthy connected component of any explanation has <=t
-- vertices. Both the entire-graph and empty-component edge cases are covered.
theorem bad_component_small (E : V → V → Prop) (hCut : ConnectedCuts E)
    (vs : List V) (σ : V → V → Bool) (t : Nat) (ht : t < vs.length)
    (hbad : AmbiguousAt E vs σ t) (F P : V → Prop)
    (hf : Consistent E σ F) (hp : ∀ v, P v → ¬ F v)
    (hclosed : ∀ u v, P u → E u v → ¬ F v → P v)
    (hconn : ∀ u v, P u → P v → Reach E P u v) : card vs P ≤ t := by
  classical
  by_cases hne : ∃ u, P u
  · by_cases hproper : ∃ v, ¬ P v
    · obtain ⟨u, v, hu, hv, huv⟩ := hCut P hne hproper
      have hfv : F v := by
        apply Classical.byContradiction
        intro h
        exact hv (hclosed u v hu huv h)
      obtain ⟨G, hg, hgc, hgv⟩ := hbad.2 v
      have hgu : G u := by
        apply Classical.byContradiction
        intro h
        exact hgv ((hg u v huv h).mp ((hf u v huv (hp u hu)).mpr hfv))
      apply Nat.le_trans (card_mono vs P G ?_) hgc
      intro w hw
      apply Classical.byContradiction
      intro hgw
      exact (propagate_health E σ F G P hf hg hp (hconn w u hw hu) hgw) hgu
    · have hall : ∀ v, P v := by
        intro v
        apply Classical.byContradiction
        intro hn
        exact hproper ⟨v, hn⟩
      obtain ⟨G, J, hg, hgc, hj, hjc, w, hgw, hjw⟩ := hbad.1
      have hex : ∃ z, ¬ G z := by
        apply Classical.byContradiction
        intro hn
        have hgall : ∀ z, G z := by
          intro z
          apply Classical.byContradiction
          intro hz
          exact hn ⟨z, hz⟩
        have hle := card_mono vs (fun _ => True) G (fun z _ => hgall z)
        rw [card_true] at hle
        omega
      obtain ⟨z, hz⟩ := hex
      exact ((propagate_health E σ F G P hf hg hp (hconn z w (hall z) (hall w)) hz) hgw).elim
  · have hle := card_mono vs P (fun _ => False) (fun v hv => hne ⟨v, hv⟩)
    rw [card_false] at hle
    omega

#print axioms card_cells_le
#print axioms adhesion_bad
#print axioms propagate_health
#print axioms bad_component_small

#print axioms compatible_iff_labels
#print axioms symmetry_of_ambiguous
#print axioms consistent_base
#print axioms consistent_exclude
#print axioms excludes_self
#print axioms no_certain_fault
end
end Diag88
