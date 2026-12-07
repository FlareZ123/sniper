import Std

/-! Finite scalar core of the sign-cut action compression and common-row descent.
The real cone and action-space arguments are in the accompanying manuscript. -/
namespace SignCutRow35

def sign (b : Bool) : Int := if b then -1 else 1

theorem cross_cut_cancel (a b : Bool) (h : a != b) :
    1 + sign a * sign b = 0 := by
  cases a <;> cases b <;> simp_all [sign]

theorem same_side_retained (a : Bool) : 1 + sign a * sign a = 2 := by
  cases a <;> decide

theorem two_atom_budget (d e : Nat) (h : d + e <= 8) :
    2 * (d + e) <= 16 := by omega

theorem row_difference (a b s c : Int) :
    a*s+c = b*s+c + (a-b)*s := by
  grind

def defect (k ell : Nat) : Nat := if k < 3 then 1 else ell

theorem absent_row_edge_budget (m k ell : Nat) (hm : m <= 4) (hk : k < 3) :
    m + 3 + defect k ell <= 8 := by
  simp [defect, hk]; omega

def terminal (g r k ell : Nat) : Prop :=
  r * (r + 1) / 2 <= (6 - (k + ell)) + (r + g - 1)

def exceptional (m g r k ell : Nat) : Prop :=
  m = 4 /\ g = 4 /\ r = 3 /\ k = 3 /\ ell = 3

theorem all_terminal_budgets :
    ∀ m g r : Fin 5, ∀ k ell : Fin 4,
      1 <= m.val → 1 <= g.val → g.val <= m.val → 1 <= r.val →
      terminal g.val r.val k.val ell.val →
      ¬ exceptional m.val g.val r.val k.val ell.val →
      r.val + m.val - 1 + defect k.val ell.val <= 8 := by
  unfold terminal exceptional defect
  decide

theorem rank_two_four_rows (r k ell : Nat) (hr : r <= 2) (he : ell <= 3) :
    r + 4 - 1 + defect k ell <= 8 := by
  unfold defect
  split <;> omega

theorem rank_three_missing_angle_edge (ell : Nat) (he : ell <= 2) :
    3 + 4 - 1 + defect 3 ell <= 8 := by
  simp [defect]; omega

#print axioms cross_cut_cancel
#print axioms same_side_retained
#print axioms two_atom_budget
#print axioms row_difference
#print axioms absent_row_edge_budget
#print axioms all_terminal_budgets
#print axioms rank_two_four_rows
#print axioms rank_three_missing_angle_edge
end SignCutRow35
