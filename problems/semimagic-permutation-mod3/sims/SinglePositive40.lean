import Std

/-! Arithmetic core of Agent 10's single-positive-template extension.
The combinatorial rounding, capacitated bipartite flow, and matching decomposition
are proved in the companion manuscript.  All variables here are unbounded. -/
namespace SinglePositive40

theorem ordinary_margin (h n p q z zC L e : Int)
    (hh : 3 <= h) (_hp : 0 <= p) (hq : 0 <= q) (hz : 0 <= z)
    (hs : p + q + z = n) (hL : q + 2*z = 3*L + 2)
    (hzC : z-1 <= zC) (he0 : 0 <= e) (he : e = min zC L)
    (hne : q ≠ 0 ∨ z ≠ 1) :
    2*p + h*(q+e) >= 2*(n-4)+2*h := by
  have htarget : (h-2)*q + h*e - 2*z >= 2*h-8 := by
    by_cases hz0 : z = 0
    · have hq2 : q >= 2 := by omega
      have hn1 : 0 <= (h-2)*(q-2) := Int.mul_nonneg (by omega) (by omega)
      have hn2 : 0 <= h*e := Int.mul_nonneg (by omega) he0
      grind
    · have hz1 : z >= 1 := by omega
      have he2 : 3*e >= 2*z-2 := by
        rw [he]
        omega
      have hnE : 0 <= h*(3*e-2*z+2) := Int.mul_nonneg (by omega) (by omega)
      by_cases hq0 : q = 0
      · have hz4 : z >= 4 := by rcases hne with hqne | hzne <;> omega
        have hnZ : 0 <= (2*h-6)*(z-4) := Int.mul_nonneg (by omega) (by omega)
        grind
      · by_cases hq1 : q = 1
        · have hz2 : z >= 2 := by omega
          have he3 : 3*e >= 2*z-1 := by rw [he]; omega
          have hnE3 : 0 <= h*(3*e-2*z+1) := Int.mul_nonneg (by omega) (by omega)
          have hnZ : 0 <= (2*h-6)*(z-2) := Int.mul_nonneg (by omega) (by omega)
          grind
        · have hq2 : q >= 2 := by omega
          have hnQ : 0 <= (h-2)*(q-2) := Int.mul_nonneg (by omega) (by omega)
          have hnZ : 0 <= (2*h-6)*(z-1) := Int.mul_nonneg (by omega) (by omega)
          grind
  grind

-- The nonexceptional surplus, after denominator 3h is cleared.
theorem ordinary_slack (n h : Int) (hrange : 2*n >= 5*h+10) :
    2*(n-4)-5*h >= 2 := by omega

-- A singleton exceptional row can be favored at a cost at most 2/(3h).
theorem singleton_transfer (n h : Int) (hh : h >= 3) (hn : n >= h)
    (hrange : 2*n >= 5*h+10) (hd : 7*h-2*(n-1) >= 0) :
    n*(7*h-2*(n-1)) <= 2*(n-1)*(h-1) := by
  have hbound : 7*h-2*(n-1) <= 2*h-8 := by omega
  have hprod : 0 <= n*(2*h-8-(7*h-2*(n-1))) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Two exceptional rows need only their aggregate demand plus one.
theorem pair_transfer (n h : Int) (hh : h >= 3) (hn : n >= h)
    (hrange : 2*n >= 5*h+10) (hd : 11*h-4*(n-1) >= 0) :
    n*(11*h-4*(n-1)) <= (n-1)*(h-2) := by
  have hbound : 11*h-4*(n-1) <= h-16 := by omega
  have hprod : 0 <= n*(h-16-(11*h-4*(n-1))) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Three or more exceptional rows already have sufficient aggregate surplus.
theorem many_exceptional (n h t : Int) (hh : h >= 3) (ht : t >= 3)
    (hrange : 2*n >= 5*h+10) :
    t*(2*(n-1)-4*h) >= 3*h := by
  have h1 : 2*(n-1)-4*h >= h+8 := by omega
  have h2 : 0 <= t*(2*(n-1)-4*h-h) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 <= (t-3)*h := Int.mul_nonneg (by omega) (by omega)
  grind

-- For p>0, the positive quota in C has expected size (p+2)/3;
-- even after prioritizing either one or two distinguished positive items,
-- at least 2/3 marginal can be supplied to each.
-- We encode expectations with denominator three.
theorem quota_case0 (s r : Int) (_hs : 0 <= s) (hr : 1 <= r ∧ r <= 2)
    (hrp : r <= 3*s+1) : 3*min (s+1) r >= 2*r := by omega

theorem quota_case1 (s r : Int) (_hs : 0 <= s) (hr : 1 <= r ∧ r <= 2)
    (_hrp : r <= 3*s+2) : 2*min (s+2) r + min s r >= 2*r := by omega

theorem quota_case2 (s r : Int) (hs : 1 <= s) (hr : 1 <= r ∧ r <= 2)
    (_hrp : r <= 3*s) : min (s+2) r + 2*min s r >= 2*r := by omega

-- Negative-flip capacities, excluding distinguished column B.
theorem negative_row_cap (p q qC b : Int) (hp : 0 <= p)
    (hqC : q-1 <= qC) (hb : 3*b = q-p-4) : 3*b <= qC := by omega

theorem negative_col_cap (g h p q c : Int) (hgh : g-4 >= h)
    (hp : p <= h) (hc : 3*c = g-4-p+q) : 3*c >= q := by omega

-- B has a positive-only quota.  It allows marginal at least 2/3.
theorem distinguished_cap (g h p q z c : Int) (hgh : g >= h)
    (hz : 0 <= z) (hp : 0 <= p) (hs : p+q+z=h)
    (hc : 3*c = p-q+g+4) : 3*min p c >= 2*p := by omega

-- Signed residual row masses. For d>0, v counts zero down-flips.
theorem residual_positive (k p q z d L v : Int)
    (hs : p+q+z=3*k) (hd : 3*d=p-q+4)
    (hL : 3*L=q+2*z-2) (hv : v <= L) :
    p-d+v <= 2*k-2 := by omega

theorem residual_negative (k p q z b : Int) (hp : 0 <= p)
    (hz : 0 <= z) (hs : p+q+z=3*k) (hb : 3*b=q-p-4) :
    p+2*b <= 2*k-2 := by omega

-- Completion of template columns; S is -4.
theorem template_B_range (g h R a : Int) (hgh : g-4 >= h)
    (hlo : R >= -g-4) (hhi : R <= h) (ha : 3*a=g+R+4) :
    0 <= a ∧ a <= g := by omega

theorem template_C_range (g h P N f : Int) (hgh : g-4 >= h)
    (hp : 0 <= P) (_hn : 0 <= N) (hm : P+2*N <= 2*h+2)
    (hhi : P-N <= g-4) (hf : 3*f=g-4-(P-N)) :
    0 <= f ∧ f <= g := by omega

theorem template_B_mass (k g h P N a : Int) (hs : g+h=3*k)
    (hm : 2*P+N <= 2*h-2) (ha : 3*a=g+P-N+4) :
    P+g-a <= 2*k-2 := by omega

theorem template_C_mass (k g h P N f : Int) (hs : g+h=3*k)
    (hm : P+2*N <= 2*h+2) (hf : 3*f=g-4-(P-N)) :
    P+2*f <= 2*k-2 := by omega

theorem template_row (k a f : Int) (ha : 0 <= a ∧ a <= 1)
    (hf : f-a=k-2) :
    1-a+2*f <= 2*k-2 ∧ 1-a+2*f-(2*a+(3*k-1-f)) = -4 := by omega

#print axioms ordinary_margin
#print axioms ordinary_slack
#print axioms singleton_transfer
#print axioms pair_transfer
#print axioms many_exceptional
#print axioms quota_case0
#print axioms quota_case1
#print axioms quota_case2
#print axioms negative_row_cap
#print axioms negative_col_cap
#print axioms distinguished_cap
#print axioms residual_positive
#print axioms residual_negative
#print axioms template_B_range
#print axioms template_C_range
#print axioms template_B_mass
#print axioms template_C_mass
#print axioms template_row
end SinglePositive40
