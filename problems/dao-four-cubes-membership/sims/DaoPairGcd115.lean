import Lean

namespace DaoPairGcd115

-- The high-degree saturation cutoff for a pair of residual degrees r1,r2.
theorem saturation_cutoff (r1 r2 b c d t : Int)
    (ht : t = 2*(r1+r2)+d+2*(b+c))
    (hbc : b <= c) (h : r1+r2-2 <= d+2*b-c) :
    3*(r1+r2)-2 <= t-3*b ∧ 3*(r1+r2)-2 <= t-3*c := by omega

theorem common_saturation (q d : Int) (h : 3*d > q-3) :
    6*(q-d)-2 <= (8*q-3*d)-3*q := by omega

-- A factor of degree d in one pair forces the two other coefficient degrees
-- to q-3-3d. The strict external-component bound is exactly 9d>4q-24.
theorem pair_degree_budgets (q d : Int) (hq : 3 <= q) (hd : 0 <= d)
    (he : 0 <= q-3-3*d) (h : 9*d > 4*q-24) :
    3*(q-d) > q-3 ∧
    2*(4*q-3-3*d) > 3*(4*q-12-6*d) ∧
    (4*q-3-3*d)+3 > 2*(4*q-12-6*d) ∧
    4*(4*q-2*d)-3*(4*q-3-3*d)+6 > 2*(4*q-12-6*d) := by omega

theorem remove_coeff_gcd (n e s h : Int) (hh : 0 <= h)
    (h1 : 2*n > 3*e) (h2 : n+3 > 2*e)
    (h3 : 4*s-3*n+6 > 2*e) :
    2*(n-h) > 3*(e-4*h) ∧ (n-h)+3 > 2*(e-4*h) ∧
    4*s-3*(n-h)+6 > 2*(e-4*h) := by omega

-- Each A-positive row with reduced weighted valuation zero has V=0.
theorem zero_weight_row (a l k : Int) (ha : 1 <= a) (hl : 0 <= l)
    (hk : k=3*a+l) : 2*a-k <= 0 := by omega

-- Local cost when all four reduced weighted valuations vanish.
theorem all_zero_cost (k ell sigma : Int) (hk : 3 <= k)
    (he : 2*k <= ell) (hs : sigma <= 3) : k+sigma <= ell := by omega

-- Unique positive-weight grouping has at least one A-free coefficient j.
theorem simple_cost (k l : Int) (h : k < l) : k+1 <= l := by omega

theorem unequal_cost (k l p o : Int) (hk : 0 <= k)
    (hp : p <= l-k) (ho : o <= p-1) : k+2*o <= 2*l := by omega

theorem equal_cost (a l li k o : Int) (ha : 1 <= a) (hli : 0 <= li)
    (hk : 0 <= k) (hkl : k < l) (heq : 3*a+li=l)
    (ho : o <= max (2*a-k) 0) : k+2*o <= 2*l := by omega

-- Jacobian degrees, after multiplying the repeated-factor bound by two.
theorem jacobian_budget (n g s sigma o v j : Int)
    (hv : v >= 2*s-2*g) (hj : j=3*(n-g-1))
    (hlcm : 2*j >= 2*v+3*(n-g)-sigma-2*o) :
    g+sigma+2*o >= 4*s-3*n+6 := by omega

theorem septic_pair : (9:Int)*1 > 4*7-24 := by decide
theorem octic_pair : (9:Int)*1 > 4*8-24 := by decide

#print axioms saturation_cutoff
#print axioms common_saturation
#print axioms pair_degree_budgets
#print axioms remove_coeff_gcd
#print axioms zero_weight_row
#print axioms all_zero_cost
#print axioms simple_cost
#print axioms unequal_cost
#print axioms equal_cost
#print axioms jacobian_budget
#print axioms septic_pair
#print axioms octic_pair
end DaoPairGcd115
