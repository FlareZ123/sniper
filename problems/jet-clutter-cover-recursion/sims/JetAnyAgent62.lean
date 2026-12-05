import Std

namespace JetAnyAgent62

-- The four omitted pairs: triangle plus disjoint pair.
def omitted (e : Fin 4) (x : Fin 5) : Bool :=
  match e.val with
  | 0 => x.val == 0 || x.val == 1
  | 1 => x.val == 1 || x.val == 2
  | 2 => x.val == 2 || x.val == 0
  | _ => x.val == 3 || x.val == 4

def witness {A : Type} (col : Fin 5 → A) : Prop :=
  ∀ x : Fin 5, ∃ e : Fin 4, omitted e x = false ∧
    ∀ y : Fin 5, omitted e y = false → col y = col x → y = x

def missing {A : Type} (col : Fin 5 → A) (e : Fin 4) (x : Fin 5) : Prop :=
  ∀ y : Fin 5, omitted e y = false → col y ≠ col x

def noMissing {A : Type} (col : Fin 5 → A) : Prop :=
  ∀ e : Fin 4, ∀ x : Fin 5, ¬ missing col e x

def oneMissing {A : Type} (col : Fin 5 → A) : Prop :=
  ∀ e : Fin 4, ∃ x : Fin 5, missing col e x ∧
    ∀ y : Fin 5, missing col e y → col y = col x

def labels (a b c d f : Fin 5) (x : Fin 5) : Fin 5 :=
  if x.val = 0 then a else if x.val = 1 then b else
  if x.val = 2 then c else if x.val = 3 then d else f

instance (col : Fin 5 → Fin 5) : Decidable (witness col) := by unfold witness; infer_instance
instance (col : Fin 5 → Fin 5) (e : Fin 4) (x : Fin 5) : Decidable (missing col e x) := by unfold missing; infer_instance
instance (col : Fin 5 → Fin 5) : Decidable (noMissing col) := by unfold noMissing; infer_instance
instance (col : Fin 5 → Fin 5) : Decidable (oneMissing col) := by unfold oneMissing; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_obstruction_tuple : ∀ b c d f : Fin 5,
    b.val ≤ 1 → c.val ≤ 2 → d.val ≤ 3 →
    ¬ (witness (labels 0 b c d f) ∧ (noMissing (labels 0 b c d f) ∨ oneMissing (labels 0 b c d f))) := by
  decide

theorem finite_obstruction (col : Fin 5 → Fin 5)
    (hcanon : ∀ x, (col x).val ≤ x.val) :
    ¬ (witness col ∧ (noMissing col ∨ oneMissing col)) := by
  have h0 : col 0 = 0 := by have := hcanon 0; omega
  have he : labels (col 0) (col 1) (col 2) (col 3) (col 4) = col := by
    funext x
    have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by omega
    rcases hx with rfl | rfl | rfl | rfl | rfl <;> rfl
  rw [← he, h0]
  exact finite_obstruction_tuple _ _ _ _ (hcanon 1) (hcanon 2) (hcanon 3)

noncomputable def repValue {A : Type} (col : Fin 5 → A) (z : A) : Fin 5 :=
  @ite _ (col 0 = z) (Classical.propDecidable _) 0
    (@ite _ (col 1 = z) (Classical.propDecidable _) 1
    (@ite _ (col 2 = z) (Classical.propDecidable _) 2
    (@ite _ (col 3 = z) (Classical.propDecidable _) 3 4)))

noncomputable def rep {A : Type} (col : Fin 5 → A) (x : Fin 5) : Fin 5 :=
  repValue col (col x)

theorem rep_correct {A : Type} (col : Fin 5 → A) (x : Fin 5) :
    col (rep col x) = col x := by
  unfold rep repValue
  split
  · assumption
  · split
    · assumption
    · split
      · assumption
      · split
        · assumption
        · have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by omega
          rcases hx with rfl | rfl | rfl | rfl | rfl <;> simp_all

theorem rep_le {A : Type} (col : Fin 5 → A) (x : Fin 5) :
    (rep col x).val ≤ x.val := by
  unfold rep repValue
  split
  · omega
  · split
    · have h : x ≠ 0 := by intro h; subst x; contradiction
      omega
    · split
      · have h0 : x ≠ 0 := by intro h; subst x; contradiction
        have h1 : x ≠ 1 := by intro h; subst x; contradiction
        omega
      · split
        · have h0 : x ≠ 0 := by intro h; subst x; contradiction
          have h1 : x ≠ 1 := by intro h; subst x; contradiction
          have h2 : x ≠ 2 := by intro h; subst x; contradiction
          omega
        · have h0 : x ≠ 0 := by intro h; subst x; contradiction
          have h1 : x ≠ 1 := by intro h; subst x; contradiction
          have h2 : x ≠ 2 := by intro h; subst x; contradiction
          have h3 : x ≠ 3 := by intro h; subst x; contradiction
          omega

theorem rep_eq_iff {A : Type} (col : Fin 5 → A) (x y : Fin 5) :
    rep col x = rep col y ↔ col x = col y := by
  constructor
  · intro h
    rw [← rep_correct col x, ← rep_correct col y, h]
  · intro h
    exact congrArg (repValue col) h

theorem obstruction {A : Type} (col : Fin 5 → A) :
    ¬ (witness col ∧ (noMissing col ∨ oneMissing col)) := by
  intro ⟨hw,hm⟩
  apply finite_obstruction (rep col) (rep_le col)
  have he := rep_eq_iff col
  have hw' : witness (rep col) := by
    intro x
    obtain ⟨e,hx,h⟩ := hw x
    exact ⟨e,hx,fun y hy hyc => h y hy ((he y x).mp hyc)⟩
  have hmiss : ∀ e x, missing (rep col) e x ↔ missing col e x := by
    intro e x
    unfold missing
    constructor <;> intro h y hy hc
    · exact h y hy ((he y x).mpr hc)
    · exact h y hy ((he y x).mp hc)
  refine ⟨hw',?_⟩
  rcases hm with hm | hm
  · exact Or.inl (fun e x h => hm e x ((hmiss e x).mp h))
  · right
    intro e
    obtain ⟨x,hx,hu⟩ := hm e
    exact ⟨x,(hmiss e x).mpr hx,fun y hy => (he y x).mpr (hu y ((hmiss e y).mp hy))⟩

abbrev Core (t : Nat) := Sum (Fin 5) (Fin t)
abbrev Vertex (t : Nat) := Sum (Core t) (Fin 4)

def mark {t : Nat} (x : Fin 5) : Vertex t := .inl (.inl x)
def extra {t : Nat} (x : Fin t) : Vertex t := .inl (.inr x)
def pad {t : Nat} (e : Fin 4) : Vertex t := .inr e

def inEdge {t : Nat} (e : Fin 4) : Vertex t → Prop
  | .inl (.inl x) => omitted e x = false
  | .inl (.inr _) => True
  | .inr j => j = e

-- A partition into ordinary inclusion-minimal covers of an arbitrary
-- edge-deletion subclutter. The colors may be any type, not just k labels.
def FixedColoring {t : Nat} {A : Type} (col : Vertex t → A) (selected : Fin 4 → Prop) : Prop :=
  (∀ e, selected e → ∀ c : A, ∃ v, inEdge e v ∧ col v = c) ∧
  (∀ v, ∃ e, selected e ∧ inEdge e v ∧
    ∀ w, inEdge e w → col w = col v → w = v)

theorem no_fixed_coloring {t : Nat} {A : Type} (col : Vertex t → A)
    (selected : Fin 4 → Prop) : ¬ FixedColoring col selected := by
  classical
  intro ⟨hit,priv⟩
  have allsel : ∀ e, selected e := by
    intro e
    obtain ⟨j,hj,hp,_⟩ := priv (pad e)
    have he : e = j := hp
    exact he ▸ hj
  have padUnique : ∀ e v, inEdge e v → col v = col (pad e) → v = pad e := by
    intro e v hv hc
    obtain ⟨j,_,hj,hu⟩ := priv (pad e)
    have he : e = j := hj
    subst j
    exact hu v hv hc
  have noExtra : ∀ (x : Fin 5) (z : Fin t), col (extra z) ≠ col (mark x) := by
    intro x z hc
    obtain ⟨e,_,_,hu⟩ := priv (mark x)
    have h := hu (extra z) (by trivial) hc
    cases h
  let c : Fin 5 → A := fun x => col (mark x)
  have hw : witness c := by
    intro x
    obtain ⟨e,_,hx,hu⟩ := priv (mark x)
    refine ⟨e,hx,?_⟩
    intro y hy hc
    have h := hu (mark y) hy hc
    simpa [mark] using h
  apply obstruction c
  refine ⟨hw,?_⟩
  by_cases habs : ∃ a : A, (∀ x : Core t, col (.inl x) ≠ a)
  · left
    obtain ⟨a,ha⟩ := habs
    have hpad : ∀ e, col (pad e) = a := by
      intro e
      obtain ⟨v,hv,hc⟩ := hit e (allsel e) a
      cases v with
      | inl x => exact False.elim (ha x hc)
      | inr j =>
        have hje : j = e := hv
        subst j
        exact hc
    intro e x hm
    obtain ⟨v,hv,hc⟩ := hit e (allsel e) (c x)
    cases v with
    | inl z =>
      cases z with
      | inl y => exact hm y hv hc
      | inr y => exact noExtra x y hc
    | inr j =>
      have hje : j = e := hv
      subst j
      exact ha (.inl x) (hc.symm.trans (hpad e))
  · right
    intro e
    have hsome : ∃ x : Core t, col (.inl x) = col (pad e) := by
      apply Classical.byContradiction
      intro hn
      apply habs
      exact ⟨col (pad e), fun x h => hn ⟨x,h⟩⟩
    obtain ⟨z,hz⟩ := hsome
    have hzout : ¬ inEdge e (.inl z) := by
      intro h
      have := padUnique e (.inl z) h hz
      cases this
    cases z with
    | inr z => exact False.elim (hzout (by trivial))
    | inl x =>
      refine ⟨x,?_,?_⟩
      · intro y hy hc
        have h := padUnique e (mark y) hy (hc.trans hz)
        cases h
      · intro y hy
        obtain ⟨v,hv,hc⟩ := hit e (allsel e) (c y)
        cases v with
        | inl z =>
          cases z with
          | inl z => exact False.elim (hy z hv hc)
          | inr z => exact False.elim (noExtra y z hc)
        | inr j =>
          have hje : j = e := hv
          subst j
          exact hc.symm.trans hz.symm

def coreTriple (e : Fin 4) : List (Fin 5) :=
  match e.val with
  | 0 => [2,3,4]
  | 1 => [0,3,4]
  | 2 => [1,3,4]
  | _ => [0,1,2]

def edgeList (t : Nat) (e : Fin 4) : List (Vertex t) :=
  (coreTriple e).map mark ++ ((List.finRange t).map extra ++ [pad e])

theorem triple_mem : ∀ (e : Fin 4) (x : Fin 5), x ∈ coreTriple e ↔ omitted e x = false := by
  decide

theorem triple_len : ∀ e : Fin 4, (coreTriple e).length = 3 := by decide

theorem triple_nodup : ∀ e : Fin 4, (coreTriple e).Nodup := by decide

theorem edge_mem {t : Nat} (e : Fin 4) (v : Vertex t) :
    v ∈ edgeList t e ↔ inEdge e v := by
  cases v with
  | inl z =>
    cases z with
    | inl x => simp [edgeList, mark, extra, pad, inEdge, triple_mem]
    | inr x => simp [edgeList, mark, extra, pad, inEdge, List.mem_finRange]
  | inr j => simp [edgeList, mark, extra, pad, inEdge]

theorem edge_length (t : Nat) (e : Fin 4) : (edgeList t e).length = t+4 := by
  simp [edgeList, triple_len]; omega

theorem edge_nodup (t : Nat) (e : Fin 4) : (edgeList t e).Nodup := by
  unfold edgeList
  apply List.nodup_append.mpr
  refine ⟨?_,?_,?_⟩
  · apply List.Pairwise.map mark _ (triple_nodup e)
    intro a b hab he
    exact hab (by simpa [mark] using he)
  · apply List.nodup_append.mpr
    refine ⟨?_,by simp,?_⟩
    · apply List.Pairwise.map extra _ (List.nodup_finRange t)
      intro a b hab he
      exact hab (by simpa [extra] using he)
    · intro a ha b hb
      obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha
      have he := List.eq_of_mem_singleton hb
      subst b
      simp [extra,pad]
  · intro a ha b hb
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha
    rcases List.mem_append.mp hb with hb | hb
    · obtain ⟨y,_,rfl⟩ := List.mem_map.mp hb
      simp [mark,extra]
    · have he := List.eq_of_mem_singleton hb
      subst b
      simp [mark,pad]

theorem edge_incident {t : Nat} (v : Vertex t) : ∃ e : Fin 4, v ∈ edgeList t e := by
  cases v with
  | inl z =>
    cases z with
    | inl x =>
      have hh : ∀ x : Fin 5, ∃ e : Fin 4, omitted e x = false := by decide
      obtain ⟨e,he⟩ := hh x
      exact ⟨e,(edge_mem e (mark x)).mpr he⟩
    | inr x => exact ⟨0,(edge_mem 0 (extra x)).mpr trivial⟩
  | inr e => exact ⟨e,(edge_mem e (pad e)).mpr rfl⟩

-- Literal jet edges are arbitrary index assignments on a listed edge
-- with nonnegative sum at most s. Every on-edge index is then <= s.
def mass {V : Type} (e : List V) (f : V → Nat) : Nat := (e.map f).sum

def JetCover {t : Nat} (s : Nat) (W : Vertex t → Nat → Prop) : Prop :=
  ∀ (e : Fin 4) (f : Vertex t → Nat), mass (edgeList t e) f ≤ s →
    ∃ v, v ∈ edgeList t e ∧ W v (f v)

def MinimalJet {t : Nat} (s : Nat) (W : Vertex t → Nat → Prop) : Prop :=
  JetCover s W ∧ ∀ W' : Vertex t → Nat → Prop,
    (∀ v i, W' v i → W v i) → JetCover s W' → ∀ v i, W v i → W' v i

theorem mass_ge_length {V : Type} (e : List V) (f : V → Nat)
    (h : ∀ v ∈ e, 1 ≤ f v) : e.length ≤ mass e f := by
  induction e with
  | nil => simp [mass]
  | cons a e ih =>
    have ha := h a (by simp)
    have he := ih (fun v hv => h v (by simp [hv]))
    simp [mass] at he ⊢
    omega

theorem one_zero_mass {V : Type} [DecidableEq V] (e : List V) (v : V)
    (hd : e.Nodup) : mass e (fun x => if x = v then 0 else 1) + (if v ∈ e then 1 else 0) = e.length := by
  induction e with
  | nil => simp [mass]
  | cons a e ih =>
    have hdn := List.nodup_cons.mp hd
    have ht := ih hdn.2
    by_cases he : a = v
    · subst a
      simp [mass, hdn.1] at ht ⊢
      omega
    · simp [mass, he, Ne.symm he] at ht ⊢
      omega

theorem literal_jet_minimal (t : Nat) :
    MinimalJet (t+3) (fun (_ : Vertex t) i => i = 0) := by
  classical
  refine ⟨?_,?_⟩
  · intro e f hf
    apply Classical.byContradiction
    intro hn
    have hh : ∀ v ∈ edgeList t e, 1 ≤ f v := by
      intro v hv
      have hne : f v ≠ 0 := fun h => hn ⟨v,hv,h⟩
      omega
    have hl := mass_ge_length (edgeList t e) f hh
    rw [edge_length] at hl
    omega
  · intro W' hsub hcover v i hi
    subst i
    obtain ⟨e,he⟩ := edge_incident v
    let f : Vertex t → Nat := fun w => if w = v then 0 else 1
    have hm := one_zero_mass (edgeList t e) v (edge_nodup t e)
    simp [he, edge_length] at hm
    have hle : mass (edgeList t e) f ≤ t+3 := by unfold f; omega
    obtain ⟨w,_,hw⟩ := hcover e f hle
    have hz := hsub w (f w) hw
    have hwv : w = v := by
      by_cases h : w = v
      · exact h
      · simp [f,h] at hz
    subst w
    simpa [f] using hw

-- All-one vertex weights are exactly a partition into minimal covers,
-- regardless of how many summands are used.  Both halves concern the
-- literal four-edge family, with jet order s=t+3 and uniformity k=t+4.
theorem literal_jet_no_any_fixed (t : Nat) :
    MinimalJet (t+3) (fun (_ : Vertex t) i => i = 0) ∧
      ∀ (q : Nat) (col : Vertex t → Fin q) (selected : Fin 4 → Prop),
        ¬ FixedColoring col selected :=
  ⟨literal_jet_minimal t, fun _ col selected => no_fixed_coloring col selected⟩

#print axioms literal_jet_no_any_fixed
#print axioms no_fixed_coloring

end JetAnyAgent62
