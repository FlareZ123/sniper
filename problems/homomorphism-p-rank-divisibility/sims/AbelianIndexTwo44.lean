import Std
namespace AbelianIndexTwo44

-- In the nontrivial high-order case: u=log|K|, w=log|K[2^s]|,
-- l=rank K, r=rank A, a=log|A|.
theorem small_rank_even_region (s l r u w : Nat)
    (hl : l<s) (hr : r≤2*l) (hu : l+s≤u) (hw : l+s-1≤w) :
    2*r < r+u+1 ∧ 2*r < u+w := by omega

theorem first_odd_lower (s l u w : Nat)
    (hl : s≤l) (hu : l+s≤u) (hw : l+s-1≤w) : 4*s-1≤u+w := by omega

-- An odd value 2*m+1 from the last monomial forces r,u >= m+1.
theorem minimum_order_direct (s l r u w a m : Nat)
    (hv : u+w=2*m+1) (_huw : w<u) (hr : m+1≤r)
    (hu : l+s≤u) (_hw : l+s-1≤w) (_hs : 2≤s)
    (ha : u+r≤a+l) : m+s+2≤a+1 := by omega

-- The only equal-leading-power cancellation has r=m, u>r.
theorem minimum_order_cancellation (s l r u w a m : Nat)
    (hv : u+w=2*r) (hr : r=m) (hru : r<u)
    (_hu : l+s≤u) (_hw : l+s-1≤w) (_hs : 2≤s)
    (ha : u+r≤a+l) : m+s+2≤a+1 := by omega

theorem witness_order (s j : Nat) (hs : 2≤s) :
    (s+1)+1+2*(s-1)+1+j = (2*s-1+j)+s+2 := by omega

theorem witness_valuation (n : Nat) :
    2^(n+1)+2^(n+2)+2^n = 7*2^n := by
  simp [Nat.pow_succ]; omega

#print axioms small_rank_even_region
#print axioms first_odd_lower
#print axioms minimum_order_direct
#print axioms minimum_order_cancellation
#print axioms witness_order
#print axioms witness_valuation
end AbelianIndexTwo44
