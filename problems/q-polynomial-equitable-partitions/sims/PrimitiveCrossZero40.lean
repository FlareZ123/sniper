import Std
set_option warningAsError true

namespace PrimitiveCrossZero40

/-- The alternating corner difference of four binary digits, with
origin zero, lies in the interval [-2,1]. -/
theorem binary_corner_bounds (a b c : Int)
    (ha : 0≤a ∧ a≤1) (hb : 0≤b ∧ b≤1) (hc : 0≤c ∧ c≤1) :
    -2≤c-a-b ∧ c-a-b≤1 := by omega

/-- If r and its complementary degree are even and their product is
at most twice their sum, one of them is at most 2 when n>=15. -/
theorem small_degree_or_complement (r s : Int)
    (hre : r%2=0) (hse : s%2=0) (hn : 14≤r+s)
    (hprod : r*s≤2*(r+s)) : r≤2 ∨ s≤2 := by
  by_cases h : r≤2
  · exact Or.inl h
  · by_cases h' : s≤2
    · exact Or.inr h'
    · have h4 : 4≤r := by omega
      have h4' : 4≤s := by omega
      have hp := Int.mul_nonneg (show 0≤r-4 by omega) (show 0≤s-4 by omega)
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at hp
      omega

/-- Integer root-of-unity trace candidates in an interval, excluding
0,1,2,-2 as impossible at odd nontrivial order, leave only -1. -/
theorem odd_integer_pair_trace (x : Int) (h : -2≤x ∧ x≤2)
    (h0 : x≠0) (h1 : x≠1) (h2 : x≠2) (hm2 : x≠-2) : x= -1 := by
  omega

/-- Complement of a degree-two symmetric connection set has primitive
trace -1 minus the degree-two primitive trace, hence zero. -/
theorem complement_pair_trace (x y : Int) (h : x= -1) (hy : y= -1-x) : y=0 := by omega

#print axioms binary_corner_bounds
#print axioms small_degree_or_complement
#print axioms odd_integer_pair_trace
#print axioms complement_pair_trace
end PrimitiveCrossZero40
