import Std

/-! Independent finite-state certificate for A3's cubic connector.
The enumeration uses increasing sublists rather than deletion of neighborhoods. -/
namespace ZhaoTriangleFree41

def choices (ok : Nat → Nat → Bool) : List Nat → List (List Nat)
  | [] => [[]]
  | v :: vs =>
    let tail := choices ok vs
    tail ++ (tail.filter (fun t => t.all (ok v))).map (v :: ·)

theorem choices_exact (ok : Nat → Nat → Bool) (vs s : List Nat) :
    s ∈ choices ok vs ↔ s.Sublist vs ∧ s.Pairwise (fun a b => ok a b = true) := by
  induction vs generalizing s with
  | nil => cases s <;> simp [choices, List.sublist_nil]
  | cons v vs ih =>
    simp only [choices, List.mem_append, List.mem_map, List.mem_filter, List.all_eq_true]
    constructor
    · intro h
      rcases h with h | ⟨t, ⟨ht, ht'⟩, rfl⟩
      · exact ⟨(ih s).mp h |>.1.cons v, (ih s).mp h |>.2⟩
      · exact ⟨(ih t).mp ht |>.1.cons_cons v, List.pairwise_cons.mpr ⟨ht', (ih t).mp ht |>.2⟩⟩
    · rintro ⟨hs, hp⟩
      rcases List.sublist_cons_iff.mp hs with hs | ⟨t, rfl, ht⟩
      · exact Or.inl ((ih s).mpr ⟨hs,hp⟩)
      · have h := List.pairwise_cons.mp hp
        exact Or.inr ⟨t, ⟨(ih t).mpr ⟨ht,h.2⟩, h.1⟩, rfl⟩

theorem choices_nodup (ok : Nat → Nat → Bool) (vs : List Nat) (hv : vs.Nodup) :
    (choices ok vs).Nodup := by
  induction vs with
  | nil => simp [choices]
  | cons v vs ih =>
    obtain ⟨hv, hvs⟩ := List.nodup_cons.mp hv
    have hn := ih hvs
    simp only [choices, List.nodup_append]
    refine ⟨hn, ?_, ?_⟩
    · exact List.Pairwise.map (v :: ·) (fun a b h he => h (List.cons.inj he).2)
        (List.Pairwise.filter (fun t => t.all (ok v)) hn)
    · intro a ha b hb he
      rcases List.mem_map.mp hb with ⟨t,ht,rfl⟩
      have hsub := (choices_exact ok vs a).mp ha |>.1
      have hm : v ∈ a := by rw [he]; simp
      exact hv (hsub.subset hm)

def neighbors : Nat → List Nat
  | 0 => [4,13,16]
  | 1 => [2,12,17]
  | 2 => [1,5,13]
  | 3 => [6,11,15]
  | 4 => [0,6,9]
  | 5 => [2,8,12]
  | 6 => [3,4,10]
  | 7 => [11,15,16]
  | 8 => [5,17]
  | 9 => [4,12,13]
  | 10 => [6,14,15]
  | 11 => [3,7]
  | 12 => [1,5,9]
  | 13 => [0,2,9]
  | 14 => [10,16,17]
  | 15 => [3,7,10]
  | 16 => [0,7,14]
  | 17 => [1,8,14]
  | _ => []

def compatible (a b : Nat) : Bool := !(neighbors a).contains b

def allChoices : List (List Nat) := choices compatible (List.range 18)

def countState (x y : Bool) : Nat :=
  allChoices.countP fun s => s.contains 8 == x && s.contains 11 == y

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem H_table :
    countState false false = 1344 ∧ countState false true = 640 ∧
    countState true false = 609 ∧ countState true true = 290 := by decide

theorem H_choice_semantics (s : List Nat) :
    s ∈ allChoices ↔ s.Sublist (List.range 18) ∧
      s.Pairwise (fun a b => compatible a b = true) := choices_exact _ _ _

theorem H_choice_nodup : allChoices.Nodup := choices_nodup _ _ List.nodup_range

theorem H_rank_one : 1344 * 290 = 640 * 609 ∧
    1344 = 64*21 ∧ 640 = 64*10 ∧ 609 = 29*21 ∧ 290 = 29*10 := by decide

def isEdge (x y : Nat) : Bool := (neighbors x).contains y

def noTriangles : Bool := (List.range 18).all fun x =>
  (neighbors x).all fun y => (neighbors y).all fun z => !(isEdge z x)

def degreesCorrect : Bool := (List.range 18).all fun x =>
  (neighbors x).length == (if x == 8 || x == 11 then 2 else 3)

def cycles : List (List Nat) := [[0,4,9,13],[1,2,5,12],[3,6,10,15],
  [7,11,3,15],[8,5,2,1,17],[14,10,15,7,16]]

def isCycle (s : List Nat) : Bool :=
  match s with
  | [] => false
  | x :: _ => decide (s.length ≥ 3) && decide (s.length ≤ 5) && decide s.Nodup &&
      (s.zip (s.drop 1 ++ [x])).all (fun (u,v) => isEdge u v)

theorem graph_diagnostics : noTriangles = true ∧ degreesCorrect = true ∧
    cycles.all isCycle = true ∧ (List.range 18).all (fun x => cycles.any (fun s => s.contains x)) = true := by decide

def transfer (a b c d : Nat) : Nat × Nat × Nat × Nat := (a*(c+d),a*c,b*c,b*c)

theorem transfer_arithmetic : transfer 93 64 31 21 = (4836,2883,1984,1984) ∧
    4836+1984=6820 ∧ 4836*1984-2883*1984=3874752 ∧
    6820^2-4*3874752=31013392 ∧
    5568^2 < 31013392 ∧ 31013392 < 5570^2 := by decide

theorem gap_arithmetic :
    1547^20 < 6194*1000^20 ∧ 6196*1000^20 < 1548^20 ∧
    6195*(9^8+1) < 6196*9^8 ∧ 9*626 < 6194 ∧
    76*1000^10 < 1543^10 ∧ 1570^6 < 15*1000^6 ∧
    1547*499 > 1543*500 ∧ 1570*499 > 1548*500 := by decide

def petersenEdges : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,4),(4,0),(0,5),(1,6),(2,7),(3,8),(4,9),
   (5,7),(7,9),(9,6),(6,8),(8,5)]

def petersenOK (x y : Nat) : Bool :=
  !(petersenEdges.contains (x,y) || petersenEdges.contains (y,x))

theorem petersen_count : (choices petersenOK (List.range 10)).length = 76 := by decide

#print axioms choices_exact
#print axioms choices_nodup
#print axioms H_table
#print axioms H_choice_semantics
#print axioms H_choice_nodup
#print axioms H_rank_one
#print axioms graph_diagnostics
#print axioms transfer_arithmetic
#print axioms gap_arithmetic
#print axioms petersen_count
end ZhaoTriangleFree41
