import Std

/-! Independent finite-state certificate for A3's cubic connector.
The enumeration uses increasing sublists rather than deletion of neighborhoods. -/
namespace ZhaoReview41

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
  | 0 => [8,3,9]
  | 1 => [3,9,7]
  | 2 => [4,13,12]
  | 3 => [0,1]
  | 4 => [2,9,5]
  | 5 => [4,14,8]
  | 6 => [10,16,15]
  | 7 => [1,12,8]
  | 8 => [0,5,7]
  | 9 => [0,1,4]
  | 10 => [6,11,17]
  | 11 => [10,14,15]
  | 12 => [2,7,13]
  | 13 => [2,12,15]
  | 14 => [5,11,16]
  | 15 => [6,11,13]
  | 16 => [6,14,17]
  | 17 => [10,16]
  | _ => []

def compatible (a b : Nat) : Bool := !(neighbors a).contains b

def allChoices : List (List Nat) := choices compatible (List.range 18)

def countState (x y : Bool) : Nat :=
  allChoices.countP fun s => s.contains 3 == x && s.contains 17 == y

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem H_table :
    countState false false = 1273 ∧ countState false true = 603 ∧
    countState true false = 608 ∧ countState true true = 288 := by decide

theorem H_choice_semantics (s : List Nat) :
    s ∈ allChoices ↔ s.Sublist (List.range 18) ∧
      s.Pairwise (fun a b => compatible a b = true) := choices_exact _ _ _

theorem H_choice_nodup : allChoices.Nodup := choices_nodup _ _ List.nodup_range

theorem H_rank_one : 1273 * 288 = 603 * 608 ∧
    1273 = 67*19 ∧ 603 = 67*9 ∧ 608 = 32*19 ∧ 288 = 32*9 := by decide

theorem K_external_table :
    (19*19+2*19*9) * 99 * 99 = 6890103 ∧
    (19*19+2*19*9) * 99 * 67 = 4662999 ∧
    (19*19+2*19*9) * 67 * 67 = 3155767 := by decide

theorem alternating_matrix :
    99*28+99*19=4653 ∧ 99*28=2772 ∧
    67*28=1876 ∧ 67*28=1876 ∧
    4653+1876=6529 ∧ 4653*1876-2772*1876=3528756 := by decide

/- Exact rational inequalities for the fixed-gap computability theorem. -/
theorem lower_root_bounds :
    190*190 < 36333 ∧ 53*53 < 4*703 ∧
    4*77^19 < 15317*50^19 := by decide

theorem upper_root_bounds :
    36333 < 191*191 ∧ 703 < 27*27 ∧
    145*(3^16+1) < 146*3^16 ∧
    3942*20^19 < 31^19 := by decide

theorem fallback_gaps :
    5*2^4 < 3^4 ∧ 157^6 < 15*100^6 ∧
    200*75 < 199*77 ∧ 200*155 < 199*157 := by decide

#print axioms choices_exact
#print axioms choices_nodup
#print axioms H_table
#print axioms H_choice_semantics
#print axioms H_choice_nodup
#print axioms H_rank_one
#print axioms K_external_table
#print axioms alternating_matrix
#print axioms lower_root_bounds
#print axioms upper_root_bounds
#print axioms fallback_gaps
end ZhaoReview41
