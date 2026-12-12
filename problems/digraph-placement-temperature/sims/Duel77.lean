import Std

namespace Duel77

abbrev Addr := List (Fin 4)
inductive Vertex where
  | p
  | q
  | tree (side : Bool) (addr : Addr)
  deriving DecidableEq, Repr

open Vertex

def addresses : Nat → List Addr
  | 0 => [[]]
  | n+1 => [] :: (List.finRange 4).flatMap (fun i => (addresses n).map (i :: ·))

def board (h : Nat) : List Vertex :=
  p :: q :: (addresses h).map (tree true) ++ (addresses h).map (tree false)

def blue : Vertex → Bool
  | p => true
  | q => false
  | tree s a => if a.length % 2 = 0 then s else !s

def targets (h : Nat) : Vertex → List Vertex
  | p => [q, tree false []]
  | q => [p, tree true []]
  | tree s a => if a.length < h then (List.finRange 4).map (fun i => tree s (a ++ [i])) else []

def remaining (h : Nat) (v : Vertex) : List Vertex :=
  (board h).filter (fun w => decide (w ≠ v ∧ w ∉ targets h v))

theorem addr_length (h : Nat) (a : Addr) : a ∈ addresses h ↔ a.length ≤ h := by
  induction h generalizing a with
  | zero => simp [addresses]
  | succ h ih =>
    cases a with
    | nil => simp [addresses]
    | cons i as => simp [addresses, List.mem_flatMap, ih]

theorem board_membership (h : Nat) (v : Vertex) :
    v ∈ board h ↔ match v with
    | p | q => True
    | tree _ a => a.length ≤ h := by
  cases v with
  | p => simp [board]
  | q => simp [board]
  | tree s a => cases s <;> simp [board, addr_length]

theorem outdegree (h : Nat) (v : Vertex) : (targets h v).length ≤ 4 := by
  cases v with
  | p => simp [targets]
  | q => simp [targets]
  | tree s a => simp [targets]; split <;> simp

theorem no_self_arc (h : Nat) (v : Vertex) : v ∉ targets h v := by
  cases v with
  | p => simp [targets]
  | q => simp [targets]
  | tree s a => simp [targets]

theorem proper (h : Nat) (v w : Vertex) (hw : w ∈ targets h v) : blue w = !blue v := by
  cases v with
  | p => simp [targets] at hw; rcases hw with rfl | rfl <;> decide
  | q => simp [targets] at hw; rcases hw with rfl | rfl <;> decide
  | tree s a =>
    simp [targets] at hw
    obtain ⟨_, i, rfl⟩ := hw
    simp [blue]
    have hh : (a.length + 1) % 2 = 0 ↔ a.length % 2 ≠ 0 := by omega
    simp only [hh]
    by_cases hp : a.length % 2 = 0 <;> simp [hp]

theorem p_move (h : Nat) (v : Vertex) :
    v ∈ remaining h p ↔ match v with
    | p | q => False
    | tree s a => a.length ≤ h ∧ (s = true ∨ a ≠ []) := by
  cases v with
  | p => simp [remaining, board, targets]
  | q => simp [remaining, board, targets]
  | tree s a => cases s <;> simp [remaining, board, targets, addr_length, and_comm]

theorem q_move (h : Nat) (v : Vertex) :
    v ∈ remaining h q ↔ match v with
    | p | q => False
    | tree s a => a.length ≤ h ∧ (s = false ∨ a ≠ []) := by
  cases v with
  | p => simp [remaining, board, targets]
  | q => simp [remaining, board, targets]
  | tree s a => cases s <;> simp [remaining, board, targets, addr_length, and_comm]

theorem targets_valid (h : Nat) (v w : Vertex) (hw : w ∈ targets h v) : w ∈ board h := by
  cases v with
  | p => simp [targets] at hw; rcases hw with rfl | rfl <;> simp [board, addr_length]
  | q => simp [targets] at hw; rcases hw with rfl | rfl <;> simp [board, addr_length]
  | tree s a =>
    simp [targets] at hw
    obtain ⟨hl, i, rfl⟩ := hw
    rw [board_membership]
    simp
    omega

theorem tree_arc (h : Nat) (s : Bool) (a : Addr) (w : Vertex) :
    w ∈ targets h (tree s a) ↔ a.length < h ∧ ∃ i : Fin 4, w = tree s (a ++ [i]) := by
  simp [targets, eq_comm]

theorem central_legal (h : Nat) : p ∈ board h ∧ q ∈ board h ∧ blue p = true ∧ blue q = false := by
  simp [board, blue]

#print axioms addr_length
#print axioms board_membership
#print axioms outdegree
#print axioms no_self_arc
#print axioms proper
#print axioms p_move
#print axioms q_move
#print axioms targets_valid
#print axioms tree_arc
#print axioms central_legal

end Duel77
