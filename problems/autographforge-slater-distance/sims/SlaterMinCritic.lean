import Std

namespace SlaterMinCritic

abbrev V := Fin 12

/-- Two adjacent hubs, four common pages, three length-two pendant paths. -/
def adj (u v : V) : Bool :=
  let a := min u.val v.val
  let b := max u.val v.val
  (a == 0 && b == 1) ||
  (a < 2 && 2 <= b && b < 6) ||
  (2 <= a && a < 5 && b == a+4) ||
  (6 <= a && a < 9 && b == a+3)

def near1 (u v : V) : Bool := u == v || adj u v

def near2 (u v : V) : Bool :=
  (List.finRange 12).any (fun w => near1 u w && near1 w v)

def near3 (u v : V) : Bool :=
  (List.finRange 12).any (fun w => near1 u w && near2 w v)

def closedDegree (u : V) : Nat :=
  ((List.finRange 12).filter (near1 u)).length

def cover3 (a b c : V) : Bool :=
  (List.finRange 12).all (fun v => near2 a v || near1 b v || c == v)

-- Boolean adjacency, distance balls and coverage are tied to the literal graph.
theorem adj_symm : ∀ u v : V, adj u v = adj v u := by decide

theorem adj_irrefl : ∀ u : V, adj u u = false := by decide

theorem near2_spec (u v : V) : near2 u v = true ↔
    ∃ w : V, near1 u w = true ∧ near1 w v = true := by
  simp [near2, List.any_eq_true]

theorem near3_spec (u v : V) : near3 u v = true ↔
    ∃ w : V, near1 u w = true ∧ near2 w v = true := by
  simp [near3, List.any_eq_true]

theorem cover3_spec (a b c : V) : cover3 a b c = true ↔
    ∀ v : V, near2 a v = true ∨ near1 b v = true ∨ c = v := by
  simp [cover3, Bool.or_eq_true, or_assoc]

theorem slater_two : (∃ u v : V, u ≠ v ∧ 12 ≤ closedDegree u + closedDegree v) ∧
    ∀ u : V, closedDegree u < 12 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem no_three_cover : ∀ a b c : V, cover3 a b c = false := by decide

theorem connected_radius_three : ∀ v : V, near3 0 v = true := by decide

theorem no_three_ball_cover : ¬ ∃ a b c : V,
    ∀ v : V, near2 a v = true ∨ near1 b v = true ∨ c = v := by
  rintro ⟨a,b,c,h⟩
  have he := (cover3_spec a b c).2 h
  rw [no_three_cover a b c] at he
  contradiction

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms near2_spec
#print axioms near3_spec
#print axioms cover3_spec
#print axioms slater_two
#print axioms no_three_cover
#print axioms connected_radius_three
#print axioms no_three_ball_cover
end SlaterMinCritic
