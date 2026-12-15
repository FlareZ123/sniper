import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace TernaryTrees65

/-- Full binary midpoint decomposition tree. Leaves correspond to distinct
    unique diagonal points; distinctness is supplied by the coordinate split. -/
inductive Tree where
  | leaf
  | node (l r : Tree)
  deriving Repr

def leafCount : Tree → Nat
  | .leaf => 1
  | .node l r => leafCount l + leafCount r

def depth : Tree → Nat
  | .leaf => 0
  | .node l r => min (depth l) (depth r) + 1

/-- Number of choices obtained from a shortest path: choose one leaf from
    every sibling subtree, and fix the terminal leaf. -/
def choices : Tree → Nat
  | .leaf => 1
  | .node l r => if depth l ≤ depth r then choices l * leafCount r
                  else choices r * leafCount l

def tri : Nat → Nat
  | 0 => 0
  | d+1 => tri d + d

theorem pow_depth_le_leafCount (t : Tree) : 2^depth t ≤ leafCount t := by
  induction t with
  | leaf => decide
  | node l r hl hr =>
    simp only [depth, leafCount, Nat.pow_succ]
    have h1 : 2^min (depth l) (depth r) ≤ 2^depth l :=
      Nat.pow_le_pow_right (by decide) (Nat.min_le_left ..)
    have h2 : 2^min (depth l) (depth r) ≤ 2^depth r :=
      Nat.pow_le_pow_right (by decide) (Nat.min_le_right ..)
    omega

theorem pow_tri_le_choices (t : Tree) : 2^tri (depth t) ≤ choices t := by
  induction t with
  | leaf => decide
  | node l r hl hr =>
    by_cases h : depth l ≤ depth r
    · simp [depth, choices, h, Nat.min_eq_left h, tri, Nat.pow_add]
      exact Nat.mul_le_mul hl (Nat.le_trans (Nat.pow_le_pow_right (by decide) h) (pow_depth_le_leafCount r))
    · have h' : depth r ≤ depth l := by omega
      simp [depth, choices, h, Nat.min_eq_right h', tri, Nat.pow_add]
      exact Nat.mul_le_mul hr (Nat.le_trans (Nat.pow_le_pow_right (by decide) h') (pow_depth_le_leafCount l))

theorem two_tri (d : Nat) : 2*tri d = d*(d-1) := by
  induction d with
  | zero => decide
  | succ d ih =>
    simp only [tri]
    cases d with
    | zero => decide
    | succ d =>
      simp only [Nat.succ_sub_one] at ih ⊢
      grind

/-- A ternary coordinate as an inductive type, avoiding out-of-alphabet terms. -/
inductive Sign where
  | neg | zero | pos
  deriving DecidableEq, Repr

def value : Sign → Int
  | .neg => -1
  | .zero => 0
  | .pos => 1

def extendsSign (p x : Sign) : Prop := x = .zero ∨ p = x
instance (p x : Sign) : Decidable (extendsSign p x) := inferInstanceAs (Decidable (x = .zero ∨ p = x))
def meet (x y : Sign) : Sign := if x = y then x else .zero

theorem midpoint_sibling_meet (x y z p : Sign)
    (h : value y + value z = 2*value x) (hp : extendsSign p z) :
    meet y p = x := by
  revert h hp
  cases x <;> cases y <;> cases z <;> cases p <;> decide

theorem midpoint_extends (x y z : Sign)
    (h : value y + value z = 2*value x) : extendsSign y x ∧ extendsSign z x := by
  revert h
  cases x <;> cases y <;> cases z <;> decide

theorem midpoint_same_support (x y z : Sign)
    (h : value y + value z = 2*value x) : (y = .zero ↔ z = .zero) := by
  revert h
  cases x <;> cases y <;> cases z <;> decide

#print axioms pow_depth_le_leafCount
#print axioms pow_tri_le_choices
#print axioms two_tri
#print axioms midpoint_sibling_meet
#print axioms midpoint_extends
#print axioms midpoint_same_support

end TernaryTrees65
