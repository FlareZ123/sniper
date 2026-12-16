import Std
namespace CompactHull64

-- Numerator of the difference of the two Cauchy kernels.
theorem cauchy_difference_numerator (a z w : Rat) :
    (a-w)-(a-z)=z-w := by grind

-- Anchored canonical slope contribution: denominator-cleared estimate.
theorem anchored_slope_square (a : Rat) :
    a*a <= 1+a*a := by grind

theorem half_slope (a : Rat) : 2*a <= 1+a*a := by
  have h := Rat.mul_nonneg (show 0 <= (a-1)*(a-1) by
    by_cases h : 0 <= a-1
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(a-1) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind) (show (0:Rat) <= 1 by decide)
  grind

-- Far canonical normalization, numerator after clearing the denominators.
theorem far_translation (x r a : Rat) (h : a=x-r) : a+r=x := by grind

-- Adjacent leading coefficient ratio (denominator positive).
theorem adjacent_degree (n j ell : Nat) (h : ell <= n+j) :
    0 < n+j+1-ell ∧ n+j+1-ell <= n+j+1 := by omega

theorem inherited_multiplicity (m n : Nat) (h : 2 <= m-n) :
    n+2 <= m := by omega

theorem survival_budget (M m n : Nat) (h : m <= M) (hs : 2 <= m-n) :
    n+2 <= M := by omega

-- Translation of the inherited root to a circle centered at minus b.
theorem centered_root (r b x : Rat) (h : x=r-b) : x+b=r := by grind

-- Terminal mass split, after removing a Gaussian contribution and near roots.
theorem mass_split (S g n far heat cap : Rat)
    (hS : S = g+n+far) (hg : g < heat) (hn : n <= cap)
    (hbig : heat+cap+heat+1 <= S) : heat+1 < far := by grind

#print axioms cauchy_difference_numerator
#print axioms anchored_slope_square
#print axioms half_slope
#print axioms far_translation
#print axioms adjacent_degree
#print axioms inherited_multiplicity
#print axioms survival_budget
#print axioms centered_root
#print axioms mass_split
end CompactHull64
