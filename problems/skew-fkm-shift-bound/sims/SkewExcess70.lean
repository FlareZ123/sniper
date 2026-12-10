import Std
import Lean

/-! Agent 70: scalar bounds for signed endpoint/interior/label deletion.
The dual-rim geometry and combinatorial interval compression are analytic. -/
set_option warningAsError true
namespace SkewExcess70

def x : Rat := 1/5
def e : Rat := 19/24
def a : Rat := 163/288
def b : Rat := 163/228

def oddGeom : Nat -> Rat
  | 0 => x
  | n+1 => x + x*x*oddGeom n

def oddPos : Nat -> Rat
  | 0 => 2*x
  | n+1 => 2*x + x*x*(oddPos n + 2*oddGeom n)

def oddLabel : Nat -> Rat
  | 0 => x
  | n+1 => x + x*x*(oddLabel n + 2*oddGeom n)

theorem geom_upper (n : Nat) : oddGeom n ≤ (5/24 : Rat) := by
  induction n with
  | zero => simp [oddGeom,x]; grind
  | succ n ih => simp only [oddGeom,x] at *; grind

theorem pos_upper (n : Nat) : oddPos n ≤ (125/288 : Rat) := by
  induction n with
  | zero => simp [oddPos,x]; grind
  | succ n ih =>
    have hg := geom_upper n
    simp only [oddPos,x] at *
    grind

theorem label_upper (n : Nat) : oddLabel n ≤ (65/288 : Rat) := by
  induction n with
  | zero => simp [oddLabel,x]; grind
  | succ n ih =>
    have hg := geom_upper n
    simp only [oddLabel,x] at *
    grind

theorem endpoint_budget (n : Nat) : oddGeom n ≤ 1-e := by
  have h := geom_upper n
  simp only [e]
  grind

theorem interior_budget (n : Nat) : oddPos n ≤ 1-a := by
  have h := pos_upper n
  simp only [a]
  grind

theorem label_budget (n : Nat) : (b/a)*oddLabel n ≤ 1-b := by
  have h := label_upper n
  simp only [a,b]
  grind

theorem constant_exact : e*b*x = (163/1440 : Rat) := by
  simp [e,b,x]
  grind

theorem ratios_positive : 0 < e ∧ 0 < a ∧ 0 < b := by
  simp [e,a,b]
  grind

#print axioms geom_upper
#print axioms pos_upper
#print axioms label_upper
#print axioms endpoint_budget
#print axioms interior_budget
#print axioms label_budget
#print axioms constant_exact
#print axioms ratios_positive
end SkewExcess70
