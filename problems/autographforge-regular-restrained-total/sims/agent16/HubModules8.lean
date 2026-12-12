import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace HubModules8

abbrev B := Fin 12

/-- The twelve-vertex, four-regular complementary body. -/
def rows : List (List Nat) := [[2, 6, 10, 11], [2, 4, 7, 11], [0, 1, 4, 9], [6, 7, 9, 11], [1, 2, 8, 9], [7, 8, 9, 10], [0, 3, 7, 8], [1, 3, 5, 6], [4, 5, 6, 10], [2, 3, 4, 5], [0, 5, 8, 11], [0, 1, 3, 10]]
def H (x y : B) : Bool := (rows[x.val]!).contains y.val

def parity (x : B) : Bool := x.val % 2 == 1

def bodyAdj (x y : B) : Bool := x != y && !H x y

theorem H_irreflexive : ∀ x : B, H x x = false := by decide

theorem H_symmetric : ∀ x y : B, H x y = H y x := by decide

theorem body_degree : ∀ x : B, ((List.finRange 12).filter (bodyAdj x)).length = 7 := by decide

theorem parity_degree : ∀ p : Bool, ((List.finRange 12).filter (fun x => parity x == p)).length = 6 := by decide

/-- Only cross-parity common neighbours are needed at degree eight. -/
theorem common_cross : ∀ x y : B, parity x ≠ parity y → ∃ z : B, H z x = true ∧ H z y = true := by decide

theorem both_halves : ∀ x : B, ∀ p : Bool, ∃ z : B, parity z = p ∧ H z x = true := by decide

def bodyPair (p : Bool) : List B := if p then [1,7] else [0,2]

theorem pair_dominates : ∀ p : Bool, ∀ x : B, ∃ y : B, y ∈ bodyPair p ∧ (x = y ∨ bodyAdj x y = true) := by decide

theorem pair_parity : ∀ p : Bool, ∀ x : B, x ∈ bodyPair p → parity x = p := by decide

theorem pair_meets_half : ∀ p : Bool, ∃ y : B, y ∈ bodyPair p ∧ parity y = p := by decide

theorem body_nonisolate_after_pair : ∀ p : Bool, ∀ x : B, x ∉ bodyPair p → ∃ y : B, y ∉ bodyPair p ∧ bodyAdj x y = true := by decide

def covers (selected : List B) (x : B) : Prop := ∃ y ∈ selected, x = y ∨ bodyAdj x y = true

theorem H_obstructs (x y : B) (h : H x y = true) : ¬ (x = y ∨ bodyAdj x y = true) := by
  intro hxy
  rcases hxy with e | e
  · subst y
    rw [H_irreflexive] at h
    contradiction
  · simp [bodyAdj, h] at e

/-- One omitted hub requires at least two selected vertices of its body. -/
theorem one_hub_missing (selected : List B) (p : Bool)
    (hc : ∀ x : B, parity x = p → covers selected x) : 2 ≤ selected.length := by
  cases selected with
  | nil =>
    obtain ⟨z, hp, _⟩ := both_halves (0 : B) p
    simpa [covers] using hc z hp
  | cons y ys =>
    cases ys with
    | nil =>
      obtain ⟨z, hp, hz⟩ := both_halves y p
      obtain ⟨w, hw, hd⟩ := hc z hp
      have e : w = y := by simpa using hw
      subst w
      exact False.elim (H_obstructs z y hz hd)
    | cons w ws => simp

/-- Every dominating body selection has at least two vertices. -/
theorem two_hubs_missing (selected : List B)
    (hc : ∀ x : B, covers selected x) : 2 ≤ selected.length :=
  one_hub_missing selected false (fun x _ => hc x)

/-- A two-vertex dominating selection cannot meet both halves. -/
theorem cheap_single_parity (selected : List B)
    (hc : ∀ x : B, covers selected x) (hsize : selected.length ≤ 2) :
    ∃ p : Bool, ∀ x ∈ selected, parity x = p := by
  have hmin := two_hubs_missing selected hc
  cases selected with
  | nil => simp at hmin
  | cons y ys =>
    cases ys with
    | nil => simp at hmin
    | cons w ws =>
      cases ws with
      | cons u us => simp at hsize
      | nil =>
        by_cases hp : parity y = parity w
        · refine ⟨parity y, ?_⟩
          intro x hx
          simp at hx
          rcases hx with rfl | rfl <;> simp [hp]
        · obtain ⟨z,hz,hz'⟩ := common_cross y w hp
          obtain ⟨u,hu,hd⟩ := hc z
          simp at hu
          rcases hu with e | e
          · subst u; exact False.elim (H_obstructs z y hz hd)
          · subst u; exact False.elim (H_obstructs z w hz' hd)

def boolCount (p : Bool) : Nat := if p then 1 else 0

def affected (l r : Bool) : Bool := !l || !r

theorem module_cost (l r : Bool) (selected : List B)
    (hc : ∀ x : B, (if parity x then r else l) = false → covers selected x) :
    2 ≤ boolCount l + boolCount r + selected.length := by
  cases l <;> cases r
  · have hh := two_hubs_missing selected (fun x => hc x (by cases parity x <;> rfl))
    simp [boolCount]; omega
  · have hh := one_hub_missing selected false (fun x h => hc x (by simp [h]))
    simp [boolCount]; omega
  · have hh := one_hub_missing selected true (fun x h => hc x (by simp [h]))
    simp [boolCount]; omega
  · simp [boolCount]

/-- If a cost-two module is affected, both hubs are absent and all body
selections belong to a single parity half. -/
theorem cheap_module (l r : Bool) (selected : List B)
    (hc : ∀ x : B, (if parity x then r else l) = false → covers selected x)
    (ha : affected l r = true)
    (hcost : boolCount l + boolCount r + selected.length ≤ 2) :
    l = false ∧ r = false ∧ ∃ p : Bool, ∀ x ∈ selected, parity x = p := by
  cases l <;> cases r
  · have hh := cheap_single_parity selected (fun x => hc x (by cases parity x <;> rfl)) (by simpa [boolCount] using hcost)
    exact ⟨rfl,rfl,hh⟩
  · have hh := one_hub_missing selected false (fun x h => hc x (by simp [h]))
    simp [boolCount] at hcost; omega
  · have hh := one_hub_missing selected true (fun x h => hc x (by simp [h]))
    simp [boolCount] at hcost; omega
  · simp [affected] at ha

#print axioms H_irreflexive
#print axioms H_symmetric
#print axioms body_degree
#print axioms parity_degree
#print axioms common_cross
#print axioms both_halves
#print axioms pair_dominates
#print axioms pair_parity
#print axioms pair_meets_half
#print axioms body_nonisolate_after_pair
#print axioms one_hub_missing
#print axioms two_hubs_missing
#print axioms cheap_single_parity
#print axioms module_cost
#print axioms cheap_module
end HubModules8
