import Std
namespace GlobalEven42

-- The high-V cubic exponent decreases away from U of order h.
theorem highV_expansion (n rho alpha beta : Rat) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+(7-2*rho)*(alpha-beta) =
    2*n-4+rho-(n-8+2*rho)*alpha-(n+4-rho)*beta := by grind

-- Both low-V terminal-count bounds decay at least as quickly in alpha.
theorem lowV_single_expansion (n rho alpha beta : Rat) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+(alpha-beta)+(2-rho)*alpha =
    2*n-4+rho-(n-4+rho)*alpha-(n-2+rho)*beta := by grind

theorem lowV_multiple_expansion (n rho alpha beta : Rat) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+3*(alpha-beta)+(1-rho)*alpha =
    2*n-4+rho-(n-5+rho)*alpha-(n+rho)*beta := by grind

theorem complement_decay (n rho alpha delta beta : Rat)
    (hn : 8 ≤ n) (hr : 0 < rho) (hr' : rho < 1)
    (_hd : 0 ≤ delta) (ha : delta ≤ alpha) (hb : 0 ≤ beta) :
    2*n-4+rho-(n-8+2*rho)*alpha-(n+4-rho)*beta ≤
    2*n-4+rho-(n-8+2*rho)*delta := by
  have h1 := Rat.mul_nonneg (show 0 ≤ n-8+2*rho by grind) (show 0 ≤ alpha-delta by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ n+4-rho by grind) hb
  grind

theorem lowV_decay (n rho alpha delta beta : Rat)
    (hn : 8 ≤ n) (hr : 0 < rho) (hr' : rho < 1)
    (hd : 0 ≤ delta) (ha : delta ≤ alpha) (hb : 0 ≤ beta) :
    2*n-4+rho-(n-5+rho)*alpha-(n+rho)*beta ≤
    2*n-4+rho-(n-8+2*rho)*delta := by
  have h1 := Rat.mul_nonneg (show 0 ≤ n-5+rho by grind) (show 0 ≤ alpha-delta by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 3-rho by grind) hd
  have h3 := Rat.mul_nonneg (show 0 ≤ n+rho by grind) hb
  grind

-- A positive saving on the top scale follows from B*delta < rho/2.
theorem top_scale (n rho B delta : Rat) (h : 2*B*delta ≤ rho) :
    2*n-4+B*delta ≤ 2*n-4+rho-rho/2 := by grind

-- rho > 1/8 is enough to beat the inherited two-minimum loss 1/n.
theorem pair_gap (n rho eta : Rat) (hn : 8 ≤ n) (hr : 1/8 < rho)
    (heta : n*eta ≤ 1) : eta < rho := by
  have h1 := Rat.mul_pos (show 0 < n by grind) (show 0 < rho-1/8 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ n-8 by grind) (show 0 ≤ (1:Rat)/8 by grind)
  have h3 : 1 < n*rho := by grind
  by_cases h : eta < rho
  · exact h
  · have h4 := Rat.mul_nonneg (show 0 ≤ n by grind) (show 0 ≤ eta-rho by grind)
    grind

-- The higher-rank contribution is smaller at the necessary exponent already.
theorem high_rank_gap (n r : Rat) (hn : 8 ≤ n) (hr : 3 ≤ r) :
    r*(n-1)-(r-1)*(2*n-4) ≤ 5-n := by
  have h1 := Rat.mul_nonneg (show 0 ≤ r-3 by grind) (show 0 ≤ n-3 by grind)
  grind

#print axioms highV_expansion
#print axioms lowV_single_expansion
#print axioms lowV_multiple_expansion
#print axioms complement_decay
#print axioms lowV_decay
#print axioms top_scale
#print axioms pair_gap
#print axioms high_rank_gap
end GlobalEven42
