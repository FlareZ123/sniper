import Std

namespace ForcedPuncture2
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

-- Labels s,t,a,b; targets q1,q2,d0,d1,l,c.
-- c is in the label's original bipartition class and is incidence-isolated.
def nbrs : Fin 4 → List (Fin 6)
  | 0 => [0,1,3]
  | 1 => [0,1]
  | 2 => [2,3,4]
  | 3 => [2,3]

def allowed (s : Fin 4) (h : Fin 6) : Bool := (nbrs s).contains h

def cap (h : Fin 6) : Nat := if h = 2 ∨ h = 5 then 1 else 2

def inside (m : Fin 16) (s : Fin 4) : Bool := m.val.testBit s.val

def deg (m : Fin 16) (h : Fin 6) : Nat :=
  ((List.finRange 4).filter (fun s => inside m s && allowed s h)).length

def card (m : Fin 16) : Nat := ((List.finRange 4).filter (inside m)).length

def rank (m : Fin 16) : Nat := ((List.finRange 6).map (fun h => min (cap h) (deg m h))).sum

def tight (m : Fin 16) : Bool := decide (rank m = 2 * card m)

-- All exact-demand selections, enumerating each label's pair directly.
def pairs (s : Fin 4) : List (Fin 6 × Fin 6) :=
  (nbrs s).flatMap (fun x => ((nbrs s).filter (fun y => x < y)).map (fun y => (x,y)))

def allChoices : List (List (Fin 6 × Fin 6)) :=
  (pairs 0).flatMap (fun p => (pairs 1).flatMap (fun q =>
    (pairs 2).flatMap (fun r => (pairs 3).map (fun u => [p,q,r,u]))))

def load (J : List (Fin 6 × Fin 6)) (h : Fin 6) : Nat :=
  (J.filter (fun p => p.1 = h ∨ p.2 = h)).length

def feasible (J : List (Fin 6 × Fin 6)) : Bool :=
  (List.finRange 6).all (fun h => load J h ≤ cap h)

def selections := allChoices.filter feasible

def chosen (J : List (Fin 6 × Fin 6)) (s : Fin 4) (h : Fin 6) : Bool :=
  match J[s.val]? with
  | none => false
  | some (x,y) => decide (x = h ∨ y = h)

def forced (s : Fin 4) (h : Fin 6) : Bool := selections.all (fun J => chosen J s h)

def carrier (s : Fin 4) (t : Fin 4) : Bool :=
  ((List.finRange 16).filter (fun m => tight m && inside m s)).all (fun m => inside m t)

theorem hall_all : ∀ m : Fin 16, 2 * card m ≤ rank m := by decide

theorem pairs_exact : ∀ s : Fin 4, ∀ x y : Fin 6,
    (x,y) ∈ pairs s ↔ allowed s x = true ∧ allowed s y = true ∧ x < y := by decide

theorem choice_complete (p q r u : Fin 6 × Fin 6)
    (hp : p ∈ pairs 0) (hq : q ∈ pairs 1) (hr : r ∈ pairs 2) (hu : u ∈ pairs 3) :
    [p,q,r,u] ∈ allChoices := by
  unfold allChoices
  exact List.mem_flatMap.mpr ⟨p,hp,List.mem_flatMap.mpr ⟨q,hq,
    List.mem_flatMap.mpr ⟨r,hr,List.mem_map.mpr ⟨u,hu,rfl⟩⟩⟩⟩

theorem all_selections : selections = [[(0,1),(0,1),(3,4),(2,3)]] := by decide

theorem forced_cycle : forced 0 0 = true ∧ forced 0 1 = true ∧
    forced 1 0 = true ∧ forced 1 1 = true := by decide

theorem exact_carrier : ∀ t : Fin 4, carrier 0 t = (t != 1) := by decide

theorem puncture_tight : tight 12 = true := by decide

theorem only_extra_cap_two : (nbrs 0).filter (fun h => h != 0 && h != 1) = [3] ∧ cap 3 = 2 := by decide

-- Literal full graph, with S=0..3, H=4..9.
-- H is the star with center 9 and leaves 4..8.
def inc (u v : Fin 10) : Bool :=
  if hu : u.val < 4 then
    if hv : 4 ≤ v.val ∧ v.val < 10 then
      allowed ⟨u.val,hu⟩ ⟨v.val-4,by omega⟩
    else false
  else false

def star (u v : Fin 10) : Bool := decide (u = 9 ∧ 4 ≤ v.val ∧ v.val < 9)

def edge (u v : Fin 10) : Bool := inc u v || inc v u || star u v || star v u

def punctureGraph (u : Fin 10) : Bool := decide (u.val ≥ 2)

def forestSide (u : Fin 10) : Bool := decide (u.val ≥ 4)

def side (u : Fin 10) : Bool := decide (u.val < 4 ∨ u = 9)

def consecutive : List (Fin 10) → Bool
  | [] => true
  | [_] => true
  | x :: y :: xs => edge x y && consecutive (y :: xs)

def isCycle (p : List (Fin 10)) : Prop :=
  p.Nodup ∧ 3 ≤ p.length ∧ consecutive p = true ∧
  (match p.head?, p.getLast? with
   | some x, some y => edge y x = true
   | _, _ => False)

def witnesses : List (List (Fin 10)) :=
  [[2,6,9,8], [3,6,9,7], [2,6,3,7], [2,7,9,8]]

theorem bipartite_graph : ∀ u v : Fin 10, edge u v = true → side u != side v := by decide

theorem fixed_edge : edge 6 9 = true := by decide

theorem star_literal : ∀ u v : Fin 10, forestSide u = true → forestSide v = true →
  edge u v = (star u v || star v u) := by decide

theorem witness_cycles : ∀ p ∈ witnesses, isCycle p ∧ (∀ v ∈ p, punctureGraph v = true) := by
  intro p hp
  simp only [witnesses, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with h|h|h|h <;> subst p <;> constructor
  all_goals first
    | (refine ⟨by decide, by decide, by decide, ?_⟩; rfl)
    | decide

theorem no_single_vertex_hits_witnesses : ∀ v : Fin 10, ∃ p ∈ witnesses,
    v ∉ p := by decide

-- For any feedback vertex set (defined by hitting all literal simple cycles)
-- in the punctured induced graph, every candidate of size <=1 is refuted.
def HitsCycles (D : List (Fin 10)) : Prop :=
  ∀ p : List (Fin 10), isCycle p → (∀ v ∈ p, punctureGraph v = true) →
    ∃ v, v ∈ p ∧ v ∈ D

theorem puncture_fvs_lower (D : List (Fin 10)) (h : HitsCycles D) : 2 ≤ D.length := by
  cases D with
  | nil =>
    have hp : ([2,6,9,8] : List (Fin 10)) ∈ witnesses := by decide
    obtain ⟨hc,hm⟩ := witness_cycles _ hp
    obtain ⟨v,_,hv⟩ := h _ hc hm
    simp at hv
  | cons v ds =>
    cases ds with
    | nil =>
      obtain ⟨p,hp,hn⟩ := no_single_vertex_hits_witnesses v
      obtain ⟨hc,hm⟩ := witness_cycles _ hp
      obtain ⟨w,hw,hv⟩ := h p hc hm
      have he : w = v := by simpa using hv
      exact False.elim (hn (he ▸ hw))
    | cons w ds => simp

-- A star cannot contain a literal simple cycle. This also proves the upper
-- bound for the puncture, by deleting the two surviving labels.
theorem star_two_step : ∀ x y z : Fin 10, forestSide x = true → forestSide y = true →
    forestSide z = true → edge x y = true → edge y z = true → x ≠ z → y = 9 := by decide

theorem star_no_triangle : ∀ x y z : Fin 10, forestSide x = true → forestSide y = true →
    forestSide z = true → edge x y = true → edge y z = true → edge z x = false := by decide

theorem forest_no_cycle (p : List (Fin 10)) (h : isCycle p)
    (hf : ∀ v ∈ p, forestSide v = true) : False := by
  rcases p with _ | ⟨x, p⟩
  · simp [isCycle] at h
  rcases p with _ | ⟨y, p⟩
  · simp [isCycle] at h
  rcases p with _ | ⟨z, p⟩
  · simp [isCycle] at h
  rcases h with ⟨hn,hlen,hcons,hclose⟩
  have hxz : x ≠ z := fun he => (List.nodup_cons.mp hn).1 (by simp [he])
  have hxy : edge x y = true := by simpa [consecutive] using (Bool.and_eq_true_iff.mp hcons).1
  have hyz : edge y z = true := by simpa [consecutive] using (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp hcons).2).1
  have hy : y = 9 := star_two_step x y z (hf x (by simp)) (hf y (by simp))
    (hf z (by simp)) hxy hyz hxz
  cases p with
  | nil =>
    have hzx : edge z x = true := hclose
    have no := star_no_triangle x y z (hf x (by simp)) (hf y (by simp)) (hf z (by simp)) hxy hyz
    simp [no] at hzx
  | cons w ws =>
    have hyw : y ≠ w := fun he => (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1 (by simp [he])
    have hzw : edge z w = true := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp hcons).2).2).1
    have hz : z = 9 := star_two_step y z w (hf y (by simp)) (hf z (by simp))
      (hf w (by simp)) hyz hzw hyw
    exact (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1 (by simp [hy,hz])

theorem puncture_membership : ∀ v : Fin 10, punctureGraph v = true → v ≠ 2 → v ≠ 3 →
    forestSide v = true := by decide

theorem puncture_fvs_upper : HitsCycles [2,3] := by
  intro p hc hp
  classical
  apply Classical.byContradiction
  intro hn
  apply forest_no_cycle p hc
  intro v hv
  have hv' := not_and.mp (not_exists.mp hn v) hv
  exact puncture_membership v (hp v hv) (fun he => hv' (by simp [he])) (fun he => hv' (by simp [he]))

-- Necessary order bound: four same-side labels and at least one capacity-one
-- target in their lane imply five opposite-side targets; the fixed edge
-- requires a same-side H vertex as well.
theorem min_order (s opp same n : Nat) (hs : 4 ≤ s) (hc : 2*s+1 ≤ 2*opp)
    (hr : 1 ≤ same) (hn : s+opp+same ≤ n) : 10 ≤ n := by omega

-- Finite classification of the extremal 3x3 puncture core. Rows a,b,c;
-- columns d0 (capacity one), d1,l (capacity two).
def mat3 (m : Fin 512) (i j : Fin 3) : Bool := m.val.testBit (3*i.val+j.val)
def commonRows (m : Fin 512) (i j : Fin 3) : Nat :=
  ((List.finRange 3).filter (fun k => mat3 m i k && mat3 m j k)).length
def commonCols (m : Fin 512) (i j : Fin 3) : Nat :=
  ((List.finRange 3).filter (fun k => mat3 m k i && mat3 m k j)).length
def twoRobust (m : Fin 512) : Bool := (List.finRange 3).all (fun i =>
  (List.finRange 3).all (fun j => i = j || (commonRows m i j ≥ 2 && commonCols m i j ≥ 2)))
def rankAB (m : Fin 512) : Nat := ((List.finRange 3).map (fun j =>
  min (if j = 0 then 1 else 2) (((List.finRange 2).filter (fun i => mat3 m ⟨i.val,by omega⟩ j)).length))).sum
-- All nine edges except one from a/b to one of the capacity-two columns.
theorem core_shape : ∀ m : Fin 512, twoRobust m = true → rankAB m = 4 →
    m.val = 509 ∨ m.val = 507 ∨ m.val = 495 ∨ m.val = 479 := by decide

#print axioms min_order
#print axioms core_shape
#print axioms pairs_exact
#print axioms choice_complete
#print axioms forest_no_cycle
#print axioms puncture_fvs_upper
#print axioms hall_all
#print axioms all_selections
#print axioms forced_cycle
#print axioms exact_carrier
#print axioms puncture_tight
#print axioms only_extra_cap_two
#print axioms bipartite_graph
#print axioms fixed_edge
#print axioms witness_cycles
#print axioms no_single_vertex_hits_witnesses
#print axioms puncture_fvs_lower
end ForcedPuncture2
