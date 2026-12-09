import Std

namespace AmbiguousFiber17

-- B: closed-prefix length at first ambiguous external opening.
-- I: total internal openings; A: ambiguous external openings.
-- e: external carry at that event.  Every A is a distinct external two.
theorem joint_budget (n I A B e : Nat)
    (hB : B <= n) (hA : A <= n-B) (hI : 2*I + 2*A + B <= 2*n)
    (he : e < B) (hAe : A <= e) (hDouble : 2*A + 2*I <= e+n) :
    2*A+1 <= n ∧ 2*I+3*A+1 <= 2*n ∧ 4*(I+A)+1 <= 3*n := by omega

-- A double with an internal positive close forces a new covered two
-- before the next mixed event.  With no root event, the only missing
-- charge can be the last such double.
theorem all_double_charge (I A u X : Nat)
    (hXI : u + X <= I+1)
    (hdebit : 2*A + 1 <= 2*u + X) : A <= I := by omega

-- First root (single): the earlier external-close doubles above j
-- are zero counts at the root event; the remaining r doubles spend
-- 2r-x external decrements before it.  A newly covered two pays each
-- exceptional internal close x.
theorem first_root_charge (I A e a r u x : Nat)
    (hTail : A <= a+r+e) (hGrowth : u+x <= I)
    (hTwo : 2*(e+a+r)+1 <= 2*u+x) : A <= I := by omega

theorem first_root_all_above (I A e a u : Nat)
    (hTail : A <= a+e) (hI : u <= I) (hGap : e+a <= u) : A <= I := by omega

-- Positive internal closes and opens exhaust the k=n-L internal
-- positive events.  External positive closes exhaust the complement
-- of external opens among the n external positives.
theorem external_closes_exact (n I U V : Nat)
    (hOpen : U+I=n) (hPositive : U+V=n) (hClose : V<=U) : V=I ∧ 2*I<=n := by omega

-- Every eligible positive label has no singleton to its right.
-- In its excursion d = carry at j + 2 * right twos; carry at j
-- is positive and no larger than the twos from the root to j.
theorem eligible_gap_twos (q d tl tr : Nat)
    (hq : 1 <= q) (hl : q <= tl) (hd : d=q+2*tr) :
    d+1 <= 2*(tl+tr) := by omega

theorem first_root_gap (n j e a d : Nat)
    (hcarry : e+2*a+j<=n+1)
    (hd : d+j=n+e) : 2*(e+a)<=d+1 := by omega

-- The integer check used in the explicit dense-range cutoff.
theorem cutoff_constant : 2175^2*5 < (76*64)^2 := by decide

theorem cutoff_constant_three : 9^2*3*87^2 < (86*16)^2 := by decide

theorem cutoff_constant_four : 128*87 < 79*9*16 := by decide

theorem rank_factor_base : 120*40^5 <= 5^5*21^5 := by decide

theorem exp_factor : 4*87^3 < 81*32^3 := by decide

#print axioms joint_budget
#print axioms all_double_charge
#print axioms first_root_charge
#print axioms first_root_all_above
#print axioms external_closes_exact
#print axioms eligible_gap_twos
#print axioms first_root_gap
#print axioms cutoff_constant
#print axioms cutoff_constant_three
#print axioms cutoff_constant_four
#print axioms rank_factor_base
#print axioms exp_factor

end AmbiguousFiber17
