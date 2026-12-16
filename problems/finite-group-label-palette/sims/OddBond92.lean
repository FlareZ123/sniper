import Std.Tactic

/-! Finite modular arithmetic used by the odd-odd two-edge-cut descent.
The graph decomposition, parity-tree extension, and minimality arguments
are analytic in the accompanying manuscript, not formalized here. -/
namespace OddBond92

def sp (b : Bool) : Int := if b then 1 else -1
def w (B : Bool) (s : Int) : Int := 2 + 4*(if B then 1 else 0) + s
abbrev mod8 (x y : Int) : Prop := x % 8 = y % 8

def middle (s : Int) : Int := s % 4
def e (s : Int) : Int := if s % 4 = 1 then 1 else -1

theorem equal_boundary (t b : Bool) :
  middle (sp t + sp t + sp b) ≠ middle (sp t + sp t - sp b) ∧
  sp b = -e (sp t + sp t + sp b) := by
  cases t <;> cases b <;> decide

theorem opposite_boundary_virtual (t a : Bool) :
  middle (sp t + sp a + sp t) = middle (-sp t + sp a - sp t) ∧
  sp a = -e (sp t + sp a + sp t) := by
  cases t <;> cases a <;> decide

theorem opposite_boundary_genuine (t a Bu Bv : Bool) :
  let b := if Bu = Bv then sp t else -sp t
  let su := sp t + sp a + b
  let sv := -sp t + sp a - b
  middle su = middle sv ∧ ¬ mod8 (w Bu su) (w Bv sv) := by
  cases t <;> cases a <;> cases Bu <;> cases Bv <;> decide

theorem equality_gate (B t a l : Bool) :
  (¬ mod8 (w B (sp t + sp a + sp l)) (w B (sp l))) ↔ t = a := by
  cases B <;> cases t <;> cases a <;> cases l <;> decide

theorem paired_gate (B t l r : Bool) :
  ¬ mod8 (w B (2*sp t + sp l)) (w B (2*sp t + sp r)) →
  mod8 (w B (2*sp t + sp l)) (w B (sp t)) ∨
  mod8 (w B (2*sp t + sp r)) (w B (sp t)) := by
  cases B <;> cases t <;> cases l <;> cases r <;> decide

theorem two_wire (a b c : Bool) :
  (¬ mod8 (2+sp a+sp b+2) (2+sp b+sp c+2)) ↔ a ≠ c := by
  cases a <;> cases b <;> cases c <;> decide

theorem four_wire (a b c d f : Bool) :
  a ≠ c → b ≠ d → c ≠ f → a = f := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

theorem cap (B t a : Bool) :
  w B (sp t + sp a - sp a) = w B (sp t) := by
  cases B <;> cases t <;> cases a <;> decide

#print axioms equal_boundary
#print axioms opposite_boundary_virtual
#print axioms opposite_boundary_genuine
#print axioms equality_gate
#print axioms paired_gate
#print axioms two_wire
#print axioms four_wire
#print axioms cap
end OddBond92
