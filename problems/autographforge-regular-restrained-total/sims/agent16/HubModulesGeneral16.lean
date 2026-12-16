import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace HubModulesGeneral16

/-- The body hypotheses of the paired-hub construction. The finite vertex list
is literal, and all properties apply to every vertex. -/
def complement {B : Type} [DecidableEq B] (H : B → B → Bool) (x y : B) : Bool := decide (x ≠ y) && !H x y

class BodySpec (B : Type) [DecidableEq B] where
  verts : List B
  half : Nat
  H : B → B → Bool
  parity : B → Bool
  triple : List B
  verts_nodup : verts.Nodup
  verts_complete : ∀ x : B, x ∈ verts
  verts_length : verts.length = 2*half
  H_irreflexive : ∀ x : B, H x x = false
  H_symmetric : ∀ x y : B, H x y = H y x
  body_degree : ∀ x : B, (verts.filter (complement H x)).length = half+1
  parity_degree : ∀ p : Bool, (verts.filter (fun x => parity x == p)).length = half
  common_neighbour : ∀ x y : B, ∃ z : B, H z x = true ∧ H z y = true
  both_halves : ∀ x : B, ∀ p : Bool, ∃ z : B, parity z = p ∧ H z x = true
  triple_dominates : ∀ x : B, ∃ y : B, y ∈ triple ∧ (x = y ∨ complement H x y = true)
  triple_meets_halves : ∀ p : Bool, ∃ y : B, y ∈ triple ∧ parity y = p
  body_nonisolate_after_triple : ∀ x : B, x ∉ triple → ∃ y : B, y ∉ triple ∧ complement H x y = true
  triple_filter_count : (verts.filter (fun x => decide (x ∈ triple))).length = 3
  body_has_neighbor : ∀ x : B, ∃ y : B, complement H x y = true

variable {B : Type} [DecidableEq B] [BodySpec B]

abbrev bodyVerts (B : Type) [DecidableEq B] [BodySpec B] := BodySpec.verts (B:=B)
abbrev half (B : Type) [DecidableEq B] [BodySpec B] := BodySpec.half (B:=B)
abbrev H (x y : B) := BodySpec.H x y
abbrev parity (x : B) := BodySpec.parity x
abbrev triple (B : Type) [DecidableEq B] [BodySpec B] := BodySpec.triple (B:=B)
abbrev bodyAdj (x y : B) := complement H x y

open BodySpec (H_irreflexive H_symmetric body_degree parity_degree common_neighbour both_halves triple_dominates triple_meets_halves body_nonisolate_after_triple triple_filter_count body_has_neighbor)

def covers (selected : List B) (x : B) : Prop := ∃ y ∈ selected, x = y ∨ bodyAdj x y = true

theorem H_obstructs (x y : B) (h : H x y = true) : ¬ (x = y ∨ bodyAdj x y = true) := by
  intro hxy
  rcases hxy with e | e
  · subst y
    change BodySpec.H x x = true at h
    rw [H_irreflexive] at h
    contradiction
  · simp [bodyAdj, complement, h] at e

/-- One omitted hub requires at least two selected vertices of its body. -/
theorem one_hub_missing (selected : List B) (p : Bool)
    (hc : ∀ x : B, parity x = p → covers selected x) : 2 ≤ selected.length := by
  cases selected with
  | nil =>
    obtain ⟨x, _, _⟩ := triple_meets_halves (B:=B) false
    obtain ⟨z, hp, _⟩ := both_halves x p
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

/-- Two omitted hubs require at least three selected vertices of the body. -/
theorem two_hubs_missing (selected : List B)
    (hc : ∀ x : B, covers selected x) : 3 ≤ selected.length := by
  cases selected with
  | nil =>
    obtain ⟨x, _, _⟩ := triple_meets_halves (B:=B) false
    simpa [covers] using hc x
  | cons y ys =>
    cases ys with
    | nil =>
      obtain ⟨z, hz, _⟩ := common_neighbour y y
      obtain ⟨w, hw, hd⟩ := hc z
      have e : w = y := by simpa using hw
      subst w
      exact False.elim (H_obstructs z y hz hd)
    | cons w ws =>
      cases ws with
      | nil =>
        obtain ⟨z, hz, hz'⟩ := common_neighbour y w
        obtain ⟨u, hu, hd⟩ := hc z
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
        rcases hu with e | e
        · subst u
          exact False.elim (H_obstructs z y hz hd)
        · subst u
          exact False.elim (H_obstructs z w hz' hd)
      | cons u us => simp

def boolCount (p : Bool) : Nat := if p then 1 else 0

def affected (l r : Bool) : Bool := !l || !r

theorem module_cost (l r : Bool) (selected : List B)
    (hc : ∀ x : B, (if parity x then r else l) = false → covers selected x) :
    2 + boolCount (affected l r) ≤ boolCount l + boolCount r + selected.length := by
  cases l <;> cases r
  · have hh := two_hubs_missing selected (fun x => hc x (by cases parity x <;> rfl))
    simp [affected, boolCount]
    omega
  · have hh := one_hub_missing selected false (fun x h => hc x (by simp [h]))
    simp [affected, boolCount]
    omega
  · have hh := one_hub_missing selected true (fun x h => hc x (by simp [h]))
    simp [affected, boolCount]
    omega
  · simp [affected, boolCount]

#print axioms one_hub_missing
#print axioms two_hubs_missing
#print axioms module_cost
end HubModulesGeneral16
