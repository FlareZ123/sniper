import Lean

namespace WeightedResidual100

-- Exact integer arithmetic used by the protected-residual construction.
theorem reserve_complement (pre R S E W : Nat)
    (hpre : pre = R + W) (hR : R = S + E) :
    pre - S = E + W := by omega

theorem stock_expand (x y : Nat) :
    x + 2*x + (y + 2*y) = 3*(x+y) := by omega

theorem residual_deficit (k H d H' : Nat)
    (h : k <= H + d) (hg : H' >= H + 1) :
    k+1 <= H'+d := by omega

theorem threshold_split (W unit high low : Nat)
    (hW : W = high * unit + low) (hlow : low < unit) :
    high * unit <= W ∧ W < (high+1)*unit := by
  constructor
  · omega
  · rw [Nat.add_mul, Nat.one_mul]
    omega

theorem critical_count (n j M c r0 rj s z : Nat)
    (hz : z <= n) (hR : rj <= M) (hS : c*j <= s)
    (ht : 2*z + 2*rj = 2*r0 + s) : c*j <= 2*n+2*M := by omega

theorem small_run_length (t X x4 y4 : Nat)
    (hg : y4 >= x4+t) (hbound : y4 <= 4*X) : t <= 4*X := by omega

theorem marker_reserve (N K j b : Nat) (hj : j <= K) (hb : b <= K)
    (hN : N >= K+2^(K+1)) : N-j >= 2^(b+1) := by
  have hpow : 2^(b+1) <= 2^(K+1) := Nat.pow_le_pow_right (by decide) (by omega)
  omega

#print axioms reserve_complement
#print axioms stock_expand
#print axioms residual_deficit
#print axioms threshold_split
#print axioms critical_count
#print axioms small_run_length
#print axioms marker_reserve
end WeightedResidual100
