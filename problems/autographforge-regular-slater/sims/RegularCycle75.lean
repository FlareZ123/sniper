import Std

namespace RegularCycle75

abbrev B := Fin 9
abbrev V := B × Fin 2

def baseAdj (a b : B) : Prop := (a.val+1)%9=b.val ∨ (b.val+1)%9=a.val
instance : DecidableRel baseAdj := fun a b => inferInstanceAs (Decidable ((a.val+1)%9=b.val ∨ (b.val+1)%9=a.val))
def closedBase (a b : B) : Prop := a=b ∨ baseAdj a b
instance : DecidableRel closedBase := fun a b => inferInstanceAs (Decidable (a=b ∨ baseAdj a b))
def two (a b : B) : Prop := ∃ c : B, closedBase a c ∧ closedBase c b
instance : DecidableRel two := fun a b => inferInstanceAs (Decidable (∃ c : B, closedBase a c ∧ closedBase c b))
def three (a b : B) : Prop := ∃ c d : B, closedBase a c ∧ closedBase c d ∧ closedBase d b
instance : DecidableRel three := fun a b => inferInstanceAs (Decidable (∃ c d : B, closedBase a c ∧ closedBase c d ∧ closedBase d b))
def four (a b : B) : Prop := ∃ c d e : B, closedBase a c ∧ closedBase c d ∧ closedBase d e ∧ closedBase e b
instance : DecidableRel four := fun a b => inferInstanceAs (Decidable (∃ c d e : B, closedBase a c ∧ closedBase c d ∧ closedBase d e ∧ closedBase e b))

def Adj (u v : V) : Prop := u ≠ v ∧ closedBase u.1 v.1
instance : DecidableRel Adj := fun u v => inferInstanceAs (Decidable (u ≠ v ∧ closedBase u.1 v.1))

def vertices : List V := (List.finRange 9).flatMap (fun a => (List.finRange 2).map (fun b => (a,b)))

theorem universe_mem (v : V) : v ∈ vertices := by
  rcases v with ⟨a,b⟩
  apply List.mem_flatMap.mpr
  exact ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩⟩

theorem universe_nodup : vertices.Nodup := by decide

theorem universe_size : vertices.length = 18 := by decide

theorem adj_symm (u v : V) (h : Adj u v) : Adj v u := by
  refine ⟨Ne.symm h.1,?_⟩
  rcases h.2 with he | he
  · exact Or.inl he.symm
  · exact Or.inr (Or.symm he)

theorem adj_irrefl (u : V) : ¬ Adj u u := fun h => h.1 rfl

def degree (v : V) : Nat := (vertices.filter (fun w => decide (Adj v w))).length

theorem degree5 (v : V) : degree v = 5 := by
  have h : ∀ a : B, ∀ b : Fin 2, degree (a,b)=5 := by decide
  exact h v.1 v.2

-- A graph-distance-at-most relation; each step is either an edge or a wait.
inductive Reach {W : Type} (adj : W → W → Prop) : Nat → W → W → Prop
| zero (u : W) : Reach adj 0 u u
| succ {r u v w} : Reach adj r u v → (v=w ∨ adj v w) → Reach adj (r+1) u w

def BurnsIn {W : Type} (adj : W → W → Prop) (k : Nat) : Prop :=
  ∃ ign : Fin k → W, ∀ v, ∃ i : Fin k, Reach adj i.val (ign i) v

theorem reach0 {W : Type} {adj : W → W → Prop} {u v : W} (h : Reach adj 0 u v) : u=v := by
  cases h
  rfl

theorem step_project {u v : V} (h : u=v ∨ Adj u v) : closedBase u.1 v.1 := by
  rcases h with h | h
  · exact Or.inl (congrArg Prod.fst h)
  · exact h.2

theorem reach1_project {u v : V} (h : Reach Adj 1 u v) : closedBase u.1 v.1 := by
  cases h with
  | succ h0 hs =>
    have he := reach0 h0
    subst_vars
    exact step_project hs

theorem reach2_project {u v : V} (h : Reach Adj 2 u v) : two u.1 v.1 := by
  cases h with
  | succ h1 hs => exact ⟨_,reach1_project h1,step_project hs⟩

theorem lift_step (u v : V) (h : closedBase u.1 v.1) : u=v ∨ Adj u v := by
  by_cases e : u=v
  · exact Or.inl e
  · exact Or.inr ⟨e,h⟩

theorem lift_two (u v : V) (h : two u.1 v.1) : Reach Adj 2 u v := by
  obtain ⟨a,ha,hb⟩ := h
  exact Reach.succ (Reach.succ (Reach.zero u) (lift_step u (a,0) ha)) (lift_step (a,0) v hb)

theorem lift_three (u v : V) (h : three u.1 v.1) : Reach Adj 3 u v := by
  obtain ⟨a,b,ha,hb,hc⟩ := h
  exact Reach.succ (lift_two u (b,0) ⟨a,ha,hb⟩) (lift_step (b,0) v hc)

theorem lift_four (u v : V) (h : four u.1 v.1) : Reach Adj 4 u v := by
  obtain ⟨a,b,c,ha,hb,hc,hd⟩ := h
  exact Reach.succ (lift_three u (c,0) ⟨a,b,ha,hb,hc⟩) (lift_step (c,0) v hd)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem base_missed : ∀ a b : B, ∃ c : B, ¬ two a c ∧ ¬ closedBase b c := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem base_cover : ∀ c : B, three 3 c ∨ two 8 c := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem base_connected : ∀ c : B, four 0 c := by decide

theorem connected (v : V) : Reach Adj 4 (0,0) v := lift_four _ _ (base_connected v.1)

theorem not_burn3 : ¬ BurnsIn Adj 3 := by
  rintro ⟨ign,h⟩
  obtain ⟨g,hg2,hg1⟩ := base_missed (ign 2).1 (ign 1).1
  let w : V := (g, if (ign 0).2=0 then 1 else 0)
  have hw : w ≠ ign 0 := by
    intro eq
    have e := congrArg Prod.snd eq
    change (if (ign 0).2=0 then (1 : Fin 2) else 0) = (ign 0).2 at e
    split at e
    next h0 => rw [h0] at e; contradiction
    next h0 => exact h0 e.symm
  obtain ⟨i,hi⟩ := h w
  have cases_i : i=0 ∨ i=1 ∨ i=2 := by
    have : ∀ j : Fin 3, j=0 ∨ j=1 ∨ j=2 := by decide
    exact this i
  rcases cases_i with rfl | rfl | rfl
  · exact hw (reach0 hi).symm
  · exact hg1 (reach1_project hi)
  · exact hg2 (reach2_project hi)

def ign4 (i : Fin 4) : V := if i=3 then (3,0) else (8,0)

theorem burn4 : BurnsIn Adj 4 := by
  refine ⟨ign4,?_⟩
  intro v
  rcases base_cover v.1 with h | h
  · refine ⟨3,?_⟩
    change Reach Adj 3 (ign4 3) v
    simpa [ign4] using lift_three (3,0) v h
  · refine ⟨2,?_⟩
    change Reach Adj 2 (ign4 2) v
    simpa [ign4] using lift_two (8,0) v h

theorem burns_mono {W : Type} {adj : W → W → Prop} (d : W) {k l : Nat} (hkl : k ≤ l)
    (h : BurnsIn adj k) : BurnsIn adj l := by
  obtain ⟨ign,hi⟩ := h
  refine ⟨fun i => if h : i.val < k then ign ⟨i.val,h⟩ else d,?_⟩
  intro v
  obtain ⟨i,hv⟩ := hi v
  refine ⟨⟨i.val, Nat.lt_of_lt_of_le i.isLt hkl⟩,?_⟩
  simp only [i.isLt, dite_true]
  exact hv

theorem exact_burning : BurnsIn Adj 4 ∧ ∀ k < 4, ¬ BurnsIn Adj k := by
  refine ⟨burn4,?_⟩
  intro k hk h
  exact not_burn3 (burns_mono (0,0) (by omega) h)

-- Slater threshold via a list of distinct vertices; on a finite simple graph,
-- choosing the largest degree sum is equivalent to existence of such a list.
def SlaterWitness (k : Nat) : Prop :=
  ∃ L : List V, L.Nodup ∧ L.length=k ∧ vertices.length ≤ (L.map (fun v => degree v+1)).sum

def SlaterExact (k : Nat) : Prop := SlaterWitness k ∧ ∀ j < k, ¬ SlaterWitness j

theorem sum_closed (L : List V) : (L.map (fun v => degree v+1)).sum=6*L.length := by
  induction L with
  | nil => simp
  | cons u L ih =>
    rw [List.map_cons,List.sum_cons,degree5,ih,List.length_cons]
    omega

theorem exact_slater : SlaterExact 3 := by
  constructor
  · refine ⟨[(0,0),(1,0),(2,0)],by decide,by decide,?_⟩
    rw [sum_closed,universe_size]
    decide
  · intro j hj h
    obtain ⟨L,_,hL,hs⟩ := h
    rw [universe_size,sum_closed,hL] at hs
    omega

-- Literal original: a nontrivial connected finite simple regular graph with
-- Slater number 3 and burning number 4, contradicting 2*b-4 <= s.
theorem original_counterexample : vertices.Nodup ∧ (∀ v : V, v ∈ vertices) ∧ vertices.length=18 ∧
    (∀ u v : V, Adj u v → Adj v u) ∧ (∀ v : V, ¬ Adj v v) ∧
    (∀ v : V, Reach Adj 4 (0,0) v) ∧ (∀ v : V, degree v=5) ∧
    SlaterExact 3 ∧ (BurnsIn Adj 4 ∧ ∀ k < 4, ¬ BurnsIn Adj k) ∧ 3 < 2*4-4 := by
  exact ⟨universe_nodup,universe_mem,universe_size,adj_symm,adj_irrefl,connected,degree5,
    exact_slater,exact_burning,by decide⟩

#print axioms universe_nodup
#print axioms degree5
#print axioms base_missed
#print axioms base_cover
#print axioms base_connected
#print axioms exact_burning
#print axioms exact_slater
#print axioms original_counterexample
end RegularCycle75
