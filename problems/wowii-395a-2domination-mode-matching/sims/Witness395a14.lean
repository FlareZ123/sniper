import RootedFormula14

namespace Agent14.Witness395a
open RootedFormula

abbrev Old := Fin 6
abbrev Core := Vertex Old

def xs : List Old := [0,1,2,3,4,5]
def F (x : Old) : List Old :=
  match x.val with
  | 0 => [4,5]
  | 1 | 2 => [3,4,5]
  | 3 => [1,2]
  | _ => [0,1,2]

def a : Old := 0
def b : Old := 3

def fn (x : Core) : List Core := qNeighbors F a b x

def cvs : List Core := qVertices xs

theorem fdeg : ∀ x : Old, (F x).length = if x = a ∨ x = b then 2 else 3 := by decide

@[simp] theorem f0 : F 0 = [4,5] := rfl
@[simp] theorem f1 : F 1 = [3,4,5] := rfl
@[simp] theorem f2 : F 2 = [3,4,5] := rfl
@[simp] theorem f3 : F 3 = [1,2] := rfl
@[simp] theorem f4 : F 4 = [0,1,2] := rfl
@[simp] theorem f5 : F 5 = [0,1,2] := rfl

theorem f_upper (T : Old -> Bool) (h : Diss F T) : count T xs <= 3 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  cases hT0 : T 0 <;> cases hT1 : T 1 <;> cases hT2 : T 2 <;>
    cases hT3 : T 3 <;> cases hT4 : T 4 <;> cases hT5 : T 5 <;>
    simp [xs, bit, hT0, hT1, hT2, hT3, hT4, hT5] at h0 h1 h2 h3 h4 h5 ⊢

theorem f_avoid_upper (T : Old -> Bool) (h : Diss F T) (ha : T a = false) (hb : T b = false) :
    count T xs <= 2 := by
  have h1 := h 1
  have h2 := h 2
  have h4 := h 4
  have h5 := h 5
  change T 0 = false at ha
  change T 3 = false at hb
  cases hT1 : T 1 <;> cases hT2 : T 2 <;> cases hT4 : T 4 <;> cases hT5 : T 5 <;>
    simp [xs, bit, ha, hb, hT1, hT2, hT4, hT5] at h1 h2 h4 h5 ⊢

def Ta (x : Old) : Bool := x.val < 3
def Tb (x : Old) : Bool := x.val == 1 || x.val == 2

theorem ta_diss : Diss F Ta := by unfold Diss; decide
theorem tb_diss : Diss F Tb := by unfold Diss; decide
theorem ta_count : count Ta xs = 3 := by decide
theorem tb_count : count Tb xs = 2 := by decide
theorem tb_a : Tb a = false := by decide
theorem tb_b : Tb b = false := by decide

theorem core_min (j : Nat) (hj : j <= 2) :
    (∀ s, OmitOK F a b j s -> 5 <= count (fun x => !s x) cvs) ∧
    (∃ s, OmitOK F a b j s ∧ count (fun x => !s x) cvs = 5) := by
  have h := exact_selected F a b xs fdeg j hj 3 2 f_upper f_avoid_upper Ta ta_diss ta_count Tb tb_diss tb_count tb_a tb_b
  exact h


open Vertex

-- The core lists are exhaustive, with no repetitions, and give a simple graph.
theorem cvs_complete (c : Core) : c ∈ cvs := by
  cases c with
  | old i => exact (by decide : ∀ i : Old, old i ∈ cvs) i
  | u => decide
  | r => decide
  | v => decide

theorem cvs_nodup : cvs.Nodup := by decide

theorem fn_nodup (c : Core) : (fn c).Nodup := by
  have h : cvs.all (fun c => decide (fn c).Nodup) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h c (cvs_complete c))

theorem fn_loopless (c : Core) : c ∉ fn c := by
  have h : cvs.all (fun c => decide (c ∉ fn c)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h c (cvs_complete c))

theorem fn_symm (c d : Core) : d ∈ fn c ↔ c ∈ fn d := by
  have h : cvs.all (fun c => cvs.all (fun d => decide (d ∈ fn c ↔ c ∈ fn d))) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp h c (cvs_complete c)) d (cvs_complete d))

def leafCount {W : Type} (P : W -> Bool) (xs : List W) := count P xs

theorem count_all_true {W : Type} (s : W -> Bool) (xs : List W)
    (h : ∀ x ∈ xs, s x = true) : count s xs = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ z ∈ xs, s z = true := fun z hz => h z (by simp [hz])
    simp [hx, ih ht, Nat.add_comm]

theorem count_all_false {W : Type} (s : W -> Bool) (xs : List W)
    (h : ∀ x ∈ xs, s x = false) : count s xs = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ z ∈ xs, s z = false := fun z hz => h z (by simp [hz])
    simp [hx, ih ht]

theorem nodup_map_inj {V W : Type} (f : V -> W)
    (hf : ∀ x y, f x = f y -> x = y) (l : List V) (hl : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.nodup_cons] at hl
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hl.2⟩
    intro hm
    obtain ⟨y, hy, hxy⟩ := List.mem_map.mp hm
    have he := hf y x hxy
    exact hl.1 (he ▸ hy)

theorem nodup_ofFn_inj {W : Type} (n : Nat) (f : Fin n -> W)
    (hf : ∀ x y, f x = f y -> x = y) : (List.ofFn f).Nodup := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨i, hi⟩ := List.mem_ofFn.mp hm
      have he := congrArg Fin.val (hf i.succ 0 hi)
      simp at he
    · apply ih
      intro i j h
      have he := hf i.succ j.succ h
      exact Fin.succ_inj.mp he

inductive V (L : Nat) where
  | core : Core -> V L
  | leaf : Fin L -> V L
  deriving DecidableEq

open V

def lv (L : Nat) : List (V L) := List.ofFn leaf

def cv (L : Nat) : List (V L) := cvs.map core

def verts (L : Nat) : List (V L) := cv L ++ lv L

def neighbors {L : Nat} : V L -> List (V L)
  | core c => (fn c).map core ++ (if c = r then lv L else [])
  | leaf _ => [core r]

def Adj {L : Nat} (x y : V L) : Prop := y ∈ neighbors x

theorem mem_lv {L : Nat} (i : Fin L) : leaf i ∈ lv L := List.mem_ofFn.mpr ⟨i,rfl⟩

theorem leaf_only {L : Nat} (x : V L) (hx : x ∈ lv L) : ∃ i : Fin L, leaf i = x := List.mem_ofFn.mp hx

theorem mem_cv {L : Nat} (c : Core) : core c ∈ cv L := List.mem_map.mpr ⟨c,cvs_complete c,rfl⟩

theorem core_only {L : Nat} (x : V L) (hx : x ∈ cv L) : ∃ c : Core, core c = x := by
  obtain ⟨c, _, hc⟩ := List.mem_map.mp hx
  exact ⟨c,hc⟩

theorem core_not_lv {L : Nat} (c : Core) : core c ∉ lv L := by
  intro h
  obtain ⟨i, hi⟩ := leaf_only _ h
  cases hi

theorem leaf_not_cv {L : Nat} (i : Fin L) : leaf i ∉ cv L := by
  intro h
  obtain ⟨c, hc⟩ := core_only _ h
  cases hc

theorem verts_complete {L : Nat} (x : V L) : x ∈ verts L := by
  cases x with
  | core c => exact List.mem_append_left _ (mem_cv c)
  | leaf i => exact List.mem_append_right _ (mem_lv i)

theorem cv_length (L : Nat) : (cv L).length = 9 := by simp [cv]; decide

theorem lv_length (L : Nat) : (lv L).length = L := by simp [lv]

theorem verts_length (L : Nat) : (verts L).length = L+9 := by simp [verts, cv_length, lv_length, Nat.add_comm]

theorem verts_nodup (L : Nat) : (verts L).Nodup := by
  rw [verts, List.nodup_append]
  refine ⟨?_, ?_, ?_⟩
  · apply nodup_map_inj _ (fun x y h => V.core.inj h) _ cvs_nodup
  · apply nodup_ofFn_inj L _ (fun i j h => V.leaf.inj h)
  · intro x hx y hy he
    obtain ⟨c, hc⟩ := core_only x hx
    obtain ⟨i, hi⟩ := leaf_only y hy
    rw [← hc, ← hi] at he
    cases he

theorem neighbors_nodup {L : Nat} (x : V L) : (neighbors x).Nodup := by
  cases x with
  | leaf i => simp [neighbors]
  | core c =>
    rw [neighbors, List.nodup_append]
    refine ⟨nodup_map_inj _ (fun x y h => V.core.inj h) _ (fn_nodup c), ?_, ?_⟩
    · split
      · apply nodup_ofFn_inj L _ (fun i j h => V.leaf.inj h)
      · simp
    · intro x hx y hy he
      by_cases hc : c = r
      · simp [hc] at hy
        obtain ⟨z, _, hz⟩ := List.mem_map.mp hx
        obtain ⟨i, hi⟩ := leaf_only y hy
        rw [← hz, ← hi] at he
        cases he
      · simp [hc] at hy

theorem core_adj {L : Nat} (c d : Core) : Adj (core c : V L) (core d) ↔ d ∈ fn c := by
  unfold Adj neighbors
  rw [List.mem_append]
  constructor
  · intro h
    rcases h with h | h
    · obtain ⟨z, hz, he⟩ := List.mem_map.mp h
      exact (V.core.inj he) ▸ hz
    · split at h
      · exact False.elim (core_not_lv d h)
      · simp at h
  · intro h
    exact Or.inl (List.mem_map.mpr ⟨d,h,rfl⟩)

theorem core_leaf_adj {L : Nat} (c : Core) (i : Fin L) : Adj (core c) (leaf i) ↔ c = r := by
  unfold Adj neighbors
  rw [List.mem_append]
  constructor
  · intro h
    rcases h with h | h
    · obtain ⟨z, _, he⟩ := List.mem_map.mp h
      cases he
    · by_cases hc : c = r
      · exact hc
      · simp [hc] at h
  · intro h
    exact Or.inr (by simp [h, mem_lv])

theorem leaf_core_adj {L : Nat} (i : Fin L) (c : Core) : Adj (leaf i) (core c) ↔ c = r := by
  simp [Adj, neighbors]

theorem leaf_leaf_nonadj {L : Nat} (i j : Fin L) : ¬ Adj (leaf i) (leaf j) := by simp [Adj, neighbors]

theorem simple_loopless {L : Nat} (x : V L) : ¬ Adj x x := by
  cases x with
  | core c => exact fun h => fn_loopless c ((core_adj c c).mp h)
  | leaf i => exact leaf_leaf_nonadj i i

theorem simple_symm {L : Nat} (x y : V L) : Adj x y ↔ Adj y x := by
  cases x <;> cases y
  · rw [core_adj, core_adj]; apply fn_symm
  · rw [core_leaf_adj, leaf_core_adj]
  · rw [leaf_core_adj, core_leaf_adj]
  · exact iff_of_false (leaf_leaf_nonadj _ _) (leaf_leaf_nonadj _ _)


inductive Reach {W : Type} (adj : W -> W -> Prop) : W -> W -> Prop where
  | refl (x : W) : Reach adj x x
  | edge {x y : W} : adj x y -> Reach adj x y
  | trans {x y z : W} : Reach adj x y -> Reach adj y z -> Reach adj x z

theorem Reach.reverse {W : Type} {adj : W -> W -> Prop}
    (hs : ∀ x y, adj x y -> adj y x) {x y : W} (h : Reach adj x y) : Reach adj y x := by
  induction h with
  | refl x => exact .refl x
  | edge h => exact .edge (hs _ _ h)
  | trans _ _ h1 h2 => exact .trans h2 h1

theorem core_reach {L : Nat} (c : Core) : Reach Adj (core r : V L) (core c) := by
  have hu : Reach Adj (core r : V L) (core u) := .edge ((core_adj _ _).mpr (by decide))
  have hv : Reach Adj (core r : V L) (core v) := .edge ((core_adj _ _).mpr (by decide))
  have h0 : Reach Adj (core r : V L) (core (old 0)) := .trans hu (.edge ((core_adj _ _).mpr (by decide)))
  have h3 : Reach Adj (core r : V L) (core (old 3)) := .trans hv (.edge ((core_adj _ _).mpr (by decide)))
  have h1 : Reach Adj (core r : V L) (core (old 1)) := .trans h3 (.edge ((core_adj _ _).mpr (by decide)))
  have h2 : Reach Adj (core r : V L) (core (old 2)) := .trans h3 (.edge ((core_adj _ _).mpr (by decide)))
  have h4 : Reach Adj (core r : V L) (core (old 4)) := .trans h0 (.edge ((core_adj _ _).mpr (by decide)))
  have h5 : Reach Adj (core r : V L) (core (old 5)) := .trans h0 (.edge ((core_adj _ _).mpr (by decide)))
  cases c with
  | u => exact hu
  | v => exact hv
  | r => exact .refl _
  | old x =>
    have he : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 :=
      (by decide : ∀ x : Old, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5) x
    rcases he with he | he | he | he | he | he <;> subst x <;> assumption

theorem connected {L : Nat} (x y : V L) : Reach Adj x y := by
  have h : ∀ z : V L, Reach Adj (core r) z := by
    intro z
    cases z with
    | core c => exact core_reach c
    | leaf i => exact .edge ((core_leaf_adj r i).mpr rfl)
  exact .trans ((h x).reverse (fun u v h => (simple_symm u v).mp h)) (h y)

def degree {L : Nat} (x : V L) : Nat := (neighbors x).length

@[simp] theorem degree_leaf {L : Nat} (i : Fin L) : degree (leaf i) = 1 := rfl
@[simp] theorem degree_root {L : Nat} : degree (core r : V L) = L+2 := by
  simp [degree, neighbors, fn, qNeighbors, lv_length, Nat.add_comm] <;> omega
@[simp] theorem degree_u {L : Nat} : degree (core u : V L) = 2 := rfl
@[simp] theorem degree_v {L : Nat} : degree (core v : V L) = 2 := rfl
@[simp] theorem degree_old {L : Nat} (x : Old) : degree (core (old x) : V L) = 3 := by
  simpa [degree, neighbors, fn] using old_degree F a b fdeg x

def frequency (L d : Nat) : Nat := count (fun x : V L => decide (degree x = d)) (verts L)

theorem frequency_formula (L d : Nat) : frequency L d =
    (if d=3 then 6 else 0) + (if d=2 then 2 else 0) +
    (if d=L+2 then 1 else 0) + (if d=1 then L else 0) := by
  unfold frequency verts cv
  rw [count_append, count_map]
  have hl : count (fun x : V L => decide (degree x = d)) (lv L) = (if d=1 then L else 0) := by
    by_cases h : d=1
    · calc
        count (fun x : V L => decide (degree x = d)) (lv L) = (lv L).length := by
          apply count_all_true
          intro x hx
          obtain ⟨i, hi⟩ := leaf_only x hx
          subst x
          simp [h]
        _ = _ := by simp [h, lv_length]
    · simp only [h, ite_false]
      apply count_all_false
      intro x hx
      obtain ⟨i, hi⟩ := leaf_only x hx
      subst x
      simp [Ne.symm h]
  rw [hl]
  change count (fun x : Core => decide (degree (core x : V L) = d))
    [old 0, old 1, old 2, old 3, old 4, old 5, u,r,v] + _ = _
  simp only [count_cons, count_nil, degree_old, degree_u, degree_root, degree_v]
  simp [bit, eq_comm]
  split <;> split <;> split <;> omega

-- Exactly the smallest mode of the degree sequence, matching the source formula.
def Mode {L : Nat} (x : V L) : Prop := ∀ y : V L,
  frequency L (degree y) <= frequency L (degree x) ∧
  (frequency L (degree y) = frequency L (degree x) -> degree x <= degree y)

def isMode {L : Nat} (x : V L) : Bool := (verts L).all (fun y => decide
  (frequency L (degree y) <= frequency L (degree x) ∧
  (frequency L (degree y) = frequency L (degree x) -> degree x <= degree y)))

theorem mode_iff {L : Nat} (x : V L) : isMode x = true ↔ Mode x := by
  unfold isMode Mode
  rw [List.all_eq_true]
  constructor
  · intro h y
    exact of_decide_eq_true (h y (verts_complete y))
  · intro h y _
    exact decide_eq_true (h y)

theorem freq_one {L : Nat} (_hL : 6 <= L) : frequency L 1 = L := by
  rw [frequency_formula]; simp
theorem freq_two {L : Nat} (hL : 6 <= L) : frequency L 2 = 2 := by
  rw [frequency_formula]; simp [show L ≠ 0 by omega]
theorem freq_three {L : Nat} (hL : 6 <= L) : frequency L 3 = 6 := by
  rw [frequency_formula]; simp [show 3 ≠ L+2 by omega]
theorem freq_root {L : Nat} (hL : 6 <= L) : frequency L (L+2) = 1 := by
  rw [frequency_formula]; simp [show L+2 ≠ 3 by omega, show L ≠ 0 by omega, show L+2 ≠ 1 by omega]

theorem leaf_mode {L : Nat} (hL : 6 <= L) (i : Fin L) : Mode (leaf i) := by
  intro y
  cases y with
  | leaf j => simp
  | core c =>
    cases c <;> simp [freq_one hL, freq_two hL, freq_three hL, freq_root hL] <;> omega

theorem core_not_mode {L : Nat} (hL : 6 <= L) (c : Core) : ¬ Mode (core c : V L) := by
  intro h
  let i : Fin L := ⟨0, by omega⟩
  have hy := h (leaf i)
  cases c <;> simp [freq_one hL, freq_two hL, freq_three hL, freq_root hL] at hy <;> omega

theorem mode_count {L : Nat} (hL : 6 <= L) : count isMode (verts L) = L := by
  rw [verts, count_append]
  have hc : count isMode (cv L) = 0 := by
    apply count_all_false
    intro x hx
    obtain ⟨c,hc⟩ := core_only x hx
    subst x
    cases he : isMode (core c : V L)
    · rfl
    · exact False.elim (core_not_mode hL c ((mode_iff _).mp he))
  have hl : count isMode (lv L) = L := by
    calc
      count isMode (lv L) = (lv L).length := by
        apply count_all_true
        intro x hx
        obtain ⟨i,hi⟩ := leaf_only x hx
        subst x
        exact (mode_iff _).mpr (leaf_mode hL i)
      _ = L := lv_length L
  omega


-- Literal 2-domination on the full graph, not a surrogate on the core.
def TwoDom {L : Nat} (D : V L -> Bool) : Prop :=
  ∀ x, D x = false -> 2 <= count D (neighbors x)

theorem leaf_forced {L : Nat} (D : V L -> Bool) (hD : TwoDom D) (i : Fin L) : D (leaf i) = true := by
  cases h : D (leaf i)
  · have hc := hD (leaf i) h
    simp [neighbors] at hc
    have hb := bit_le_one (D (core r))
    omega
  · rfl

theorem restrict_dom {L : Nat} (D : V L -> Bool) (hD : TwoDom D) :
    OmitOK F a b 0 (fun c => !D (core c)) := by
  intro c hc
  have hDc : D (core c) = false := by simpa using hc
  by_cases hr : c = r
  · simp [hr]
  · have h := hD (core c) hDc
    simp [neighbors, hr, fn] at h
    simpa [hr] using h

theorem leaf_count_selected {L : Nat} (D : V L -> Bool) (h : ∀ i, D (leaf i) = true) : count D (lv L) = L := by
  calc
    count D (lv L) = (lv L).length := by
      apply count_all_true
      intro x hx
      obtain ⟨i,hi⟩ := leaf_only x hx
      subst x
      exact h i
    _ = L := lv_length L

theorem domination_lower {L : Nat} (D : V L -> Bool) (hD : TwoDom D) :
    L+5 <= count D (verts L) := by
  have hc := (core_min 0 (by decide)).1 _ (restrict_dom D hD)
  have hl := leaf_count_selected D (leaf_forced D hD)
  have hc' : 5 <= count (fun x : Core => D (core x)) cvs := by simpa using hc
  rw [verts, count_append, cv, count_map, hl]
  simpa [Nat.add_comm] using Nat.add_le_add_right hc' L

def extendD {L : Nat} (s : Core -> Bool) : V L -> Bool
  | core c => !s c
  | leaf _ => true

theorem domination_attained (L : Nat) : ∃ D : V L -> Bool, TwoDom D ∧ count D (verts L) = L+5 := by
  obtain ⟨s,hs,hc⟩ := (core_min 2 (by decide)).2
  refine ⟨extendD s, ?_, ?_⟩
  · intro x hx
    cases x with
    | leaf i => simp [extendD] at hx
    | core c =>
      have hsc : s c = true := by simpa [extendD] using hx
      have h := hs c hsc
      have h2 : 2 <= count (fun x => !s x) (qNeighbors F a b c) := by simpa using h
      rw [neighbors, count_append, count_map]
      change 2 <= count (fun x => !s x) (qNeighbors F a b c) + _
      omega
  · have hl := leaf_count_selected (extendD (L:=L) s) (fun _ => rfl)
    rw [verts, count_append, cv, count_map, hl]
    change count (fun x => !s x) cvs + L = L+5
    omega

-- Minimum-degree vertices are exactly the leaves.
def MinDegreeVertex {L : Nat} (x : V L) : Prop := ∀ y : V L, degree x <= degree y

theorem leaf_min {L : Nat} (i : Fin L) : MinDegreeVertex (leaf i) := by
  intro y
  cases y with
  | leaf j => simp
  | core c => cases c <;> simp <;> omega

theorem core_not_min {L : Nat} (hL : 6 <= L) (c : Core) : ¬ MinDegreeVertex (core c : V L) := by
  intro h
  let i : Fin L := ⟨0, by omega⟩
  have hc := h (leaf i)
  cases c <;> simp at hc <;> omega

def NonMin {L : Nat} (x : V L) : Prop := ¬ MinDegreeVertex x

-- An arbitrary orientation of each chosen edge, with no repeated endpoints.
-- This is exactly a matching on the induced graph on vertices satisfying P.
def endpoints {W : Type} (M : List (W × W)) : List W := M.flatMap (fun (x,y) => [x,y])

def MatchingIn {L : Nat} (P : V L -> Prop) (M : List (V L × V L)) : Prop :=
  (endpoints M).Nodup ∧ ∀ e ∈ M, Adj e.1 e.2 ∧ P e.1 ∧ P e.2

theorem endpoints_length {W : Type} (M : List (W × W)) : (endpoints M).length = 2*M.length := by
  induction M with
  | nil => simp [endpoints]
  | cons e M ih =>
    cases e
    simp [endpoints] at ih ⊢
    omega

theorem matching_endpoints {L : Nat} (P : V L -> Prop) (M : List (V L × V L))
    (hM : MatchingIn P M) : ∀ x ∈ endpoints M, P x := by
  intro x hx
  obtain ⟨e,he,hx⟩ := List.mem_flatMap.mp hx
  have hp := (hM.2 e he).2
  cases e with
  | mk a b =>
    simp at hx
    rcases hx with hx | hx <;> subst x
    · exact hp.1
    · exact hp.2

theorem nonmin_matching_upper {L : Nat} (M : List (V L × V L)) (hM : MatchingIn NonMin M) : M.length <= 4 := by
  have hs : endpoints M ⊆ cv L := by
    intro x hx
    have hp := matching_endpoints NonMin M hM x hx
    cases x with
    | core c => exact mem_cv c
    | leaf i => exact False.elim (hp (leaf_min i))
  have hn := List.Nodup.length_le_of_subset hM.1 hs
  rw [endpoints_length, cv_length] at hn
  omega

def match4 (L : Nat) : List (V L × V L) := [
  (core (old 0),core u), (core (old 3),core v),
  (core (old 1),core (old 4)), (core (old 2),core (old 5))]

theorem nonmin_matching_attained {L : Nat} (hL : 6 <= L) :
    ∃ M : List (V L × V L), MatchingIn NonMin M ∧ M.length = 4 := by
  refine ⟨match4 L, ⟨?_, ?_⟩, rfl⟩
  · simp [match4, endpoints]
  · intro e he
    simp [match4] at he
    rcases he with he | he | he | he <;> subst e <;>
      exact ⟨(core_adj _ _).mpr (by decide), core_not_min hL _, core_not_min hL _⟩

-- The open neighborhood of degree-two vertices: there is no exclusion of A2.
def N2 {L : Nat} (x : V L) : Prop := ∃ y : V L, degree y = 2 ∧ Adj y x

theorem n2_exact {L : Nat} (hL : 6 <= L) (x : V L) : N2 x ↔
    x = core (old 0) ∨ x = core r ∨ x = core (old 3) := by
  constructor
  · rintro ⟨y,hy,hxy⟩
    cases y with
    | leaf i => simp at hy
    | core c =>
      cases c with
      | old i => simp at hy
      | r => simp at hy; omega
      | u =>
        unfold Adj neighbors at hxy
        simp [fn, qNeighbors, a] at hxy
        rcases hxy with hxy | hxy
        · exact Or.inl hxy
        · exact Or.inr (Or.inl hxy)
      | v =>
        unfold Adj neighbors at hxy
        simp [fn, qNeighbors, b] at hxy
        rcases hxy with hxy | hxy
        · exact Or.inr (Or.inl hxy)
        · exact Or.inr (Or.inr hxy)
  · intro h
    rcases h with h | h | h <;> subst x
    · exact ⟨core u, rfl, (core_adj _ _).mpr (by decide)⟩
    · exact ⟨core u, rfl, (core_adj _ _).mpr (by decide)⟩
    · exact ⟨core v, rfl, (core_adj _ _).mpr (by decide)⟩

theorem n2_independent {L : Nat} (hL : 6 <= L) (x y : V L) (hx : N2 x) (hy : N2 y) : ¬ Adj x y := by
  have hx' := (n2_exact hL x).mp hx
  have hy' := (n2_exact hL y).mp hy
  rcases hx' with hx' | hx' | hx' <;> rcases hy' with hy' | hy' | hy' <;>
    subst x <;> subst y <;> rw [core_adj] <;> decide

theorem n2_matching_upper {L : Nat} (hL : 6 <= L) (M : List (V L × V L))
    (hM : MatchingIn N2 M) : M.length = 0 := by
  cases M with
  | nil => rfl
  | cons e M =>
    have hp := hM.2 e (by simp)
    exact False.elim (n2_independent hL e.1 e.2 hp.2.1 hp.2.2 hp.1)

theorem n2_matching_attained (L : Nat) : ∃ M : List (V L × V L), MatchingIn N2 M ∧ M.length = 0 := by
  exact ⟨[], ⟨by simp [endpoints], by simp⟩, rfl⟩

-- This inequality for every D and every pair of induced-subgraph matchings
-- is stronger than its specialization to minimizing/maximizing witnesses.
theorem literal_disproof {L : Nat} (hL : 6 <= L) (D : V L -> Bool)
    (M1 M2 : List (V L × V L)) (hD : TwoDom D)
    (h1 : MatchingIn NonMin M1) (h2 : MatchingIn N2 M2) :
    count isMode (verts L) + M1.length + M2.length < count D (verts L) := by
  have hd := domination_lower D hD
  have hm := mode_count hL
  have hmu := nonmin_matching_upper M1 h1
  have hz := n2_matching_upper hL M2 h2
  omega

theorem order_gt_two (L : Nat) : 2 < (verts L).length := by rw [verts_length]; omega

-- Finite extremal form of the source inequality: there exist a 2-dominating
-- set and matchings of the two indicated induced subgraphs for which the
-- inequality holds. This is equivalent to the minimum/maximum version:
-- extrema are attained; conversely any witnesses bound the extrema.
def ConjectureHolds (L : Nat) : Prop :=
  ∃ (D : V L -> Bool) (M1 M2 : List (V L × V L)),
    TwoDom D ∧ MatchingIn NonMin M1 ∧ MatchingIn N2 M2 ∧
    count D (verts L) <= count isMode (verts L) + M1.length + M2.length

theorem original_false {L : Nat} (hL : 6 <= L) : ¬ ConjectureHolds L := by
  rintro ⟨D,M1,M2,hD,h1,h2,h⟩
  exact (Nat.not_lt_of_ge h) (literal_disproof hL D M1 M2 hD h1 h2)

theorem complete_counterexample {L : Nat} (hL : 6 <= L) :
    (verts L).Nodup ∧ (∀ x : V L, x ∈ verts L) ∧
    (∀ x : V L, (neighbors x).Nodup) ∧
    (∀ x : V L, ¬ Adj x x) ∧
    (∀ x y : V L, Adj x y ↔ Adj y x) ∧
    (∀ x y : V L, Reach Adj x y) ∧
    2 < (verts L).length ∧ ¬ ConjectureHolds L := by
  exact ⟨verts_nodup L, verts_complete, neighbors_nodup, simple_loopless,
    simple_symm, connected, order_gt_two L, original_false hL⟩

#print axioms core_min
#print axioms simple_loopless
#print axioms simple_symm
#print axioms verts_nodup
#print axioms neighbors_nodup
#print axioms connected
#print axioms mode_count
#print axioms domination_lower
#print axioms domination_attained
#print axioms nonmin_matching_upper
#print axioms nonmin_matching_attained
#print axioms n2_matching_upper
#print axioms n2_matching_attained
#print axioms literal_disproof
#print axioms original_false
#print axioms complete_counterexample
end Agent14.Witness395a
