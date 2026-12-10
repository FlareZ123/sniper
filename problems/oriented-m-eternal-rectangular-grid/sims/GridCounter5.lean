import RankedReturn5

namespace GridCounter5
open RankedReturn5
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxRecDepth 20000
set_option maxHeartbeats 0

-- A closed core tour proves strong connectivity. The following elementary
-- lemmas turn arbitrary directed walks into collision-free core shifts.
inductive ReachC {V : Type} (arc : V → V → Prop) (C : List V) : V → V → Prop
  | refl (a : V) (ha : a ∈ C) : ReachC arc C a a
  | step (a b c : V) (ha : a ∈ C) (hab : arc a b) (hbc : ReachC arc C b c) : ReachC arc C a c

theorem reach_trans {V : Type} {arc : V → V → Prop} {C : List V} {a b c : V}
    (h : ReachC arc C a b) (h' : ReachC arc C b c) : ReachC arc C a c := by
  induction h with
  | refl a ha => exact h'
  | step a b d ha hab hbd ih => exact ReachC.step a b c ha hab (ih h')

theorem path_reach_members {V : Type} (arc : V → V → Prop) (C : List V)
    (a : V) (L : List V) (b : V) (h : PathTo arc a L b)
    (hsub : ∀ v ∈ a::L, v ∈ C) (hb : b∈C) :
    ∀ x ∈ a::L, ReachC arc C a x ∧ ReachC arc C x b := by
  induction L generalizing a with
  | nil =>
    intro x hx
    have he : x=a := by simpa using hx
    subst x
    exact ⟨ReachC.refl a (hsub a (by simp)),ReachC.step a b b (hsub a (by simp)) h (ReachC.refl b hb)⟩
  | cons v L ih =>
    have ha := hsub a (by simp)
    have ht : ∀ x∈v::L, x∈C := fun x hx => hsub x (List.mem_cons_of_mem _ hx)
    have hi := ih v h.2 ht
    intro x hx
    rcases List.mem_cons.mp hx with he | hx
    · subst x
      exact ⟨ReachC.refl a ha,ReachC.step a v b ha h.1 (hi v (by simp)).2⟩
    · have hh := hi x hx
      exact ⟨ReachC.step a v x ha h.1 hh.1,hh.2⟩

theorem path_suffix {V : Type} (arc : V → V → Prop) (C : List V)
    (a : V) (L : List V) (u : V) (h : PathTo arc a L u)
    (hn : (a::L).Nodup) (hs : ∀ v∈a::L, v∈C) (x : V) (hx : x∈a::L) :
    ∃ R, (x::R).Nodup ∧ (∀ v∈x::R, v∈C) ∧ PathTo arc x R u := by
  induction L generalizing a with
  | nil =>
    have he : x=a := by simpa using hx
    subst x
    exact ⟨[],hn,hs,h⟩
  | cons b L ih =>
    rcases List.mem_cons.mp hx with he | hx
    · subst x; exact ⟨b::L,hn,hs,h⟩
    · exact ih b h.2 (List.nodup_cons.mp hn).2 (fun v hv => hs v (List.mem_cons_of_mem _ hv)) hx

theorem reach_to_simple {V : Type} (arc : V → V → Prop) (C : List V)
    (a q u : V) (h : ReachC arc C a q) (hq : arc q u) :
    ∃ L, (a::L).Nodup ∧ (∀ v∈a::L, v∈C) ∧ PathTo arc a L u := by
  classical
  induction h with
  | refl a ha =>
    refine ⟨[],by simp,?_,hq⟩
    intro v hv
    have he : v=a := by simpa using hv
    exact he.symm ▸ ha
  | step a b c ha hab hbc ih =>
    obtain ⟨L,hn,hs,hp⟩ := ih hq
    by_cases hmem : a∈b::L
    · exact path_suffix arc C b L u hp hn hs a hmem
    · refine ⟨b::L,List.nodup_cons.mpr ⟨hmem,hn⟩,?_,⟨hab,hp⟩⟩
      intro v hv
      rcases List.mem_cons.mp hv with he | hv
      · simpa [he] using ha
      · exact hs v hv

theorem tour_routes {V : Type} (arc : V → V → Prop) (h : V) (T : List V)
    (htour : PathTo arc h T h) (dom : V → V)
    (hdom : ∀ u, u∉h::T → dom u ∈ h::T ∧ arc (dom u) u) :
    ∀ a u, a∈h::T → u∉h::T → ∃ L, (a::L).Nodup ∧ (∀ v∈a::L, v∈h::T) ∧ PathTo arc a L u := by
  intro a u ha hu
  have hD := hdom u hu
  have hall := path_reach_members arc (h::T) h T h htour (by intro v hv; exact hv) (by simp)
  have hreach := reach_trans (hall a ha).2 (hall (dom u) hD.1).1
  exact reach_to_simple arc (h::T) a (dom u) u hreach hD.2

-- Literal 6 by 16 rectangular grid in row-major numbering.
abbrev V := Fin 96
def row (v : V) : Nat := v.val / 16
def col (v : V) : Nat := v.val % 16
def adjacent (u v : V) : Bool :=
  (row u == row v && ((col u+1 == col v) || (col v+1 == col u))) ||
  (col u == col v && ((row u+1 == row v) || (row v+1 == row u)))

def hub : V := 16
-- Directed perimeter of rows 1..4, including two short ears through the
-- outside rows. All 40 core vertices lie on this single directed cycle.
def tail : List V :=
  [17,18,19,20,21,22,23,7,8,24,25,26,27,28,29,30,31,47,63,
   79,78,77,76,75,74,73,72,88,87,71,70,69,68,67,66,65,64,48,32]
def core : List V := hub::tail

def rank (v : V) : Nat :=
  if row v = 1 ∨ row v = 4 then 0
  else if row v = 0 ∨ row v = 5 then
    if col v ≤ 7 then 7-col v else col v-8
  else min (col v) (15-col v)

def parent (v : V) : V :=
  if row v = 0 ∨ row v = 5 then
    if col v ≤ 7 then Fin.ofNat 96 (v.val+1) else Fin.ofNat 96 (v.val-1)
  else if col v ≤ 7 then Fin.ofNat 96 (v.val-1) else Fin.ofNat 96 (v.val+1)

def dom (v : V) : V :=
  if row v = 0 ∨ row v = 3 then Fin.ofNat 96 (v.val+16) else Fin.ofNat 96 (v.val-16)

def preferred (u v : V) : Bool :=
  (route hub tail hub).contains (u,v) ||
  (decide (0<rank u) && parent u == v) ||
  (decide (0<rank v) && dom v == u)

-- Orient all prescribed arcs as above. Any remaining grid edge is oriented
-- from its smaller endpoint to its larger endpoint. The tie-break rule
-- always gives a genuine orientation, even before the preference checks.
def arcB (u v : V) : Bool := adjacent u v &&
  (if preferred u v != preferred v u then preferred u v else decide (u.val < v.val))
def arc (u v : V) : Prop := arcB u v=true

def Orientation (a : V → V → Bool) : Prop :=
  ∀ u v, (a u v || a v u) = adjacent u v ∧ (a u v && a v u) = false

theorem adjacent_sym (u v : V) : adjacent u v = adjacent v u := by
  apply Bool.eq_iff_iff.mpr
  simp only [adjacent,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq]
  omega

theorem adjacent_irrefl (u : V) : adjacent u u = false := by
  have h1 : col u+1 ≠ col u := by omega
  have h2 : row u+1 ≠ row u := by omega
  simp [adjacent,h1,h2]

theorem grid_orientation : Orientation arcB := by
  intro u v
  have hsym := adjacent_sym u v
  by_cases he : u=v
  · subst v; simp [arcB,adjacent_irrefl]
  · have hv : u.val ≠ v.val := fun h => he (Fin.ext h)
    cases ha : adjacent u v with
    | false => simp [arcB,ha,←hsym]
    | true =>
      have hb : adjacent v u = true := hsym.symm.trans ha
      by_cases hl : u.val<v.val
      · have hg : ¬ v.val<u.val := by omega
        cases h1 : preferred u v <;> cases h2 : preferred v u <;> simp [arcB,ha,hb,h1,h2,hl,hg]
      · have hg : v.val<u.val := by omega
        cases h1 : preferred u v <;> cases h2 : preferred v u <;> simp [arcB,ha,hb,h1,h2,hl,hg]

theorem core_nodup : core.Nodup := by decide
theorem core_length : core.length=40 := by decide
theorem core_rank : ∀ v : V, v∈core ↔ rank v=0 := by decide
theorem rank_bound : ∀ v : V, rank v≤7 := by decide

theorem parent_check : ∀ v : V, 0<rank v → arc v (parent v) ∧ rank (parent v)+1=rank v := by
  unfold arc
  decide

theorem dom_check : ∀ v : V, v∉core → dom v ∈ core ∧ arc (dom v) v := by
  unfold arc
  decide

theorem tour_check : PathTo arc hub tail hub := by
  simp only [tail,hub,PathTo,arc]
  decide

-- There is one exterior guard at each rank on the upper-left return path.
def initial : List V := [0,1,2,3,4,5,6]
theorem initial_check : Exterior rank 7 initial := by
  refine ⟨by decide,by decide,?_,?_⟩
  · exact (by decide : ∀ v : V, v∈initial → 1≤rank v ∧ rank v≤7)
  · intro i hi
    have h : ∀ j : Fin 8, j.val ≤ pref rank initial j.val := by decide
    exact h ⟨i,by omega⟩

theorem grid_47_guards : Wins arc (fun _ => True) 47 := by
  have h := ranked_return arc core rank parent 7 core_nodup core_rank rank_bound parent_check
    (tour_routes arc hub tail tour_check dom dom_check) ⟨initial,initial_check⟩
  simpa [core_length] using h

theorem rectangular_half_counterexample :
    ∃ a : V → V → Bool, Orientation a ∧ Wins (fun u v => a u v=true) (fun _=>True) 47 ∧ 47 < (96+1)/2 :=
  ⟨arcB,grid_orientation,grid_47_guards,by decide⟩

#print axioms tour_routes
#print axioms grid_orientation
#print axioms parent_check
#print axioms dom_check
#print axioms tour_check
#print axioms rectangular_half_counterexample

end GridCounter5
