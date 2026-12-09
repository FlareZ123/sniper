import Std

namespace WheelPath9

abbrev C := Fin 8

def A0 : List C := [1,2,3,4,5]
def A1 : List C := [2,4,5,7]
def A2 : List C := [2,3,6,7]
def A3 : List C := [5,6,7]
def A4 : List C := [3,6]

def first (b : C) : List C := (List.finRange 8).filter (fun a => decide (a ≠ b ∧ a-b ∉ A0))
def last (b : C) : List C := (List.finRange 8).filter (fun c => decide (b-c ∈ A4))
def interior (A B : List C) (a c : C) : List C :=
  (List.finRange 8).filter (fun b => decide (a ≠ b ∧ b ≠ c ∧ a-b ∈ A ∧ b-c ∉ B))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem caps : (∀ b : C, (first b).length ≤ 2 ∧ (last b).length ≤ 2) ∧
  (∀ a c : C, (interior A0 A1 a c).length ≤ 2 ∧
      (interior A1 A2 a c).length ≤ 2 ∧
      (interior A2 A3 a c).length ≤ 2 ∧
      (interior A3 A4 a c).length ≤ 2) := by decide

theorem first_step (a b : C) (h : a ≠ b) (miss : a ∉ first b) : a-b ∈ A0 := by
  apply Classical.byContradiction
  intro hn
  exact miss (by simp [first, h, hn, List.mem_finRange])

theorem step (A B : List C) (a b c : C) (hab : a ≠ b) (hbc : b ≠ c)
    (ha : a-b ∈ A) (miss : b ∉ interior A B a c) : b-c ∈ B := by
  apply Classical.byContradiction
  intro hn
  exact miss (by simp [interior, hab, hbc, ha, hn, List.mem_finRange])

-- All six local rules are functions of exactly their observed path neighbors.
theorem path6_winning (a b c d e f : C)
    (proper : a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ f) :
    a ∈ first b ∨ b ∈ interior A0 A1 a c ∨ c ∈ interior A1 A2 b d ∨
    d ∈ interior A2 A3 c e ∨ e ∈ interior A3 A4 d f ∨ f ∈ last e := by
  apply Classical.byContradiction
  intro hn
  simp only [not_or] at hn
  obtain ⟨hab,hbc,hcd,hde,hef⟩ := proper
  obtain ⟨h0,h1,h2,h3,h4,h5⟩ := hn
  have p0 := first_step a b hab h0
  have p1 := step A0 A1 a b c hab hbc p0 h1
  have p2 := step A1 A2 b c d hbc hcd p1 h2
  have p3 := step A2 A3 c d e hcd hde p2 h3
  have p4 := step A3 A4 d e f hde hef p3 h4
  exact h5 (by simp [last, p4, List.mem_finRange])

#print axioms caps
#print axioms path6_winning

end WheelPath9
