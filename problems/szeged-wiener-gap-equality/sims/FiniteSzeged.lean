import Std

/-! A small executable graph model, with the bounded-reachability algorithm
    proved correct against an inductive walk relation. The finite witness
    checks below are not an exhaustive enumeration of all order-10 graphs. -/
namespace FiniteSzeged
abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def Simple {n : Nat} (g : Graph n) : Prop :=
  (∀ a, g a a = false) ∧ (∀ a b, g a b = g b a)

/-- A walk of length at most k; `keep` allows unused steps. -/
inductive Reach {n : Nat} (g : Graph n) : Nat → Fin n → Fin n → Prop
  | zero (a) : Reach g 0 a a
  | keep {k a b} : Reach g k a b → Reach g (k+1) a b
  | step {k a b c} : Reach g k a b → g b c = true → Reach g (k+1) a c

def ball {n : Nat} (g : Graph n) (a : Fin n) : Nat → List (Fin n)
  | 0 => [a]
  | k+1 =>
    let prev := ball g a k
    (List.finRange n).filter (fun b => prev.contains b || prev.any (fun c => g c b))

theorem mem_ball {n : Nat} (g : Graph n) (a b : Fin n) (k : Nat) :
    b ∈ ball g a k ↔ Reach g k a b := by
  induction k generalizing b with
  | zero =>
    simp [ball]
    constructor
    · intro h; subst b; exact Reach.zero a
    · intro h; cases h; rfl
  | succ k ih =>
    simp only [ball, List.mem_filter, List.mem_finRange, true_and, Bool.or_eq_true,
      List.contains_iff_mem, List.any_eq_true]
    constructor
    · rintro (hb | ⟨c,hc,h⟩)
      · exact Reach.keep ((ih b).mp hb)
      · exact Reach.step ((ih c).mp hc) h
    · intro h
      cases h with
      | keep h => exact Or.inl ((ih b).mpr h)
      | step h he => exact Or.inr ⟨_,(ih _).mpr h,he⟩

/-- First successful reachability radius, with sentinel n if none exists
    below n. Every connected simple graph on n vertices has distance ≤ n−1. -/
def dist {n : Nat} (g : Graph n) (a b : Fin n) : Nat :=
  ((List.range n).find? (fun k => (ball g a k).contains b)).getD n

/-- Correctness of a successful shortest-distance computation. -/
theorem dist_correct {n : Nat} (g : Graph n) (a b : Fin n)
    (h : Reach g (n-1) a b) :
    Reach g (dist g a b) a b ∧ ∀ k, k < dist g a b → ¬ Reach g k a b := by
  unfold dist
  have hn : n-1 < n := by have := a.isLt; omega
  have hb : (ball g a (n-1)).contains b = true := List.contains_iff_mem.mpr ((mem_ball g a b (n-1)).mpr h)
  have he : ∃ k ∈ List.range n, (ball g a k).contains b = true := ⟨n-1, List.mem_range.mpr hn,hb⟩
  generalize hs : (List.range n).find? (fun k => (ball g a k).contains b) = r
  cases r with
  | none =>
    have hh := List.find?_eq_none.mp hs
    obtain ⟨k,hk,hk'⟩ := he
    specialize hh k hk
    simp_all
  | some d =>
    simp only [Option.getD_some]
    obtain ⟨hd, _, hmin⟩ := List.find?_range_eq_some.mp hs
    refine ⟨(mem_ball g a b d).mp (List.contains_iff_mem.mp hd), ?_⟩
    intro k hk hreach
    specialize hmin k hk
    simp at hmin
    exact hmin ((mem_ball g a b k).mpr hreach)

/-- Edge bit index in lexicographic upper-triangle order. -/
def upperIndex (n a b : Nat) : Nat := a*(2*n-a-1)/2+(b-a-1)

def keyGraph (n key : Nat) : Graph n := fun a b =>
  if a.val < b.val then key.testBit (upperIndex n a.val b.val)
  else if b.val < a.val then key.testBit (upperIndex n b.val a.val)
  else false

theorem keyGraph_simple (n key : Nat) : Simple (keyGraph n key) := by
  constructor
  · intro a; simp [keyGraph]
  · intro a b; unfold keyGraph
    by_cases h : a.val < b.val
    · have h' : ¬ b.val < a.val := by omega
      simp [h,h']
    · by_cases h' : b.val < a.val <;> simp [h,h']

/-- A list of each unordered pair exactly once, in increasing endpoint order. -/
def pairs (n : Nat) : List (Fin n × Fin n) :=
  (List.finRange n).flatMap (fun a =>
    ((List.finRange n).filter (fun b => a.val < b.val)).map (fun b => (a,b)))

theorem mem_pairs (n : Nat) (a b : Fin n) : (a,b) ∈ pairs n ↔ a.val < b.val := by
  simp [pairs]

/-- Source's Wiener and Szeged sums, with the distance matrix cached. -/
def distanceTable {n : Nat} (g : Graph n) : Array (Array Nat) :=
  ((List.finRange n).map (fun a => ((List.finRange n).map (dist g a)).toArray)).toArray

def tableDist {n : Nat} (d : Array (Array Nat)) (a b : Fin n) : Nat :=
  (d.getD a.val #[]).getD b.val n

theorem tableDist_eq {n : Nat} (g : Graph n) (a b : Fin n) :
    tableDist (distanceTable g) a b = dist g a b := by
  simp [tableDist, distanceTable, Array.getD, a.isLt, b.isLt]

def gap {n : Nat} (g : Graph n) : Int :=
  let d := distanceTable g
  let w := ((pairs n).map (fun (a,b) => tableDist d a b)).sum
  let sz := (((pairs n).filter (fun (a,b) => g a b)).map (fun (a,b) =>
    let left := ((List.finRange n).filter (fun v => tableDist d v a < tableDist d v b)).length
    let right := ((List.finRange n).filter (fun v => tableDist d v b < tableDist d v a)).length
    left*right)).sum
  (sz : Int) - w

def connectedB {n : Nat} (g : Graph n) : Bool :=
  (List.finRange n).all (fun a =>
    let reachable := ball g a (n-1)
    (List.finRange n).all (fun b => reachable.contains b))

theorem connectedB_iff {n : Nat} (g : Graph n) :
    connectedB g = true ↔ ∀ a b, Reach g (n-1) a b := by
  simp [connectedB, List.all_eq_true, mem_ball]

def drop {n : Nat} (g : Graph n) (v : Fin n) : Graph n :=
  fun a b => a != v && b != v && g a b

def connectedAfterB {n : Nat} (g : Graph n) (v : Fin n) : Bool :=
  (List.finRange n).all (fun a => if a = v then true else
    let reachable := ball (drop g v) a (n-1)
    (List.finRange n).all (fun b => b == v || reachable.contains b))

theorem connectedAfterB_iff {n : Nat} (g : Graph n) (v : Fin n) :
    connectedAfterB g v = true ↔
    ∀ a b, a ≠ v → b ≠ v → Reach (drop g v) (n-1) a b := by
  simp only [connectedAfterB, List.all_eq_true, List.mem_finRange, true_implies,
    ]
  constructor
  · intro h a b ha hb
    specialize h a
    simp [ha] at h
    exact (mem_ball (drop g v) a b (n-1)).mp ((h b).resolve_left hb)
  · intro h a
    by_cases ha : a = v
    · simp [ha]
    · simp [ha]
      intro b
      by_cases hb : b = v
      · exact Or.inl hb
      · exact Or.inr ((mem_ball (drop g v) a b (n-1)).mpr (h a b ha hb))

def biconnectedB {n : Nat} (g : Graph n) : Bool :=
  decide (3 ≤ n) && connectedB g && (List.finRange n).all (connectedAfterB g)

theorem biconnectedB_iff {n : Nat} (g : Graph n) :
    biconnectedB g = true ↔
    3 ≤ n ∧ (∀ a b, Reach g (n-1) a b) ∧
      (∀ v a b, a ≠ v → b ≠ v → Reach (drop g v) (n-1) a b) := by
  simp [biconnectedB, Bool.and_eq_true, connectedB_iff, List.all_eq_true, connectedAfterB_iff, and_assoc]

/-- Degree multiset as a histogram, an isomorphism invariant. -/
def degreeHistogram {n : Nat} (g : Graph n) : List Nat :=
  let ds := (List.finRange n).map (fun a => ((List.finRange n).filter (g a)).length)
  (List.range n).map (fun d => (ds.filter (· == d)).length)

/-- The independent C++ enumeration's exact order-10 keys. -/
def witnessKeys : List Nat := [28883299680640,28919906672960,28954199163808,
  29540529440448,29540529440704,30163163235204,35167737971976,
  35183843804804,35183843805060,35183843836676,35184363733762,
  35184363799298,35184371990785,35184372056321]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness_gaps : witnessKeys.all (fun k => gap (keyGraph 10 k) == 20) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness_degrees : ((witnessKeys.map (fun k => degreeHistogram (keyGraph 10 k))).eraseDups).length = 14 := by decide

#print axioms mem_ball
#print axioms dist_correct
#print axioms keyGraph_simple
#print axioms mem_pairs
#print axioms tableDist_eq
#print axioms biconnectedB_iff
#print axioms witness_gaps
#print axioms witness_degrees
/-- Concatenation and reversal of bounded walks. -/
theorem reach_trans {n : Nat} {g : Graph n} {k l : Nat} {a b c : Fin n}
    (h₁ : Reach g k a b) (h₂ : Reach g l b c) : Reach g (k+l) a c := by
  induction h₂ with
  | zero _ => simpa using h₁
  | keep _ ih => simpa [Nat.add_assoc] using Reach.keep (ih h₁)
  | step _ he ih => simpa [Nat.add_assoc] using Reach.step (ih h₁) he

theorem reach_reverse {n : Nat} {g : Graph n}
    (hs : ∀ a b, g a b = g b a) {k : Nat} {a b : Fin n}
    (h : Reach g k a b) : Reach g k b a := by
  induction h with
  | zero a => exact Reach.zero a
  | keep _ ih => exact Reach.keep ih
  | @step k a b c _ he ih =>
    have hcb : Reach g 1 c b := Reach.step (Reach.zero c) (by rw [hs]; exact he)
    simpa [Nat.add_comm] using reach_trans hcb ih

theorem drop_symmetric {n : Nat} {g : Graph n} (hs : ∀ a b, g a b = g b a) (v : Fin n) :
    ∀ a b, drop g v a b = drop g v b a := by
  intro a b; unfold drop
  rw [hs a b, Bool.and_comm (a != v) (b != v)]

/-- The actual connectivity condition (arbitrary walk length, not a
    numerical cutoff), and its vertex-deletion version. -/
def Connected {n : Nat} (g : Graph n) : Prop := ∀ a b, ∃ k, Reach g k a b

def TwoConnected {n : Nat} (g : Graph n) : Prop :=
  3 ≤ n ∧ Connected g ∧ ∀ v a b, a ≠ v → b ≠ v → ∃ k, Reach (drop g v) k a b

def rootAfterB {n : Nat} (g : Graph n) (v : Fin n) : Bool :=
  match (List.finRange n).find? (fun r => r != v) with
  | none => false
  | some r =>
    let reachable := ball (drop g v) r (n-1)
    (List.finRange n).all (fun b => b == v || reachable.contains b)

def rootB {n : Nat} (g : Graph n) : Bool :=
  match (List.finRange n).head? with
  | none => false
  | some r =>
    let reachable := ball g r (n-1)
    (List.finRange n).all (fun b => reachable.contains b)

def rootTwoConnectedB {n : Nat} (g : Graph n) : Bool :=
  decide (3 ≤ n) && rootB g && (List.finRange n).all (rootAfterB g)

theorem rootB_sound {n : Nat} {g : Graph n} (hs : ∀ a b, g a b = g b a)
    (h : rootB g = true) : Connected g := by
  unfold rootB at h
  generalize he : (List.finRange n).head? = r at h
  cases r with
  | none => simp at h
  | some r =>
    simp [List.all_eq_true, mem_ball] at h
    intro a b
    exact ⟨(n-1)+(n-1),reach_trans (reach_reverse hs (h a)) (h b)⟩

theorem rootAfterB_sound {n : Nat} {g : Graph n} (hs : ∀ a b, g a b = g b a)
    (v : Fin n) (h : rootAfterB g v = true) :
    ∀ a b, a ≠ v → b ≠ v → ∃ k, Reach (drop g v) k a b := by
  unfold rootAfterB at h
  generalize he : (List.finRange n).find? (fun r => r != v) = r at h
  cases r with
  | none => simp at h
  | some r =>
    simp [List.all_eq_true] at h
    intro a b ha hb
    have hra := (mem_ball (drop g v) r a (n-1)).mp ((h a).resolve_left ha)
    have hrb := (mem_ball (drop g v) r b (n-1)).mp ((h b).resolve_left hb)
    exact ⟨(n-1)+(n-1),reach_trans (reach_reverse (drop_symmetric hs v) hra) hrb⟩

theorem rootTwoConnectedB_sound {n : Nat} {g : Graph n} (hs : ∀ a b, g a b = g b a)
    (h : rootTwoConnectedB g = true) : TwoConnected g := by
  simp [rootTwoConnectedB, List.all_eq_true, Bool.and_eq_true] at h
  exact ⟨h.1.1, rootB_sound hs h.1.2, fun v => rootAfterB_sound hs v (h.2 v)⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness_root_connectivity : witnessKeys.all (fun k => rootTwoConnectedB (keyGraph 10 k)) = true := by decide

theorem witness_two_connected (k : Nat) (hk : k ∈ witnessKeys) : TwoConnected (keyGraph 10 k) := by
  have h := List.all_eq_true.mp witness_root_connectivity k hk
  exact rootTwoConnectedB_sound (keyGraph_simple 10 k).2 h

#print axioms reach_trans
#print axioms reach_reverse
#print axioms rootTwoConnectedB_sound
#print axioms witness_root_connectivity
#print axioms witness_two_connected
/-- The upper-triangle enumeration does not double-count pairs. -/
theorem pairBlock_nodup (n : Nat) (a : Fin n) (xs : List (Fin n)) (hx : xs.Nodup) :
    (xs.map (fun b => (a,b))).Nodup := by
  induction xs with
  | nil => simp
  | cons b bs ih =>
    rw [List.nodup_cons] at hx
    simp only [List.map_cons, List.nodup_cons, List.mem_map, Prod.mk.injEq, true_and]
    exact ⟨by rintro ⟨c,hc,rfl⟩; exact hx.1 hc, ih hx.2⟩

theorem pairBlocks_nodup (n : Nat) (xs : List (Fin n)) (hx : xs.Nodup) :
    (xs.flatMap (fun a => ((List.finRange n).filter (fun b => a.val < b.val)).map (fun b => (a,b)))).Nodup := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    rw [List.nodup_cons] at hx
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨pairBlock_nodup n a _ ((List.filter_sublist).nodup (List.nodup_finRange n)), ih hx.2, ?_⟩
    intro u hu v hv heq
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hu
    obtain ⟨c,hc,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hv
    have hca : c = a := (congrArg Prod.fst heq).symm
    exact hx.1 (hca ▸ hc)

theorem pairs_nodup (n : Nat) : (pairs n).Nodup :=
  pairBlocks_nodup n _ (List.nodup_finRange n)

/-- The sentinel is excluded by an exact successful distance-table check. -/
theorem dist_correct_of_lt {n : Nat} (g : Graph n) (a b : Fin n)
    (h : dist g a b < n) :
    Reach g (dist g a b) a b ∧ ∀ k, k < dist g a b → ¬ Reach g k a b := by
  unfold dist at h ⊢
  generalize he : (List.range n).find? (fun k => (ball g a k).contains b) = r at h ⊢
  cases r with
  | none => simp at h
  | some d =>
    simp only [Option.getD_some] at h ⊢
    obtain ⟨hd,_,hmin⟩ := List.find?_range_eq_some.mp he
    refine ⟨(mem_ball g a b d).mp (List.contains_iff_mem.mp hd), ?_⟩
    intro k hk hreach
    specialize hmin k hk
    simp at hmin
    exact hmin ((mem_ball g a b k).mpr hreach)

def distanceDefinedB {n : Nat} (g : Graph n) : Bool :=
  let d := distanceTable g
  (List.finRange n).all (fun a => (List.finRange n).all (fun b => tableDist d a b < n))

theorem distanceDefinedB_sound {n : Nat} {g : Graph n} (h : distanceDefinedB g = true) :
    ∀ a b, Reach g (dist g a b) a b ∧ ∀ k, k < dist g a b → ¬ Reach g k a b := by
  simp [distanceDefinedB, List.all_eq_true, tableDist_eq] at h
  intro a b
  exact dist_correct_of_lt g a b (h a b)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness_distance_defined : witnessKeys.all (fun k => distanceDefinedB (keyGraph 10 k)) = true := by decide

/-- Every listed concrete witness is a simple 2-connected graph with
    gap exactly 20, and all computed distances are semantic minima. -/
theorem witness_semantic (k : Nat) (hk : k ∈ witnessKeys) :
    Simple (keyGraph 10 k) ∧ TwoConnected (keyGraph 10 k) ∧ gap (keyGraph 10 k) = 20 ∧
      ∀ a b, Reach (keyGraph 10 k) (dist (keyGraph 10 k) a b) a b ∧
        ∀ d, d < dist (keyGraph 10 k) a b → ¬ Reach (keyGraph 10 k) d a b := by
  refine ⟨keyGraph_simple 10 k, witness_two_connected k hk, ?_, ?_⟩
  · have h := List.all_eq_true.mp witness_gaps k hk
    simpa using h
  · exact distanceDefinedB_sound (List.all_eq_true.mp witness_distance_defined k hk)

#print axioms pairs_nodup
#print axioms witness_distance_defined
#print axioms witness_semantic
end FiniteSzeged
