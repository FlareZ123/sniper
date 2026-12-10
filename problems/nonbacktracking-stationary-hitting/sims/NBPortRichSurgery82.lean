import Lean

/- Scalar companion for port-rich and articulation-rich kernel surgery. -/
namespace NBPortRichSurgery82

def lam : Rat := 1/6
def h (x : Rat) : Rat := lam*x*x+(1-lam)*(x*x+(1-x)*(1-x))/2

theorem h_leaf : h 1 = 7/12 := by unfold h lam; grind

theorem h_lower (x : Rat) : 35/144 <= h x := by
  unfold h lam
  by_cases hx : 0<=x-5/12
  · have hs := Rat.mul_nonneg hx hx
    grind
  · have hs := Rat.mul_nonneg (show 0<=5/12-x by grind) (show 0<=5/12-x by grind)
    grind

theorem h_two (x : Rat) (hx : 0<=x) : 5/12-x*(1-x) <= h x := by unfold h lam; grind

theorem suppression_reserve (v J : Rat) (hv : v<=2) (hJ : 0<=J) :
    5/12*v <= (5/12-J/2)*v+J := by
  have hh := Rat.mul_nonneg hJ (show 0<=2-v by grind)
  grind

-- The exact group-bound combining identity, after clearing denominators.
theorem group_product_bound (p q : Rat) (hp : 1<=p) (hq : 1<=q) :
    0 <= 2*(p+1)*(q+1)*(p+q+1)-3*((p+q+2)*(p+q+1)-(p+1)*(q+1)) := by
  have hp0 : 0<=p-1 := by grind
  have hq0 : 0<=q-1 := by grind
  have hp2 := Rat.mul_nonneg hp0 hp0
  have hq2 := Rat.mul_nonneg hq0 hq0
  have hpq := Rat.mul_nonneg hp0 hq0
  have hp2q := Rat.mul_nonneg hp2 hq0
  have hpq2 := Rat.mul_nonneg hp0 hq2
  grind

-- With universal ratio at most 2, the group-combining slack is at least 1/4.
theorem group_combine_slack (C z : Rat) (hC : 0<=C) (hC2 : C<=9/8) (hz : z<=2/3) :
    1/4 <= 1-C*z := by
  have a := Rat.mul_nonneg hC (show 0<=2/3-z by grind)
  grind

-- Ratio = 3(d-1)/(2d-3) from endpoint resistances.
theorem ratio_d3 (d : Rat) (hd : 3<=d) : 3*(d-1)<=2*(2*d-3) := by grind
theorem ratio_d5 (d : Rat) (hd : 5<=d) : 7*3*(d-1)<=12*(2*d-3) := by grind
theorem ratio_d6 (d : Rat) (hd : 6<=d) : 3*3*(d-1)<=5*(2*d-3) := by grind

theorem kantorovich2 (m s : Rat) : 3*s*m-2*m*m <= (9/8)*s*s := by
  by_cases hs : 0<=3*s-4*m
  · have hh := Rat.mul_nonneg hs hs
    grind
  · have hh := Rat.mul_nonneg (show 0<=4*m-3*s by grind) (show 0<=4*m-3*s by grind)
    grind

theorem kantorovich12_7 (m s : Rat) : (19/7)*s*m-(12/7)*m*m <= (13/12)*s*s := by
  by_cases hs : 0<=19*s-24*m
  · have hh := Rat.mul_nonneg hs hs
    have hs2 := Rat.mul_nonneg (show 0<=s*s by
      by_cases x : 0<=s
      · exact Rat.mul_nonneg x x
      · have y := Rat.mul_nonneg (show 0<=-s by grind) (show 0<=-s by grind)
        grind) (show (0:Rat)<=1/112 by grind)
    grind
  · have hh := Rat.mul_nonneg (show 0<=24*m-19*s by grind) (show 0<=24*m-19*s by grind)
    have hs2 := Rat.mul_nonneg (show 0<=s*s by
      by_cases x : 0<=s
      · exact Rat.mul_nonneg x x
      · have y := Rat.mul_nonneg (show 0<=-s by grind) (show 0<=-s by grind)
        grind) (show (0:Rat)<=1/112 by grind)
    grind

theorem kantorovich5_3 (m s : Rat) : (8/3)*s*m-(5/3)*m*m <= (16/15)*s*s := by
  by_cases hs : 0<=4*s-5*m
  · have hh := Rat.mul_nonneg hs hs
    grind
  · have hh := Rat.mul_nonneg (show 0<=5*m-4*s by grind) (show 0<=5*m-4*s by grind)
    grind

def C (d : Rat) : Rat := if d<=4 then 9/8 else if d=5 then 13/12 else 16/15
def k (delta : Rat) : Rat := if delta=1 then 7/12 else if delta=2 then 5/12 else 35/144
def g (d delta : Rat) : Rat := 1/delta-1/d-(if delta=1 then 1/3 else 0)
def v (d O : Rat) : Rat := 1-C d/(O+1)

-- All d<=7 with delta<=3 and the listed eligibility thresholds.
theorem small_3_1 : g 3 1+1/100000 <= k 1*v 3 (3-1) := by simp [g, k, v, C] <;> grind
theorem small_3_2 : g 3 2+1/100000 <= k 2*v 3 (3-2) := by simp [g, k, v, C] <;> grind
theorem small_4_1 : g 4 1+1/100000 <= k 1*v 4 (4-1) := by simp [g, k, v, C] <;> grind
theorem small_4_2 : g 4 2+1/100000 <= k 2*v 4 (4-2) := by simp [g, k, v, C] <;> grind
theorem small_4_3 : g 4 3+1/100000 <= k 3*v 4 (4-3) := by simp [g, k, v, C] <;> grind
theorem small_5_2 : g 5 2+1/100000 <= k 2*v 5 (5-2) := by simp [g, k, v, C] <;> grind
theorem small_5_3 : g 5 3+1/100000 <= k 3*v 5 (5-3) := by simp [g, k, v, C] <;> grind
theorem small_6_3 : g 6 3+1/100000 <= k 3*v 6 (6-3) := by simp [g, k, v, C] <;> grind
theorem small_7_3 : g 7 3+1/100000 <= k 3*v 7 (7-3) := by simp [g, k, v, C] <;> grind

theorem small_5_4 : g 5 4+1/100000 <= k 4*v 5 (5-4) := by simp [g, k, v, C] <;> grind

-- Delta=4, d<=105; O=d-4<=101. Strict positivity after clearing denominators.
theorem delta4_numerator (O : Rat) (hO : 1<=O) (hO2 : O<=101) :
    0 < -60*O*O+6100*O-560 := by
  by_cases h : 15<=O
  · have h1 := Rat.mul_nonneg (show 0<=O by grind) (show 0<=101-O by grind)
    grind
  · have h1 := Rat.mul_nonneg (show 0<=O by grind) (show 0<=15-O by grind)
    grind

-- Delta>=5: use the universal C=9/8 and compare denominator delta*d to 5*(5+O).
theorem delta5_numerator (O : Rat) (hO : 1<=O) :
    0 < 248*O*O+5673*O-875 := by
  have h1 := Rat.mul_nonneg (show 0<=O by grind) (show 0<=O by grind)
  grind

theorem delta5_denominator (delta O : Rat) (hd : 5<=delta) (hO : 0<=O) :
    5*(5+O) <= delta*(delta+O) := by
  have h1 := Rat.mul_nonneg (show 0<=delta-5 by grind) (show 0<=delta+5+O by grind)
  grind

#print axioms h_leaf
#print axioms h_lower
#print axioms h_two
#print axioms suppression_reserve
#print axioms group_product_bound
#print axioms group_combine_slack
#print axioms ratio_d3
#print axioms ratio_d5
#print axioms ratio_d6
#print axioms kantorovich2
#print axioms kantorovich12_7
#print axioms kantorovich5_3
#print axioms small_3_1
#print axioms small_3_2
#print axioms small_4_1
#print axioms small_4_2
#print axioms small_4_3
#print axioms small_5_2
#print axioms small_5_3
#print axioms small_6_3
#print axioms small_7_3
#print axioms small_5_4
#print axioms delta4_numerator
#print axioms delta5_numerator
#print axioms delta5_denominator
end NBPortRichSurgery82
