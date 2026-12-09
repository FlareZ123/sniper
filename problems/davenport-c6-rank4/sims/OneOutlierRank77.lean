import Std

/-! Finite scalar core of the one-outlier rank-three exclusion.
    The centered covariance and rank-three normal form are mathematical
    inputs, not proved by these finite checks. No Mathlib is required. -/
namespace OneOutlierRank77

abbrev F := Fin 5
abbrev V := F × F × F

def labels : List V := [(2,3,0),(3,4,0),(0,1,2),(0,1,3),(3,3,2),(3,3,3)]
def double (u : V) : V := (2*u.1,2*u.2.1,2*u.2.2)
def cube (u : V) : F :=
  let (x,y,z) := u
  x*x*x + 2*x*x*y + 3*x*z*z + y*y*y

def contraction (u : V) : V :=
  let (x,y,z) := u
  (x*x+3*x*y+z*z,4*x*x+y*y,2*x*z)

def defect (u : V) : F := 1-u.2.1-(contraction u).2.1

def forcedPair (u : V) : V := (u.1+2,u.2.1,u.2.2)

theorem singleton_cubes : labels.all (fun u => cube u != 0) = true := by decide

theorem doubles_defect_zero : labels.all (fun u => defect (double u) == 0) = true := by decide

theorem no_nonzero_self_contraction (x y z : F) :
    contraction (x,y,z) = (0,0,0) → (x,y,z) = (0,0,0) := by
  revert x y z
  decide

theorem forced_pair_formula (x y z a b c : F) :
    (2*a = 3*3+2*x ∧ 2*b=2*y ∧ 2*c=2*z) →
    (a,b,c) = forcedPair (x,y,z) := by
  have h1 : ∀ a x : F, 2*a=3*3+2*x → a=x+2 := by decide
  have h2 : ∀ b y : F, 2*b=2*y → b=y := by decide
  rintro ⟨ha,hb,hc⟩
  simp [forcedPair, h1 a x ha, h2 b y hb, h2 c z hc]

theorem two_marked_pairs_impossible :
    labels.all (fun u => 2 * defect (forcedPair u) != 4) = true := by decide

theorem three_zero_projection_impossible : 3 * defect ((0,0,0) : V) ≠ 4 := by decide

theorem one_mixed_pair_impossible : defect ((4,0,0) : V) ≠ 4 := by decide

theorem marked_multiplicity_arithmetic (m s : Nat) (hm : m ≤ 3) (hs : s ≤ 11)
    (h : m+s=13) : m=2 ∨ m=3 := by omega

#print axioms singleton_cubes
#print axioms doubles_defect_zero
#print axioms no_nonzero_self_contraction
#print axioms forced_pair_formula
#print axioms two_marked_pairs_impossible
#print axioms three_zero_projection_impossible
#print axioms one_mixed_pair_impossible
#print axioms marked_multiplicity_arithmetic
end OneOutlierRank77
