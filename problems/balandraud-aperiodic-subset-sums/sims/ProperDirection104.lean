import Lean
namespace ProperDirection104
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- The three sorted-length chain inequalities. These are unbounded integer
-- statements, not sampled h or cardinality ranges.
theorem fiveChainTop (h a b c : Int)
    (hh : 7 <= h) (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (ha' : a < h) (hb' : b < h) (hc' : c < h)
    (hbc : b <= c) (hca : c <= a)
    (hn : 19 <= a+2*b+2*c) (hn' : a+2*b+2*c <= 4*h) :
    2*(a+2*b+2*c)+2 <= min h (2*a-1) + 2*min h (a+c-1) +
      2*min h (a+b-1) + 2*min h (c+b-1) + 2*min h (2*b-1) := by
  omega

theorem fiveChainMiddle (h a b c : Int)
    (hh : 7 <= h) (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (ha' : a < h) (hb' : b < h) (hc' : c < h)
    (hba : b <= a) (hac : a <= c)
    (hn : 19 <= a+2*b+2*c) (hn' : a+2*b+2*c <= 4*h) :
    2*(a+2*b+2*c)+2 <= 2*min h (2*c-1) + min h (c+a-1) +
      3*min h (c+b-1) + min h (a+b-1) + 2*min h (2*b-1) := by
  omega

theorem fiveChainBottom (h a b c : Int)
    (hh : 7 <= h) (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (ha' : a < h) (hb' : b < h) (hc' : c < h)
    (hab : a <= b) (hbc : b <= c)
    (hn : 19 <= a+2*b+2*c) (hn' : a+2*b+2*c <= 4*h) :
    2*(a+2*b+2*c)+2 <= 2*min h (2*c-1) + 2*min h (c+b-1) +
      2*min h (c+a-1) + 2*min h (b+a-1) + min h (2*a-1) := by
  omega

-- Three occupied cosets. If both nonorigin fibers are single runs,
-- the origin double has at least a and at least min(h,2*b-1) points.
theorem threeChainOne (h a b : Int)
    (ha : 1 <= a) (hb : 1 <= b) (ha' : a < h) (hb' : b < h)
    (hn : 19 <= a+2*b) (hn' : a+2*b <= 2*h) :
    2*(a+2*b)+2 <= max a (min h (2*b-1)) +
       2*min h (a+b-1) + 2*min h (2*b-1) := by
  omega

-- Otherwise the origin is a single run and a longest run in either
-- of the two opposite fibers has length t >= ceil(b/2).
theorem threeChainTwo (h a b t : Int)
    (ha : 1 <= a) (hb : 1 <= b) (ha' : a < h) (hb' : b < h)
    (ht : b <= 2*t) (hn : 19 <= a+2*b) (hn' : a+2*b <= 2*h) :
    2*(a+2*b)+2 <= max (min h (2*a-1)) (min h (b+t-1)) +
       2*min h (a+b-1) + 2*min h (b+t-1) := by
  omega

-- The seven-coset untruncated chain. z1 >= average and z4 <= z1.
theorem sevenChain (z1 z2 z3 z4 z5 : Int)
    (h1 : z2 <= z1) (h2 : z3 <= z2) (h3 : z4 <= z3)
    (h4 : z5 <= z4) (h5 : 1 <= z5)
    (hn : 19 <= z1+z2+z3+z4+z5) :
    2*(z1+z2+z3+z4+z5)+2 <=
      5*z1+(z1+z2+z3+z4+z5)+z2+z3+2*z5-7 := by
  omega

-- The only possible small q=7 endpoint orders (k=9,11,23).
theorem smallSevenChain (h z1 z2 z3 z4 z5 : Int)
    (h1 : z2 <= z1) (h2 : z3 <= z2) (h3 : z4 <= z3)
    (h4 : z5 <= z4) (h5 : 1 <= z5) (hh : z1 < h)
    (cases : (h=13 ∧ z1+z2+z3+z4+z5=19) ∨
             (h=19 ∧ z1+z2+z3+z4+z5=23) ∨
             (h=79 ∧ z1+z2+z3+z4+z5=47)) :
    2*(z1+z2+z3+z4+z5)+2 <= min h (2*z1-1) +
      min h (z1+z2-1)+min h (z1+z3-1)+min h (z1+z4-1)+
      min h (z1+z5-1)+min h (z2+z5-1)+min h (z3+z5-1) := by
  omega

-- In the large q=7 case the h cap is irrelevant to all pair sums.
theorem sevenNoTruncation (k h : Int) (hk : 29 <= k)
    (hM : 7*h = k*k+k+1) : 2*(2*k+1) <= h := by
  have h1 := Int.mul_nonneg (show 0 <= k-29 by omega) (show 0 <= k+2 by omega)
  have he : (k-29)*(k+2)=k*k-27*k-58 := by grind
  rw [he] at h1
  omega

#print axioms smallSevenChain
#print axioms sevenNoTruncation
#print axioms fiveChainTop
#print axioms fiveChainMiddle
#print axioms fiveChainBottom
#print axioms threeChainOne
#print axioms threeChainTwo
#print axioms sevenChain
end ProperDirection104
