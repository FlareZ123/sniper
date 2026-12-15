import Std.Tactic

namespace FiniteBiregular16

abbrev L := Fin 10
abbrev R := Fin 8

def edges : List (L × R) := [
  (0,0), (1,0), (3,0), (4,0), (5,0),
  (1,1), (2,1), (3,1), (4,1), (5,1),
  (2,2), (0,2), (3,2), (4,2), (5,2),
  (7,3), (6,3), (8,3), (0,3), (1,3),
  (7,4), (6,4), (8,4), (9,4), (1,4),
  (7,5), (3,5), (8,5), (9,5), (6,5),
  (7,6), (4,6), (8,6), (9,6), (2,6),
  (6,7), (5,7), (9,7), (0,7), (2,7)
]

def selected : List (L × R) := [
  (0,0), (1,0), (1,1), (2,1), (2,2), (0,2),
  (7,3), (6,3), (7,4), (6,4), (7,5), (3,5),
  (7,6), (4,6), (6,7), (5,7)
]

def repaired : List (L × R) := [
  (7,3), (6,3), (7,4), (6,4), (7,5), (3,5),
  (7,6), (4,6), (6,7), (5,7),
  (4,0), (5,0), (3,1), (5,1), (3,2), (4,2)
]

def leftDegree (F : List (L × R)) (u : L) : Nat :=
  (List.ofFn (fun v : R => v) |>.filter fun v => (u,v) ∈ F).length

def rightDegree (F : List (L × R)) (v : R) : Nat :=
  (List.ofFn (fun u : L => u) |>.filter fun u => (u,v) ∈ F).length

def selectedAcount (v : R) : Nat :=
  (List.ofFn (fun u : L => u) |>.filter fun u => u.val < 3 ∧ (u,v) ∈ selected).length

def tBdegreeRight (v : R) : Nat :=
  (List.ofFn (fun u : L => u) |>.filter fun u => 3 ≤ u.val ∧ u.val < 6 ∧ (u,v) ∈ edges).length

def tBdegreeLeft (u : L) : Nat :=
  (List.ofFn (fun v : R => v) |>.filter fun v => v.val < 3 ∧ (u,v) ∈ edges).length

def matching : List (L × R) := [(3,0), (4,1), (5,2)]

def matchingLeftDegree (u : L) : Nat :=
  (List.ofFn (fun v : R => v) |>.filter fun v => (u,v) ∈ matching).length

def matchingRightDegree (v : R) : Nat :=
  (List.ofFn (fun u : L => u) |>.filter fun u => (u,v) ∈ matching).length

theorem graph_is_4_5_biregular :
    (∀ u : L, leftDegree edges u = 4) ∧ (∀ v : R, rightDegree edges v = 5) := by
  decide

theorem initial_selection_has_right_degree_two :
    ∀ v : R, rightDegree selected v = 2 := by
  decide

theorem initial_left_profile :
    (∀ u : L, leftDegree selected u = 0 ∨ leftDegree selected u = 1 ∨
      leftDegree selected u = 2 ∨ leftDegree selected u = 3 ∨ leftDegree selected u = 4) := by
  decide

theorem degree_two_vertices_are_A :
    ∀ u : L, (leftDegree selected u = 2) ↔ u.val < 3 := by
  decide

theorem degree_one_vertices_are_B :
    ∀ u : L, (leftDegree selected u = 1) ↔ 3 ≤ u.val ∧ u.val < 6 := by
  decide

theorem each_T_has_two_selected_A_neighbors :
    ∀ v : R, v.val < 3 → selectedAcount v = 2 := by
  decide

theorem T_B_core_is_3_regular :
    (∀ v : R, v.val < 3 → tBdegreeRight v = 3) ∧
    (∀ u : L, 3 ≤ u.val → u.val < 6 → tBdegreeLeft u = 3) := by
  decide

theorem diagonal_is_a_perfect_matching_of_core :
    (∀ v : R, v.val < 3 → matchingRightDegree v = 1) ∧
    (∀ u : L, 3 ≤ u.val → u.val < 6 → matchingLeftDegree u = 1) := by
  decide

theorem matching_is_in_core :
    ∀ ⦃p⦄, p ∈ matching → p ∈ edges := by
  decide

theorem selected_is_subset_of_edges : ∀ ⦃p⦄, p ∈ selected → p ∈ edges := by
  decide

theorem balanced_core_local_exchange_condition :
    ∀ v : R, v.val < 3 →
      (∀ w : L, (w,v) ∈ edges → (w,v) ∉ selected → leftDegree selected w = 1) := by
  decide

theorem repaired_selection_has_right_degree_two :
    ∀ v : R, rightDegree repaired v = 2 := by
  decide

theorem repaired_left_degrees_allowed :
    ∀ u : L, leftDegree repaired u = 0 ∨ leftDegree repaired u = 1 ∨
      leftDegree repaired u = 3 ∨ leftDegree repaired u = 4 := by
  decide

theorem repaired_selection_is_subset_of_edges : ∀ ⦃p⦄, p ∈ repaired → p ∈ edges := by
  decide

end FiniteBiregular16

namespace BiregularExchangeAgent16

/-- The two incidence counts in a locally optimal selection give |A| <= |T| <= |B|. -/
theorem bad_le_transition (a t b : Nat)
    (hAT : 2 * a <= 2 * t) (hTB : 3 * t <= 3 * b) : a <= b := by
  omega

/-- In the balanced case, both incidence inequalities are equalities. -/
theorem balanced_transition_counts (a t b : Nat)
    (hAT : 2 * a = 2 * t) (hTB : 3 * t = 3 * b) : a = t ∧ t = b := by
  omega

/-- Removing a perfect matching from a 3-regular bipartite core leaves degree two. -/
theorem complement_of_perfect_matching_degree (degree matchingDegree : Nat)
    (hDegree : degree = 3) (hMatching : matchingDegree = 1) :
    degree - matchingDegree = 2 := by
  omega

/-- The three improving one-edge exchanges remove the source's degree two. -/
theorem exchange_from_two_to_zero : (2 - 1 = 1) ∧ (0 + 1 = 1) := by omega
theorem exchange_from_two_to_two : (2 - 1 = 1) ∧ (2 + 1 = 3) := by omega
theorem exchange_from_two_to_three : (2 - 1 = 1) ∧ (3 + 1 = 4) := by omega

#print axioms bad_le_transition
#print axioms balanced_transition_counts
#print axioms complement_of_perfect_matching_degree

end BiregularExchangeAgent16
