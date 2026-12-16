import Std

/-! Independent six-label block and exact integer budget for the sharp
worst-case generic completion theorem. The real polynomial and measure
bridges are supplied in the companion manuscript. -/
namespace Projection115

-- I,R,R^2 at the three coordinate axes; S12,S23,S13 at pair sums.
theorem pair_sum_block (a b c d e f : Rat)
    (h1 : a-b=0) (h2 : -a+b-2*c-d=0)
    (h3 : -c+d-2*e-f=0) (h4 : 2*e+f=0)
    (h5 : 2*a+b=0) (h6 : e-f=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  grind

-- Ordinary two-dimensional polarization and the determinant of two secant
-- evaluation constraints. These polynomial identities hold over the reals.
theorem polar (a b c d : Rat) :
    (a+c)^2+(b+d)^2-(a^2+b^2)-(c^2+d^2)=2*(a*c+b*d) := by grind

theorem secant_det (a b c d x y z w : Rat) :
    (a*x+c*y)*(b*z+d*w)-(b*x+d*y)*(a*z+c*w)=(a*d-b*c)*(x*w-y*z) := by
  grind

-- q = k-ceil(m/3). A rank-one rational-function module is generated
-- by a primitive degree d tuple; at most 3d initial nodes match it.
theorem rank_one_budget (k m d b : Int) (hb : 0≤b) (h : m≤3*d+b) :
    k-d-b ≤ k-(m+2)/3 := by omega

-- Constant-phase nontrivial multipliers must vanish at every odd node
-- in addition to the mismatched even nodes.
theorem constant_phase_budget (k m s b o : Int)
    (hb : 0≤b) (ho : 0≤o) (h : m≤3*s+b+o) :
    k-s-b-o ≤ k-(m+2)/3 := by omega

-- All odd-node conditions are independent when the remaining multiplier
-- space has rank two over R(t). Its exact real dimension is D below.
-- The single exceptional dimension 2q+1 forces the stated unique counts.
theorem rank_two_budget (k m s b o : Int)
    (hb : 0≤b) (ho : 0≤o) (h : m≤3*s+b+o) :
    let q := k-(m+2)/3
    let D := 2*(k-s-b)-o
    D≤2*q+1 ∧
      (D>2*q → m%3=1 ∧ s=m/3 ∧ b=0 ∧ o=1 ∧ D=2*q+1) := by
  dsimp
  omega

-- The rank-two graph cannot have a non-permutation constant phase:
-- all even nodes would be bad and the odd wedge gives O <= 2R.
theorem no_rank_two_constant (k m b o : Int)
    (hb : 0≤b) (hm : 2*k-1≤m) (hs : m=b+o)
    (hw : o≤2*(k-1-b)) : False := by omega

-- A balanced choice of extra odd labels kills all global permutation
-- subspaces in the exceptional m=1 mod 3 lower construction. Label 0
-- is the single original odd label.
theorem exceptional_label_counts (q : Int) (hq : 2≤q) :
    ∃ a b c : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ a+b+c=q ∧
      2*(q-a)≥q+1 ∧ 2*(q-b)+1≥q+1 ∧ 2*(q-c)+1≥q+1 := by
  refine ⟨q%2,q/2,q/2,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

-- In the nontrivial range q is positive and the lower construction has
-- room for a phase polynomial of degree ceil(m/3).
theorem positive_budget (k m : Int) (hk : 3≤k)
    (hm : 2*k-1≤m) (hn : m≤3*k-3) :
    1≤(m+2)/3 ∧ (m+2)/3≤k-1 ∧ 1≤k-(m+2)/3 := by omega

#print axioms pair_sum_block
#print axioms polar
#print axioms secant_det
#print axioms rank_one_budget
#print axioms constant_phase_budget
#print axioms rank_two_budget
#print axioms no_rank_two_constant
#print axioms exceptional_label_counts
#print axioms positive_budget
end Projection115
