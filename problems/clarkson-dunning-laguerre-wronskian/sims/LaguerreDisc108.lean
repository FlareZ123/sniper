import Std

/-! Integer arithmetic in the rectangular Laguerre discriminant proof.
D3 is three times the local discriminant exponent. No division in the
normalization recurrence. The analytic Newton-root and Wronskian arguments
are in the accompanying manuscript, not asserted as Lean axioms. -/
namespace LaguerreDisc108

set_option linter.unusedVariables false

def mult (a b j : Int) : Int := min (min a b) (min j (a+b-j))
def D3 (a b j : Int) : Int :=
  3 * (mult a b j)^2 * max (a-j) (j-a) + 2 * ((mult a b j)^3 - mult a b j)
def E (a b j : Int) : Int :=
  j * ((mult a b j)^2 - 2*max 0 (a-j)*max 0 (b-j))

def indicator (P : Prop) [Decidable P] : Int := if P then 1 else 0

/-- The factor-base exponent identity for width induction. The factor base
    j ranges from 2 to a+b-1; base 1 is immaterial. The extreme j+1=a+b
    has D3=0, and the empty-end exponent for width b-1 is also zero. -/
theorem width_induction_exponent (a b j : Int)
    (ha : 1 ≤ a) (hb : 2 ≤ b) (hj : 2 ≤ j) (hs : j ≤ a+b-1) :
    3*E a b j + D3 a b (j+1) =
    3*E a (b-1) j + D3 a (b-1) (j-1) + 6*a*mult a (b-1) (j-1) +
    3*(a-1)*(indicator (j≤a) + indicator (j<a) + indicator (j<b)-1) +
    3*a*indicator (j=a) := by
  unfold E D3 mult indicator
  split <;> split <;> split <;> split <;> simp_all
  all_goals grind

/-- Sum of the shell lengths x+1,x+3,...,x+2p-1. -/
def shellTotal (x : Int) : Nat → Int
  | 0 => 0
  | p+1 => shellTotal x p + x + 2*(p : Int)+1

 theorem shell_total (x : Int) (p : Nat) :
    shellTotal x p = (p : Int) * (x+(p : Int)) := by
  induction p with
  | zero => simp [shellTotal]
  | succ p ih => simp [shellTotal, ih]; grind

/-- A new shell of length x+2p+1 contributes x+2p internally;
    it contributes 2 times the number of roots in all previous shells. -/
def rootClusterOrder (x : Int) : Nat → Int
  | 0 => 0
  | p+1 => rootClusterOrder x p + x + 2*(p : Int) + 2*shellTotal x p

 theorem cluster_order (x : Int) (p : Nat) :
    3*rootClusterOrder x p = 3*x*(p : Int)^2 + 2*((p : Int)^3-(p : Int)) := by
  induction p with
  | zero => simp [rootClusterOrder]
  | succ p ih => simp [rootClusterOrder, shell_total]; grind

/-- Width-one local exponent and the normalization's integer-base exponent. -/
theorem width_one_D3 (a j : Int) (ha : 1 ≤ a) (hj : 1 ≤ j) (hja : j ≤ a) :
    D3 a 1 j = 3*(a-j) := by
  unfold D3 mult
  grind

theorem width_one_E (a j : Int) (ha : 1 ≤ a) (hj : 1 ≤ j) (hja : j ≤ a) :
    E a 1 j = j := by
  unfold E mult
  grind

/-- Exact source f(k,p) identity, written without integer division. -/
theorem source_f (x p : Int) :
    3*x*p^2 + 2*(p^3-p) = 3*(x+p-1)*p^2 - p*(p-1)*(p-2) := by grind

end LaguerreDisc108

#print axioms LaguerreDisc108.width_induction_exponent
#print axioms LaguerreDisc108.shell_total
#print axioms LaguerreDisc108.cluster_order
#print axioms LaguerreDisc108.width_one_D3
#print axioms LaguerreDisc108.width_one_E
#print axioms LaguerreDisc108.source_f
