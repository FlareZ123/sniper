import Lean

/-! Numerical interfaces for uniform primary-shape surplus and witnesses.
The group-theoretic and affine-module arguments are analytic. -/
namespace UniformIsotypes27

theorem centralizer_surplus (R j t z e a : Int)
    (hr : j+z <= R+t) (he : R+t-j+a <= e) : a <= e-z := by omega

theorem nonfaithful_cost (a z e j w h : Int)
    (ha : j <= a) (he : a <= e-z) (hj : w+h <= j) : w+h+z <= e := by omega

theorem faithful_budget (r L B h w δ v e z a : Int)
    (he : a <= e-z) (hc : h+w+δ <= L+v+1) :
    r-L+B-1 <= r-h-w-δ+v+B+(e-z-a) := by omega

theorem equality_surplus (r L b B h w δ v e z a : Int)
    (he : a <= e-z) (hc : h+w+δ <= L+v+1) (hb : b <= B)
    (hh : r-h-w-δ+v+B+(e-z-a) < r-L+b) :
    B=b ∧ e=z+a ∧ h+w+δ=L+v+1 := by omega

theorem quotient_cost (a t e0 e R z : Int)
    (h0 : R <= e0) (h1 : a+t-1 <= e) (h2 : z <= R+t-1) :
    a <= e0+e-z := by omega

theorem min_profile_size (c j C a f : Int)
    (h0 : 1 <= j) (h1 : j <= 2) (hc : C <= j-1)
    (ha : j <= a) (hf : 0 <= f) : c < c-C+a+f := by omega

theorem regular_count (r L b : Int) : (r-L)+b=r-L+b := by rfl

theorem paired_count (r L b : Int) : (r-L-2)+(b+1)=r-L+b-1 := by omega

example : (21:Nat)-15+6+4=16 := by decide
example : (17:Nat)*128-(2^(7-6+2)+6-4)=2166 := by decide

#print axioms centralizer_surplus
#print axioms nonfaithful_cost
#print axioms faithful_budget
#print axioms equality_surplus
#print axioms quotient_cost
#print axioms min_profile_size
#print axioms regular_count
#print axioms paired_count
end UniformIsotypes27
