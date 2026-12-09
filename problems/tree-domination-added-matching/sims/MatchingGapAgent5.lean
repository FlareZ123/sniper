import Std

namespace MatchingGapAgent5

inductive V (k : Nat) where
  | d : Fin k → V k
  | x : Fin k → V k
  | y : Fin k → V k
  deriving DecidableEq, Repr

-- X has all edges except within prescribed two-element blocks.
def Adj {k : Nat} : V k → V k → Prop
  | .d i, .x j => i = j
  | .x i, .d j => i = j
  | .x i, .x j => i.val / 2 ≠ j.val / 2
  | .x _, .y _ => True
  | .y _, .x _ => True
  | .y i, .y j => i ≠ j
  | _, _ => False

theorem adj_symm {k : Nat} (v w : V k) : Adj v w ↔ Adj w v := by
  cases v <;> cases w <;> simp [Adj, eq_comm]

theorem adj_loopless {k : Nat} (v : V k) : ¬ Adj v v := by
  cases v <;> simp [Adj]

def PM {k : Nat} (q : V k → V k) : Prop :=
  (∀ v, q (q v) = v) ∧ (∀ v, q v ≠ v) ∧ (∀ v, ¬ Adj v (q v))

def yToD {k : Nat} (q : V k → V k) (i : Fin k) : Fin k :=
  match q (.y i) with
  | .d j => j
  | _ => i

theorem y_partner {k : Nat} {q : V k → V k} (h : PM q) (i : Fin k) :
    q (.y i) = .d (yToD q i) := by
  cases e : q (.y i) with
  | d j => simp [yToD, e]
  | x j => exact False.elim (h.2.2 (.y i) (by simp [e, Adj]))
  | y j =>
      have hn : j ≠ i := by
        intro hh
        exact h.2.1 (.y i) (by rw [e, hh])
      exact False.elim (h.2.2 (.y i) (by simp [e, Adj, Ne.symm hn]))

theorem yToD_injective {k : Nat} {q : V k → V k} (h : PM q) :
    Function.Injective (yToD q) := by
  intro i j e
  have hq : q (.y i) = q (.y j) := by rw [y_partner h i, y_partner h j, e]
  have he := congrArg q hq
  rw [h.1, h.1] at he
  exact V.y.inj he

-- List-only pigeonhole, with no Mathlib or finite-type axioms.
theorem nodup_map_inj {α β : Type} {f : α → β} (hf : Function.Injective f)
    {L : List α} (hL : L.Nodup) : (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.nodup_cons] at hL ⊢
    constructor
    · intro y hm he
      obtain ⟨b, hb, e⟩ := List.mem_map.mp hm
      have ee : a = b := hf (he.trans e.symm)
      exact hL.1 (ee.symm ▸ hb)
    · exact ih hL.2

theorem fin_surj {k : Nat} {f : Fin k → Fin k} (hf : Function.Injective f) :
    Function.Surjective f := by
  intro j
  classical
  by_cases hn : ∃ a, f a = j
  · exact hn
  · exfalso
    let L := (List.finRange k).map f
    have hnL : L.Nodup := nodup_map_inj hf (List.nodup_finRange k)
    have hsub : L ⊆ (List.finRange k).erase j := by
      intro a ha
      obtain ⟨i, _, e⟩ := List.mem_map.mp ha
      have hne : a ≠ j := by
        intro ee
        exact hn ⟨i, e.trans ee⟩
      exact (List.mem_erase_of_ne hne).2 (List.mem_finRange a)
    have hlen := hnL.length_le_of_subset hsub
    have hh : L.length = k := by simp [L]
    rw [hh, List.length_erase_of_mem (List.mem_finRange j), List.length_finRange] at hlen
    have hj := j.isLt
    omega

theorem d_partner {k : Nat} {q : V k → V k} (h : PM q) (j : Fin k) :
    ∃ i, q (.d j) = .y i := by
  obtain ⟨i, hi⟩ := fin_surj (yToD_injective h) j
  have e := y_partner h i
  rw [hi] at e
  exact ⟨i, by rw [← e, h.1]⟩

theorem x_not_d_partner {k : Nat} {q : V k → V k} (h : PM q) (i j : Fin k) :
    q (.x i) ≠ .d j := by
  intro e
  obtain ⟨a, ha⟩ := d_partner h j
  have e' := congrArg q e
  rw [h.1, ha] at e'
  cases e'

def Cover {k : Nat} (q : V k → V k) (v w : V k) : Prop :=
  v = w ∨ Adj v w ∨ q v = w

def DemandOf {k : Nat} (q : V k → V k) : V k → Fin k
  | .d i => i
  | .x i => i
  | .y i => yToD q i

theorem unique_demand {k : Nat} {q : V k → V k} (h : PM q)
    (v : V k) (j : Fin k) (hc : Cover q v (.d j)) : DemandOf q v = j := by
  cases v with
  | d i =>
    rcases hc with e | e | e
    · exact V.d.inj e
    · simp [Adj] at e
    · obtain ⟨a, ha⟩ := d_partner h i
      rw [ha] at e
      cases e
  | x i =>
    rcases hc with e | e | e
    · cases e
    · exact e
    · exact False.elim (x_not_d_partner h i j e)
  | y i =>
    rcases hc with e | e | e
    · cases e
    · simp [Adj] at e
    · rw [y_partner h i] at e
      exact V.d.inj e

theorem domination_lower {k : Nat} {q : V k → V k} (h : PM q)
    (L : List (V k)) (hdom : ∀ w, ∃ v ∈ L, Cover q v w) : k ≤ L.length := by
  have hsub : List.finRange k ⊆ L.map (DemandOf q) := by
    intro j _
    obtain ⟨v, hv, hc⟩ := hdom (.d j)
    exact List.mem_map.mpr ⟨v, hv, unique_demand h v j hc⟩
  have := (List.nodup_finRange k).length_le_of_subset hsub
  simpa using this

-- A genuine complementary perfect matching for even k.
def mateIdx {s : Nat} (i : Fin (2*s)) : Fin (2*s) :=
  if h : i.val % 2 = 0 then ⟨i.val+1, by omega⟩
  else ⟨i.val-1, by omega⟩

theorem mateIdx_ne {s : Nat} (i : Fin (2*s)) : mateIdx i ≠ i := by
  intro e
  have ev := congrArg Fin.val e
  unfold mateIdx at ev
  split at ev <;> simp at ev <;> omega

theorem mateIdx_div {s : Nat} (i : Fin (2*s)) : (mateIdx i).val / 2 = i.val / 2 := by
  unfold mateIdx
  split <;> simp <;> omega

theorem mateIdx_inv {s : Nat} (i : Fin (2*s)) : mateIdx (mateIdx i) = i := by
  apply Fin.ext
  by_cases h : i.val % 2 = 0
  · have e : (mateIdx i).val = i.val+1 := by simp [mateIdx,h]
    have h' : (mateIdx i).val % 2 ≠ 0 := by omega
    rw [mateIdx, dite_eq_right h']
    simp only [e]
    omega
  · have e : (mateIdx i).val = i.val-1 := by simp [mateIdx,h]
    have h' : (mateIdx i).val % 2 = 0 := by omega
    rw [mateIdx, dite_eq_left h']
    simp only [e]
    omega

def q0 {s : Nat} : V (2*s) → V (2*s)
  | .d i => .y i
  | .y i => .d i
  | .x i => .x (mateIdx i)

theorem q0_pm (s : Nat) : PM (@q0 s) := by
  refine ⟨?_, ?_, ?_⟩
  · intro v; cases v <;> simp [q0, mateIdx_inv]
  · intro v; cases v <;> simp [q0, mateIdx_ne]
  · intro v; cases v <;> simp [q0, Adj, mateIdx_div]

-- All X vertices dominate the graph, independently of the chosen matching.
def allX (k : Nat) : List (V k) := (List.finRange k).map V.x

theorem allX_dominates {k : Nat} (q : V k → V k) :
    ∀ w, ∃ v ∈ allX k, Cover q v w := by
  intro w
  cases w with
  | d i => exact ⟨.x i, List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inr (Or.inl rfl)⟩
  | x i => exact ⟨.x i, List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inl rfl⟩
  | y i => exact ⟨.x i, List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inr (Or.inl trivial)⟩

-- A feasible partial cover is represented by a list L and a list U of at most
-- its length, covering every vertex not G-covered by L. Duplicates do not
-- weaken the lower bound (actual sets are represented by nodup lists).
def PartialCover {k : Nat} (L U : List (V k)) : Prop :=
  U.length ≤ L.length ∧ ∀ w, w ∈ U ∨ ∃ v ∈ L, v = w ∨ Adj v w

theorem partial_lower {s : Nat} {L U : List (V (2*s))} (h : PartialCover L U) :
    s ≤ L.length := by
  have hdom : ∀ w, ∃ v ∈ L ++ U, Cover (@q0 s) v w := by
    intro w
    rcases h.2 w with hw | ⟨v, hv, hcov⟩
    · exact ⟨w, List.mem_append.mpr (Or.inr hw), Or.inl rfl⟩
    · exact ⟨v, List.mem_append.mpr (Or.inl hv), hcov.elim Or.inl (fun ha => Or.inr (Or.inl ha))⟩
  have hh := domination_lower (q0_pm s) (L ++ U) hdom
  rw [List.length_append] at hh
  have hu := h.1
  omega

def evIdx {s : Nat} (i : Fin s) : Fin (2*s) := ⟨2*i.val, by omega⟩
def oddIdx {s : Nat} (i : Fin s) : Fin (2*s) := ⟨2*i.val+1, by omega⟩
def selectedX (s : Nat) : List (V (2*s)) := (List.finRange s).map (fun i => V.x (evIdx i))
def omittedD (s : Nat) : List (V (2*s)) := (List.finRange s).map (fun i => V.d (oddIdx i))

theorem selectedX_length (s : Nat) : (selectedX s).length = s := by simp [selectedX]
theorem omittedD_length (s : Nat) : (omittedD s).length = s := by simp [omittedD]

theorem partial_witness {s : Nat} (hs : s ≥ 2) : PartialCover (selectedX s) (omittedD s) := by
  refine ⟨by simp [selectedX, omittedD], ?_⟩
  intro w
  cases w with
  | d j =>
    let i : Fin s := ⟨j.val/2, by omega⟩
    by_cases hj : j.val % 2 = 0
    · have he : evIdx i = j := Fin.ext (by simp [evIdx, i]; omega)
      exact Or.inr ⟨.x (evIdx i), List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inr he⟩
    · have he : oddIdx i = j := Fin.ext (by simp [oddIdx, i]; omega)
      exact Or.inl (List.mem_map.mpr ⟨i,List.mem_finRange i,by rw [he]⟩)
  | x j =>
    let i : Fin s := if j.val/2=0 then ⟨1,by omega⟩ else ⟨0,by omega⟩
    have he : (evIdx i).val/2 ≠ j.val/2 := by
      simp only [evIdx, Nat.mul_div_cancel_left _ (by decide : 0 < 2), i]
      split <;> simp_all <;> omega
    exact Or.inr ⟨.x (evIdx i), List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inr he⟩
  | y j =>
    let i : Fin s := ⟨0,by omega⟩
    exact Or.inr ⟨.x (evIdx i), List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩, Or.inr trivial⟩

-- Exhaustive, duplicate-free list of all 3k vertices.
def vertices (k : Nat) : List (V k) :=
  (List.finRange k).map V.d ++ ((List.finRange k).map V.x ++ (List.finRange k).map V.y)

theorem vertices_length (k : Nat) : (vertices k).length = 3*k := by
  simp [vertices]; omega

theorem vertices_complete {k : Nat} (v : V k) : v ∈ vertices k := by
  cases v <;> simp [vertices, List.mem_finRange]

theorem vertices_nodup (k : Nat) : (vertices k).Nodup := by
  unfold vertices
  have hd : Function.Injective (@V.d k) := fun _ _ e => V.d.inj e
  have hx : Function.Injective (@V.x k) := fun _ _ e => V.x.inj e
  have hy : Function.Injective (@V.y k) := fun _ _ e => V.y.inj e
  rw [List.nodup_append, List.nodup_append]
  refine ⟨nodup_map_inj hd (List.nodup_finRange k),
    ⟨nodup_map_inj hx (List.nodup_finRange k), nodup_map_inj hy (List.nodup_finRange k), ?_⟩, ?_⟩
  · intro a ha b hb e
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hb
    cases e
  · intro a ha b hb e
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha
    rcases List.mem_append.mp hb with hh | hh
    · obtain ⟨j, _, rfl⟩ := List.mem_map.mp hh
      cases e
    · obtain ⟨j, _, rfl⟩ := List.mem_map.mp hh
      cases e

-- Reachability is generated by actual graph edges.
inductive Reach {k : Nat} : V k → V k → Prop where
  | refl (v) : Reach v v
  | edge {v w} : Adj v w → Reach v w
  | trans {v w z} : Reach v w → Reach w z → Reach v z

theorem reach_symm {k : Nat} {v w : V k} (h : Reach v w) : Reach w v := by
  induction h with
  | refl v => exact .refl v
  | edge e => exact .edge ((adj_symm _ _).1 e)
  | trans _ _ h1 h2 => exact .trans h2 h1

theorem connected {k : Nat} (hk : k > 0) : ∀ v w : V k, Reach v w := by
  let j : Fin k := ⟨0,hk⟩
  have hub : ∀ v : V k, Reach v (.y j) := by
    intro v
    cases v with
    | d i => exact .trans (.edge (v := .d i) (w := .x i) rfl) (.edge trivial)
    | x i => exact .edge trivial
    | y i =>
      by_cases h : i = j
      · rw [h]; exact .refl _
      · exact .edge h
  intro v w
  exact .trans (hub v) (reach_symm (hub w))

-- Whole witness theorem: a connected order-6s graph with a complementary
-- perfect matching, optimal domination 2s and partial threshold s.
theorem exact_connected_gap (s : Nat) (hs : s ≥ 2) :
    (vertices (2*s)).Nodup ∧ (vertices (2*s)).length = 6*s ∧
    (∀ v : V (2*s), v ∈ vertices (2*s)) ∧
    (∀ v w : V (2*s), Reach v w) ∧
    PM (@q0 s) ∧
    (∀ q : V (2*s) → V (2*s), PM q → ∀ L : List (V (2*s)),
        (∀ w, ∃ v ∈ L, Cover q v w) → 2*s ≤ L.length) ∧
    ((allX (2*s)).length = 2*s ∧ ∀ q : V (2*s) → V (2*s),
       ∀ w, ∃ v ∈ allX (2*s), Cover q v w) ∧
    (∀ L U : List (V (2*s)), PartialCover L U → s ≤ L.length) ∧
    ((selectedX s).length = s ∧ PartialCover (selectedX s) (omittedD s)) := by
  refine ⟨vertices_nodup _, ?_, vertices_complete, connected (by omega), q0_pm s,
    fun _ h _ hd => domination_lower h _ hd, ⟨by simp [allX], allX_dominates⟩,
    fun _ _ h => partial_lower h, selectedX_length s, partial_witness hs⟩
  rw [vertices_length]; omega

-- Arithmetic core for the unrestricted maximum additive gap.
theorem additive_gap_bound (r l m : Nat) (hr : r > 0) (hlm : l ≤ m)
    (hm : m ≤ r) (htwo : m ≤ 2*l) (heq : m = r → r+1 ≤ 2*l) :
    m-l ≤ (r-1)/2 := by
  by_cases h : m = r
  · have := heq h
    omega
  · omega

theorem additive_gap_equality (r : Nat) (hr : r > 0) :
    r-(r+2)/2 = (r-1)/2 := by omega

end MatchingGapAgent5

#print axioms MatchingGapAgent5.domination_lower
#print axioms MatchingGapAgent5.q0_pm
#print axioms MatchingGapAgent5.partial_lower
#print axioms MatchingGapAgent5.partial_witness

#print axioms MatchingGapAgent5.exact_connected_gap
#print axioms MatchingGapAgent5.additive_gap_bound
#print axioms MatchingGapAgent5.additive_gap_equality
