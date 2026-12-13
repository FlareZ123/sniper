import Std
namespace KummerBands9

-- The exact zero count: n is the outer counting index, m the band number,
-- and f the number of failed eligible lobes. n-m-1 is even.
theorem pair_census (m n f : Nat)
    (hn : m+1 ≤ n) (hp : (n-m-1)%2=0) (hf : f ≤ (n-m-1)/2) :
    n - (1 + m%2 + 2*((n-m-1)/2-f)) = 2*(m/2+f) := by
  omega

theorem eligible_first (m k : Nat) (hk : m+1 ≤ k) (hp : k%2=m%2) :
    m+2 ≤ k := by omega

theorem eligible_index (m j : Nat) : (m+2+2*j)%2=m%2 := by omega

theorem baseline_positive (m : Nat) (hm : 2 ≤ m) : 1 ≤ m/2 := by omega

-- The two-factor lobe bound before division by 4a.
theorem pair_product_identity (a u : Int) :
    (a-1)^2-4*(u-1)*(a-u) = (2*u-a-1)^2 := by grind

-- Monotonicity of the positive-axis product factor by cross multiplication.
theorem positive_factor_cross (x y c r : Int) :
    (y+r)*(x+c*r)-(x+r)*(y+c*r) = (y-x)*(c-1)*r := by grind

theorem positive_factor_cross_pos (x y c r : Int) (hxy : x < y) (hc : 1 < c) (hr : 0 < r) :
    (x+r)*(y+c*r) < (y+r)*(x+c*r) := by
  have h := positive_factor_cross x y c r
  have hpos : 0 < (y-x)*(c-1)*r :=
    Int.mul_pos (Int.mul_pos (by omega) (by omega)) hr
  omega

-- Laguerre inequality obstruction for c>a^2, after clearing positive
-- denominators. No hypothesis about the remaining zeros is needed.
theorem laguerre_numerator (a c : Int) :
    (c-a^2)-2*(c-a) = 2*a-a^2-c := by grind

theorem laguerre_numerator_neg (a c : Int) (ha : 1 < a) (hc : a^2 < c) :
    2*a-a^2-c < 0 := by
  have h : 0 < a*(a-1) := Int.mul_pos (by omega) (by omega)
  rw [Int.mul_sub, Int.mul_one] at h
  have hh : a^2=a*a := by grind
  omega

-- Exact m=1, a=9/8, c=(a+a^2)/2: a strict failed-lobe upper bound.
def finiteD (q : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun x j => x*(1-q^(j+1))) 1

def firstM1Bound (a c : Rat) (n : Nat) : Rat :=
  let q := 1/a
  (a^3-1)*(a^2-1)*(a-1)^2*a^4*finiteD q n /
    (4*a*(c-1)*(c*q-1)*(1-c*q^2)*(1-q)^2*(1-q^2))

theorem m1_parameter : (9:Rat)/8 < 153/128 ∧ 153/128 < ((9:Rat)/8)^2 := by
  decide +kernel

theorem m1_failed_lobe_bound : firstM1Bound (9/8) (153/128) 4 = 394652909/424673280 := by
  decide +kernel

theorem m1_failed_lobe : firstM1Bound (9/8) (153/128) 4 < 1 := by
  decide +kernel

#print axioms pair_census
#print axioms eligible_first
#print axioms eligible_index
#print axioms baseline_positive
#print axioms pair_product_identity
#print axioms positive_factor_cross
#print axioms positive_factor_cross_pos
#print axioms laguerre_numerator
#print axioms laguerre_numerator_neg
#print axioms m1_parameter
#print axioms m1_failed_lobe_bound
#print axioms m1_failed_lobe
end KummerBands9
