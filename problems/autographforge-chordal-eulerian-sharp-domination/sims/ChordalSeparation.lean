import Std

/- Independent finite separating certificates for AutoGraphForge rows 176 and 163.
   Definitions use literal adjacency, closed-neighborhood observation, unique
   unobserved neighbor forcing, radius-ball burning covers, and sorted degrees. -/
namespace ChordalSeparation

abbrev Graph (n : Nat) := Fin n → Fin n → Bool

abbrev simple {n} (g : Graph n) : Prop :=
  (∀ v, g v v = false) ∧ (∀ u v, g u v = g v u)

def degree {n} (g : Graph n) (v : Fin n) : Nat :=
  ((List.finRange n).filter (g v)).length

def degrees {n} (g : Graph n) : List Nat :=
  ((List.finRange n).map (degree g)).mergeSort (fun a b => decide (a ≥ b))

def topDegrees {n} (g : Graph n) (k : Nat) : Nat :=
  ((degrees g).take k).sum

def initial {n} (g : Graph n) (seeds : List (Fin n)) : List (Fin n) :=
  (List.finRange n).filter fun v => seeds.contains v || seeds.any (fun u => g u v)

def advance {n} (g : Graph n) (obs : List (Fin n)) : List (Fin n) :=
  (List.finRange n).filter fun v => obs.contains v || obs.any (fun u =>
    g u v && (List.finRange n).all (fun w => !g u w || w == v || obs.contains w))

def observed {n} (g : Graph n) (seeds : List (Fin n)) : Nat → List (Fin n)
  | 0 => initial g seeds
  | k+1 => advance g (observed g seeds k)

def PowerDominates {n} (g : Graph n) (seeds : List (Fin n)) : Prop :=
  ∃ k : Nat, ∀ v, v ∈ observed g seeds k

def expand {n} (g : Graph n) (obs : List (Fin n)) : List (Fin n) :=
  (List.finRange n).filter fun v => obs.contains v || obs.any (fun u => g u v)

def ball {n} (g : Graph n) (v : Fin n) : Nat → List (Fin n)
  | 0 => [v]
  | k+1 => expand g (ball g v k)

def covers {n} (g : Graph n) : List (Fin n) → List (Fin n)
  | [] => []
  | v :: tail => ball g v tail.length ++ covers g tail

abbrev BurnCover {n} (g : Graph n) (seeds : List (Fin n)) : Prop :=
  ∀ v, v ∈ covers g seeds

abbrev PEO {n} (g : Graph n) (rank : Fin n → Nat) : Prop :=
  (∀ u v, rank u = rank v → u = v) ∧
  (∀ v x y, x ≠ y → rank v < rank x → rank v < rank y →
      g v x = true → g v y = true → g x y = true)

def GraphClass {n} (g : Graph n) : Prop :=
  2 ≤ n ∧ simple g ∧ (∃ h : Fin n, ∀ v, v ∈ ball g h n) ∧
  (∀ v, degree g v % 2 = 0) ∧ ∃ rank, PEO g rank

/- A fort has no exterior vertex with exactly one neighbor inside it.
   If its closed neighborhood contains no seed, it remains unobserved at every step. -/
abbrev Fort {n} (g : Graph n) (F : Fin n → Prop) : Prop :=
  ∀ u v, ¬ F u → F v → g u v = true → ∃ w, F w ∧ w ≠ v ∧ g u w = true

theorem fort_unseen {n} (g : Graph n) (S : List (Fin n)) (F : Fin n → Prop)
    (hf : Fort g F)
    (hs : ∀ s ∈ S, ¬ F s ∧ ∀ v, F v → g s v = false) :
    ∀ k v, F v → v ∉ observed g S k := by
  intro k
  induction k with
  | zero =>
    intro v hv hmem
    simp only [observed, initial] at hmem
    have hb : (S.contains v || S.any (fun u => g u v)) = true := (List.mem_filter.mp hmem).2
    rcases (Bool.or_eq_true _ _).mp hb with h | h
    · exact (hs v (List.contains_iff_mem.mp h)).1 hv
    · obtain ⟨u, hu, huv⟩ := List.any_eq_true.mp h
      rw [(hs u hu).2 v hv] at huv
      contradiction
  | succ k ih =>
    intro v hv hmem
    change v ∈ advance g (observed g S k) at hmem
    have hb := (List.mem_filter.mp hmem).2
    rcases (Bool.or_eq_true _ _).mp hb with h | h
    · exact ih v hv (List.contains_iff_mem.mp h)
    · obtain ⟨u, hu, hstep⟩ := List.any_eq_true.mp h
      obtain ⟨huv, hall⟩ := (Bool.and_eq_true _ _).mp hstep
      have hfu : ¬ F u := fun h => ih u h hu
      obtain ⟨w, hw, hne, huw⟩ := hf u v hfu hv huv
      have hwstep := List.all_eq_true.mp hall w (List.mem_finRange w)
      have hbeq : (w == v) = false := by
        cases h : (w == v) with
        | false => rfl
        | true => exact False.elim (hne (beq_iff_eq.mp h))
      simp [huw, hbeq] at hwstep
      exact ih w hw hwstep

/- A13: the third power of a path on 13 vertices, deleting 02 and 10-12. -/
def q : Graph 13 := fun u v =>
  let a := min u.val v.val
  let b := max u.val v.val
  decide (a < b ∧ b - a ≤ 3 ∧ ¬ (a = 0 ∧ b = 2) ∧ ¬ (a = 10 ∧ b = 12))

def qRank (v : Fin 13) : Nat := if v.val = 0 then 0 else if v.val = 12 then 1 else v.val+1

/- B26: five K4's with two ears attached to disjoint pairs, sharing one ear h=0.
   Each petal has opposite ear local 0, opposite core 1,2, near core 3,4. -/
def petal (v : Fin 26) : Nat := if v.val = 0 then 5 else (v.val-1)/5

def slot (v : Fin 26) : Nat := (v.val-1)%5

def b : Graph 26 := fun u v =>
  if u = v then false
  else if u.val = 0 then decide (3 ≤ slot v)
  else if v.val = 0 then decide (3 ≤ slot u)
  else if petal u ≠ petal v then false
  else if slot u = 0 then decide (slot v = 1 ∨ slot v = 2)
  else if slot v = 0 then decide (slot u = 1 ∨ slot u = 2)
  else true

def bRank (v : Fin 26) : Nat := if v.val = 0 then 25 else v.val-1

abbrev petalFort (i : Fin 5) (v : Fin 26) : Prop := petal v = i.val ∧ slot v ≤ 2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_simple : simple q := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_simple : simple b := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_peo : PEO q qRank := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_peo : PEO b bRank := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_class : GraphClass q := by
  refine ⟨by decide, q_simple, ⟨6, ?_⟩, ?_, ⟨qRank, q_peo⟩⟩
  · decide
  · decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_class : GraphClass b := by
  refine ⟨by decide, b_simple, ⟨0, ?_⟩, ?_, ⟨bRank, b_peo⟩⟩
  · decide
  · decide

theorem q_subtotal : topDegrees q 2 < 13 ∧ 13 ≤ topDegrees q 3 := by
  cbv

theorem b_subtotal : topDegrees b 4 < 26 ∧ 26 ≤ topDegrees b 5 := by
  cbv

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_power_one : PowerDominates q [1] := by
  refine ⟨8, ?_⟩
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_no_two_burn : ∀ u v : Fin 13, ¬ BurnCover q [u,v] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q_burn_three : BurnCover q [6,0,12] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_burn_four : BurnCover b [0,1,2,3] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_fort : ∀ i : Fin 5, Fort b (petalFort i) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_fort_nonempty : ∀ i : Fin 5, ∃ v, petalFort i v := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_outside_fort_neighborhood : ∀ (i : Fin 5) (s : Fin 26),
    petal s ≠ i.val → ¬ petalFort i s ∧ ∀ v, petalFort i v → b s v = false := by decide

/- The lower bound is not an exhaustive 2^26 search. It follows for any seed list
   and any number of steps from five disjoint fort neighborhoods. -/
theorem b_seeds_hit_petals (S : List (Fin 26)) (h : PowerDominates b S) :
    ∀ i : Fin 5, i.val ∈ S.map petal := by
  intro i
  by_cases hm : i.val ∈ S.map petal
  · exact hm
  have hs : ∀ s ∈ S, ¬ petalFort i s ∧ ∀ v, petalFort i v → b s v = false := by
    intro s hmem
    apply b_outside_fort_neighborhood i s
    intro heq
    apply hm
    exact List.mem_map.mpr ⟨s,hmem,heq⟩
  obtain ⟨v,hv⟩ := b_fort_nonempty i
  obtain ⟨k,hk⟩ := h
  exact False.elim (fort_unseen b S (petalFort i) (b_fort i) hs k v hv (hk v))

theorem b_power_lower (S : List (Fin 26)) (h : PowerDominates b S) : 5 ≤ S.length := by
  have hsub : ([0,1,2,3,4] : List Nat) ⊆ S.map petal := by
    intro a ha
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl|rfl|rfl|rfl|rfl
    · exact b_seeds_hit_petals S h ⟨0,by decide⟩
    · exact b_seeds_hit_petals S h ⟨1,by decide⟩
    · exact b_seeds_hit_petals S h ⟨2,by decide⟩
    · exact b_seeds_hit_petals S h ⟨3,by decide⟩
    · exact b_seeds_hit_petals S h ⟨4,by decide⟩
  have hl := List.Nodup.length_le_of_subset (by decide : ([0,1,2,3,4] : List Nat).Nodup) hsub
  simpa using hl

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem b_power_five : PowerDominates b [2,7,12,17,22] := by
  refine ⟨2, ?_⟩
  decide


/- Original common counterexample: two copies of D joined at ears to a triangle.
   The direct data are taken from the pinned manuscript, not its Lean code. -/
def common : Graph 13 := fun u v =>
  let a := min u.val v.val
  let b := max u.val v.val
  decide (a < b ∧ ((b ≤ 3) ∨ (6 ≤ a ∧ b ≤ 9) ∨
    (b = 4 ∧ a ≤ 1) ∨ (b = 5 ∧ 2 ≤ a ∧ a ≤ 3) ∨
    (b = 10 ∧ 6 ≤ a ∧ a ≤ 7) ∨ (b = 11 ∧ 8 ≤ a ∧ a ≤ 9) ∨
    (a = 5 ∧ (b = 10 ∨ b = 12)) ∨ (a = 10 ∧ b = 12)))

def commonRank (v : Fin 13) : Nat :=
  ([1,2,3,4,0,10,8,9,6,7,11,5,12] : List Nat)[v.val]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem common_class : GraphClass common := by
  refine ⟨by decide, by decide, ⟨5, by decide⟩, by decide, ⟨commonRank, by decide⟩⟩

theorem common_subtotal : topDegrees common 3 < 13 ∧ 13 ≤ topDegrees common 4 := by cbv

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem common_power_two : PowerDominates common [0,6] := by
  refine ⟨3, ?_⟩
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem common_burn_three : BurnCover common [5,8,4] := by decide

/- The exact source inequalities, stated on finite certified graph classes.
   "PowerAtLeast" quantifies over ALL seed lists and iteration counts. -/
def SubtotalIs {n} (g : Graph n) (k : Nat) : Prop :=
  0 < k ∧ topDegrees g (k-1) < n ∧ n ≤ topDegrees g k

def PowerAtLeast {n} (g : Graph n) (k : Nat) : Prop :=
  ∀ S, PowerDominates g S → k ≤ S.length

def BurnAtLeast {n} (g : Graph n) (k : Nat) : Prop :=
  ∀ S, BurnCover g S → k ≤ S.length

def PowerClaim {n} (g : Graph n) : Prop :=
  ∀ k, SubtotalIs g k → PowerAtLeast g (k-1)

def BurnClaim {n} (g : Graph n) : Prop :=
  ∀ k, SubtotalIs g k → BurnAtLeast g k

/- Exact numerical minimum witnesses are stated below; a generic monotonicity
   lemma establishes that SubtotalIs uniquely specifies the invariant. -/
theorem take_sum_mono (l : List Nat) (i j : Nat) (h : i ≤ j) :
    (l.take i).sum ≤ (l.take j).sum := by
  induction l generalizing i j with
  | nil => simp
  | cons a l ih =>
    cases i with
    | zero => simp
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        simp only [List.take_succ_cons, List.sum_cons]
        exact Nat.add_le_add_left (ih i j (by omega)) a

theorem subtotal_unique {n} (g : Graph n) {k l} (hk : SubtotalIs g k)
    (hl : SubtotalIs g l) : k = l := by
  rcases hk with ⟨_, hk1, hk2⟩
  rcases hl with ⟨_, hl1, hl2⟩
  by_cases h : k < l
  · have hm := take_sum_mono (degrees g) k (l-1) (by omega)
    change topDegrees g k ≤ topDegrees g (l-1) at hm
    omega
  · by_cases h' : l < k
    · have hm := take_sum_mono (degrees g) l (k-1) (by omega)
      change topDegrees g l ≤ topDegrees g (k-1) at hm
      omega
    · omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem q_no_one_burn : ∀ u : Fin 13, ¬ BurnCover q [u] := by decide

theorem q_burn_lower : BurnAtLeast q 3 := by
  intro S h
  by_cases hlen : 3 ≤ S.length
  · exact hlen
  cases S with
  | nil => exact False.elim (by simpa [covers] using h (0 : Fin 13))
  | cons a tail =>
    cases tail with
    | nil => exact False.elim (q_no_one_burn a h)
    | cons b tail =>
      cases tail with
      | nil => exact False.elim (q_no_two_burn a b h)
      | cons c tail => simp at hlen

/-- Common witness independently refutes both exact source claims. -/
theorem common_both_false : GraphClass common ∧ ¬ PowerClaim common ∧ ¬ BurnClaim common := by
  have hs : SubtotalIs common 4 := ⟨by decide,common_subtotal⟩
  refine ⟨common_class, ?_, ?_⟩
  · intro h
    have hb := h 4 hs [0,6] common_power_two
    simp at hb
  · intro h
    have hb := h 4 hs [5,8,4] common_burn_three
    simp at hb

/-- The power-domination claim fails, while the burning claim holds. -/
theorem q_only_power_fails : GraphClass q ∧ ¬ PowerClaim q ∧ BurnClaim q := by
  have hs : SubtotalIs q 3 := ⟨by decide,q_subtotal⟩
  refine ⟨q_class, ?_, ?_⟩
  · intro h
    have hb := h 3 hs [1] q_power_one
    simp at hb
  · intro k hk
    have he := subtotal_unique q hk hs
    subst k
    exact q_burn_lower

/-- The burning claim fails, while the power-domination claim holds. -/
theorem b_only_burn_fails : GraphClass b ∧ PowerClaim b ∧ ¬ BurnClaim b := by
  have hs : SubtotalIs b 5 := ⟨by decide,b_subtotal⟩
  refine ⟨b_class, ?_, ?_⟩
  · intro k hk S hp
    have he := subtotal_unique b hk hs
    have hl := b_power_lower S hp
    omega
  · intro h
    have hb := h 5 hs [0,1,2,3] b_burn_four
    simp at hb

#print axioms common_both_false
#print axioms q_only_power_fails
#print axioms b_only_burn_fails

#print axioms q_class
#print axioms b_class
#print axioms q_subtotal
#print axioms b_subtotal
#print axioms q_power_one
#print axioms q_no_two_burn
#print axioms q_burn_three
#print axioms b_burn_four
#print axioms b_power_lower
#print axioms b_power_five
end ChordalSeparation
