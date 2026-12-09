import Std

/- A literal, finite ZTD graph certificate. All decisions below are kernel `decide`.
   No assumption about a greedy elimination order enters the negative certificate. -/
namespace ZTD54

abbrev White (n : Nat) := Fin n → Bool
abbrev Adj (n : Nat) := Fin n → Fin n → Bool

def erase {n : Nat} (W : White n) (v : Fin n) : White n :=
  fun x => W x && decide (x ≠ v)

def Legal {n : Nat} (A : Adj n) (W : White n) (a b : Fin n) : Prop :=
  W b = true ∧
  ((A a b = true ∧ ∀ c : Fin n, W c = true → A a c = true → c = b) ∨
   (a = b ∧ ∀ c : Fin n, W c = true → A a c = false))

instance {n : Nat} (A : Adj n) (W : White n) (a b : Fin n) :
    Decidable (Legal A W a b) := by unfold Legal; infer_instance

inductive Clear {n : Nat} (A : Adj n) : White n → Prop
  | done {W} : (∀ x, W x = false) → Clear A W
  | step {W a b} : Legal A W a b → Clear A (erase W b) → Clear A W

def Fort {n : Nat} (A : Adj n) (F : White n) : Prop :=
  (∃ x, F x = true) ∧
  (∀ a b : Fin n, F b = true → A a b = true →
       ∃ c : Fin n, F c = true ∧ A a c = true ∧ c ≠ b) ∧
  (∀ a : Fin n, F a = true → ∃ b : Fin n, F b = true ∧ A a b = true)

instance {n : Nat} (A : Adj n) (F : White n) : Decidable (Fort A F) := by
  unfold Fort; infer_instance

def Sub {n : Nat} (F W : White n) : Prop := ∀ v, F v = true → W v = true
instance {n : Nat} (F W : White n) : Decidable (Sub F W) := by
  unfold Sub; infer_instance

-- A stalled fort cannot lose a vertex under any legal Z/T/D event.
theorem fort_step {n : Nat} {A : Adj n} {F W : White n} {a b : Fin n}
    (hf : Fort A F) (hs : Sub F W) (h : Legal A W a b) : Sub F (erase W b) := by
  intro v hv
  have hne : v ≠ b := by
    intro eq
    subst v
    rcases h.2 with hz | hd
    · obtain ⟨c, hc, hac, hcb⟩ := hf.2.1 a b hv hz.1
      exact hcb (hz.2 c (hs c hc) hac)
    · have ha : F a = true := hd.1 ▸ hv
      obtain ⟨c, hc, hac⟩ := hf.2.2 a ha
      have := hd.2 c (hs c hc)
      simp [hac] at this
  simp [erase, hs v hv, hne]

theorem fort_blocks {n : Nat} {A : Adj n} {F W : White n}
    (hf : Fort A F) (hs : Sub F W) : ¬ Clear A W := by
  intro h
  induction h with
  | done hempty =>
      obtain ⟨v, hv⟩ := hf.1
      have he := hempty v
      simp [hs v hv] at he
  | step hlegal _ ih => exact ih (fort_step hf hs hlegal)

-- A checked chronology is an existential witness, not a prescribed update rule.
def checkSchedule {n : Nat} (A : Adj n) (W : White n) : List (Fin n × Fin n) → Bool
  | [] => decide (∀ v, W v = false)
  | (a,b) :: es => decide (Legal A W a b) && checkSchedule A (erase W b) es

theorem check_sound {n : Nat} (A : Adj n) (W : White n) (es : List (Fin n × Fin n)) :
    checkSchedule A W es = true → Clear A W := by
  induction es generalizing W with
  | nil => intro h; exact Clear.done (of_decide_eq_true h)
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    intro h
    simp only [checkSchedule, Bool.and_eq_true, decide_eq_true_eq] at h
    exact Clear.step h.1 (ih (erase W b) h.2)

-- Ordinary induced-subgraph connectivity, with paths contained in the whites.
inductive Reach {n : Nat} (A : Adj n) (W : White n) (u : Fin n) : Fin n → Prop
  | refl : W u = true → Reach A W u u
  | step {v w} : Reach A W u v → A v w = true → W w = true → Reach A W u w

def Connected {n : Nat} (A : Adj n) (W : White n) : Prop :=
  (∃ v, W v = true) ∧ ∀ u v, W u = true → W v = true → Reach A W u v

theorem Reach.end_white {n : Nat} {A : Adj n} {W : White n} {u v : Fin n}
    (h : Reach A W u v) : W v = true := by cases h <;> assumption

theorem Reach.trans {n : Nat} {A : Adj n} {W : White n} {u v w : Fin n}
    (h : Reach A W u v) (k : Reach A W v w) : Reach A W u w := by
  induction k with
  | refl _ => exact h
  | step _ he hw ih => exact Reach.step ih he hw

theorem Reach.symm {n : Nat} {A : Adj n} {W : White n} {u v : Fin n}
    (sym : ∀ a b, A a b = A b a) (h : Reach A W u v) : Reach A W v u := by
  induction h with
  | refl hu => exact Reach.refl hu
  | step h he hw ih =>
    exact Reach.trans (Reach.step (Reach.refl hw) (sym _ _ ▸ he) h.end_white) ih

theorem reach_side {n : Nat} {A : Adj n} {W : White n} {u v : Fin n}
    (side : Fin n → Bool)
    (closed : ∀ a b, W a = true → W b = true → A a b = true → side a = side b)
    (h : Reach A W u v) : side u = side v := by
  induction h with
  | refl _ => rfl
  | step h he hw ih => exact ih.trans (closed _ _ h.end_white hw he)

def pathCheck {n : Nat} (A : Adj n) (W : White n) (u v : Fin n) : List (Fin n) → Bool
  | [] => decide (u = v)
  | x :: xs => A u x && W x && pathCheck A W x v xs

theorem path_sound {n : Nat} {A : Adj n} {W : White n} {u v : Fin n}
    (p : List (Fin n)) (hu : W u = true) (h : pathCheck A W u v p = true) :
    Reach A W u v := by
  induction p generalizing u with
  | nil =>
    have he : u = v := of_decide_eq_true h
    subst v
    exact Reach.refl hu
  | cons x xs ih =>
    simp only [pathCheck, Bool.and_eq_true] at h
    exact Reach.trans (Reach.step (Reach.refl hu) h.1.1 h.1.2) (ih h.1.2 h.2)

def except {n : Nat} (S : List (Fin n)) : White n := fun x => !S.contains x

-- Two target vertices 0,1; witness 2; pendant locks 3..8 and 9..14.
abbrev V := Fin 15

def edges : List (V × V) :=
  [(0,1),(0,2),(1,2),
   (3,4),(3,7),(3,8),(4,5),(4,8),(5,6),(5,8),(6,7),(0,7),
   (9,10),(9,13),(9,14),(10,11),(10,14),(11,12),(11,14),(12,13),(1,13)]

def graph : Adj 15 := fun u v => edges.contains (u,v) || edges.contains (v,u)

theorem graph_simple : (∀ x : V, graph x x = false) ∧ (∀ x y, graph x y = graph y x) := by decide

-- Exact stalled set in the zero-seed case, and explicit residual forts for every
-- singleton other than the two target vertices. Values 5,7 and 11,13 are the
-- only seeds needing the additional two omitted vertices.
def obstruction (s : V) : White 15 :=
  except (if s = 5 then [5,6,7] else if s = 7 then [5,6,7]
          else if s = 11 then [11,12,13] else if s = 13 then [11,12,13]
          else [s])

theorem all_fort : Fort graph (except []) := by decide

theorem singleton_forts : ∀ s : V, s ≠ 0 → s ≠ 1 →
    Fort graph (obstruction s) ∧ Sub (obstruction s) (except [s]) := by decide

theorem no_zero : ¬ Clear graph (except []) := fort_blocks all_fort (by intro v h; exact h)

theorem single_fail (s : V) (h0 : s ≠ 0) (h1 : s ≠ 1) : ¬ Clear graph (except [s]) :=
  fort_blocks (singleton_forts s h0 h1).1 (singleton_forts s h0 h1).2

def singleSchedule : List (V × V) :=
  [(2,1),(2,2),(0,7),(1,13),(6,5),(6,6),(7,3),(4,8),(3,4),
   (12,11),(12,12),(13,9),(10,14),(9,10)]

theorem single_success : Clear graph (except [0]) :=
  check_sound graph _ singleSchedule (by decide)

-- No path crosses a deleted target's pendant bridge.
def side0 (v : V) : Bool := decide (3 ≤ v.val ∧ v.val ≤ 8)
def side1 (v : V) : Bool := decide (9 ≤ v.val)

theorem cut0 : ¬ Connected graph (except [0]) := by
  intro h
  have hc : ∀ a b : V, except [0] a = true → except [0] b = true →
      graph a b = true → side0 a = side0 b := by decide
  have hr := h.2 3 1 (by decide) (by decide)
  have he := reach_side side0 hc hr
  exact (by decide : side0 3 ≠ side0 1) he

theorem cut1 : ¬ Connected graph (except [1]) := by
  intro h
  have hc : ∀ a b : V, except [1] a = true → except [1] b = true →
      graph a b = true → side1 a = side1 b := by decide
  have hr := h.2 9 0 (by decide) (by decide)
  have he := reach_side side1 hc hr
  exact (by decide : side1 9 ≠ side1 0) he

theorem single_not_connected (s : V) (h : Clear graph (except [s])) :
    ¬ Connected graph (except [s]) := by
  by_cases h0 : s = 0
  · subst s; exact cut0
  by_cases h1 : s = 1
  · subst s; exact cut1
  exact False.elim (single_fail s h0 h1 h)

-- Seed local vertices 0,1 in the first lock (global 3,4). The remaining
-- first-lock vertices are connected to the port; the core stays entirely white.
def doubleSchedule : List (V × V) :=
  [(8,5),(4,8),(3,7),(5,6),(7,0),(2,1),(2,2),(1,13),
   (12,11),(12,12),(13,9),(10,14),(9,10)]

theorem double_success : Clear graph (except [3,4]) :=
  check_sound graph _ doubleSchedule (by decide)

def paths (v : V) : List V :=
  match v.val with
  | 0 => [] | 1 => [1] | 2 => [2]
  | 5 => [7,6,5] | 6 => [7,6] | 7 => [7] | 8 => [7,6,5,8]
  | 9 => [1,13,9] | 10 => [1,13,9,10] | 11 => [1,13,12,11]
  | 12 => [1,13,12] | 13 => [1,13] | 14 => [1,13,9,14]
  | _ => []

theorem double_paths : ∀ v : V, except [3,4] v = true →
    pathCheck graph (except [3,4]) 0 v (paths v) = true := by decide

theorem double_connected : Connected graph (except [3,4]) := by
  refine ⟨⟨0, by decide⟩, ?_⟩
  intro u v hu hv
  have ru := path_sound (paths u) (by decide : except [3,4] 0 = true) (double_paths u hu)
  have rv := path_sound (paths v) (by decide : except [3,4] 0 = true) (double_paths v hv)
  exact Reach.trans (ru.symm graph_simple.2) rv

def allPaths (v : V) : List V :=
  if v = 3 then [7,3] else if v = 4 then [7,3,4] else paths v

theorem all_paths : ∀ v : V, pathCheck graph (except []) 0 v (allPaths v) = true := by decide

theorem graph_connected : Connected graph (except []) := by
  refine ⟨⟨0, by decide⟩, ?_⟩
  intro u v hu hv
  have ru := path_sound (allPaths u) (by decide : except [] 0 = true) (all_paths u)
  have rv := path_sound (allPaths v) (by decide : except [] 0 = true) (all_paths v)
  exact Reach.trans (ru.symm graph_simple.2) rv

-- List representations of finite seed sets suffice; repeats do not help.
-- These are exact minimization statements, not only a particular failed trace.
theorem unrestricted_optimum :
    (∃ S : List V, S.length = 1 ∧ Clear graph (except S)) ∧
    (∀ S : List V, Clear graph (except S) → 1 ≤ S.length) := by
  refine ⟨⟨[0], rfl, single_success⟩, ?_⟩
  intro S h
  cases S with
  | nil => exact False.elim (no_zero h)
  | cons s S => simp

theorem connected_optimum :
    (∃ S : List V, S.length = 2 ∧ Clear graph (except S) ∧ Connected graph (except S)) ∧
    (∀ S : List V, Clear graph (except S) → Connected graph (except S) → 2 ≤ S.length) := by
  refine ⟨⟨[3,4], rfl, double_success, double_connected⟩, ?_⟩
  intro S h hc
  cases S with
  | nil => exact False.elim (no_zero h)
  | cons s S =>
    cases S with
    | nil => exact False.elim (single_not_connected s h hc)
    | cons t S => simp

#print axioms fort_blocks
#print axioms graph_connected
#print axioms unrestricted_optimum
#print axioms connected_optimum
end ZTD54
