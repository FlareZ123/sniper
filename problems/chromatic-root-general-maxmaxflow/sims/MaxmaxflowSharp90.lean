import Std

namespace MaxmaxflowSharp90

-- A forest of ordered rooted trees is encoded by a binary tree: the left
-- branch is the children of the first tree, the right branch its siblings.
-- An internal node has weight z, and the empty forest has weight 1.
-- mass z h is the weighted sum of all shapes with height at most h.
def mass (z : Rat) : Nat → Rat
  | 0 => 1
  | h+1 => 1 + z * (mass z h * mass z h)

theorem mass_nonneg (z : Rat) (hz : 0 ≤ z) (h : Nat) : 0 ≤ mass z h := by
  induction h with
  | zero => simp [mass]; decide
  | succ h ih =>
    unfold mass
    exact Rat.add_nonneg (by decide) (Rat.mul_nonneg hz (Rat.mul_nonneg ih ih))

-- A positive supersolution of T=1+zT^2 bounds all truncated Catalan sums.
theorem mass_bound (z T : Rat) (hz : 0 ≤ z) (hT : 1 ≤ T)
    (hfix : 1 + z * (T*T) ≤ T) (h : Nat) : mass z h ≤ T := by
  induction h with
  | zero => exact hT
  | succ h ih =>
    have hm := mass_nonneg z hz h
    have ht : 0 ≤ T := Rat.le_trans (by decide : (0 : Rat) ≤ 1) hT
    have h1 : mass z h * mass z h ≤ T * mass z h :=
      Rat.mul_le_mul_of_nonneg_right ih hm
    have h2 : T * mass z h ≤ T * T :=
      Rat.mul_le_mul_of_nonneg_left ih ht
    have h3 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h1 h2) hz
    have h4 : 1 + z * (mass z h * mass z h) ≤ 1 + z * (T * T) :=
      Rat.add_le_add_left.mpr h3
    exact Rat.le_trans h4 hfix

-- Original mark groups: a nonroot groups, g groups total. Median means g>=2.
theorem groups (a g : Nat) (hg : 2 ≤ g) (ha : a ≤ g) :
    2*a ≤ 4*(g-1) := by omega

def A : Rat := 17/12
def R : Rat := 12/11
def gamma : Rat := 1/12
def T : Rat := 6/5
-- D = B + 1 + L/(L-2) + B^2.
def D (B L : Rat) : Rat := B + 1 + L/(L-2) + B*B

-- The numerical hypotheses on the general analytic proof. No real analysis
-- or graph semantics are claimed formalized by these rational checks.
def admissible (V L B C : Rat) : Prop :=
  2 < L ∧ 1 < B ∧ 0 < C ∧
  0 ≤ D B L / L ∧ D B L / L ≤ 1-1/B ∧
  0 < 1-2*D B L/L ∧ V*A*A*B/(1-2*D B L/L) ≤ C ∧
  0 ≤ 2*C*R/L ∧ 1 + (2*C*R/L)*(T*T) ≤ T ∧
  C*R*T/L ≤ gamma

instance (V L B C : Rat) : Decidable (admissible V L B C) := by
  unfold admissible
  infer_instance

theorem common_constants : (1 : Rat) ≤ T ∧ 0 < gamma ∧ gamma < 1 ∧
    R = 1/(1-gamma) ∧ R^4 ≤ A := by decide +kernel

theorem complex76 : admissible 2 76 (18/17) (24/5) := by decide +kernel

theorem chromatic44 : admissible 1 44 (10/9) (14/5) := by decide +kernel

-- Kernel checked all-height Catalan bounds for the actual constants.
theorem complex_tree_all (h : Nat) : mass (2*(24/5)*R/76) h ≤ T := by
  apply mass_bound
  · decide +kernel
  · decide +kernel
  · decide +kernel

theorem chromatic_tree_all (h : Nat) : mass (2*(14/5)*R/44) h ≤ T := by
  apply mass_bound
  · decide +kernel
  · decide +kernel
  · decide +kernel

#print axioms mass_nonneg
#print axioms mass_bound
#print axioms groups
#print axioms common_constants
#print axioms complex76
#print axioms chromatic44
#print axioms complex_tree_all
#print axioms chromatic_tree_all

end MaxmaxflowSharp90
