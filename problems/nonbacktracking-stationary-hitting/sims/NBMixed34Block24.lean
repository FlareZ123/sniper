import Lean

/- Scalar core and frozen large-order rational dual for the mixed {3,4}
   degree theorem. The graph/electrical/forest argument and finite LP
   certificates are analytic/exact-Python, not end-to-end Lean. -/
namespace NBMixed34Block24

def c : Rat := 10397/35340
def ell : Rat := 13163/35340
def eta : Rat := 1/100000
def g1 : Rat := ell
def g2 : Rat := 2*ell
def g3 : Rat := 3/4+ell-c

theorem bridge3 : 1-(1:Rat)/3=c+g2-g1 := by grind [c,ell,g1,g2]
theorem bridge4 : 1-(1:Rat)/4=c+g3-g1 := by grind [c,ell,g1,g3]
theorem subadditive_two : g1+g1=g2 := by grind [g1,g2]
theorem subadditive_three : g1+g2>=g3+eta := by decide +kernel
theorem cap_saturation : (621:Rat)/589-1=3*c-g3 := by grind [c,ell,g3]

theorem weighted_forest_algebra (p q : Rat) :
  3*(p*p+q*q)=(p+q)^2+2*(p*q+(p-q)^2) := by grind

theorem type_charge (p r : Rat) (h0 : 0<=p) (h1 : p<=r) :
  0<=p*r-p*p := by
  have h := Rat.mul_nonneg h0 (show 0<=r-p by grind)
  grind

theorem cut_packing (h n cnum : Rat) (h1 : h>=4*(n+1)-(n+cnum)) (h2 : cnum<=n) :
  n<=h/2-2 := by grind

theorem secant (w lo hi : Rat) (hl : lo<=w) (hh : w<=hi) :
  w*w<=(hi+lo)*w-hi*lo := by
  have h := Rat.mul_nonneg (show 0<=w-lo by grind) (show 0<=hi-w by grind)
  grind

def obj : List Rat := [-2/9, -517/3744, -5/48, 23/27, 7817/11232, 97/144, 5/54, 25/216, 5/36, -22177/35340, -4808/8835, -13163/35340, -13163/35340]
def rows : List (List Rat) := [
  [2, 1, 0, 0, 0, 0, 0, 0, 0, -3, 0, 1, 0],
  [0, 1, 2, 0, 0, 0, 0, 0, 0, 0, -4, 0, 1],
  [0, 0, 0, 1, 1, 1, 0, 0, 0, -1, -1, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
  [1/2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [-1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0],
  [0, 11/26, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0],
  [0, 0, 5/14, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 1, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 1],
  [0, 0, 0, 0, 0, 0, 1, 1, 1, -1/2, -3/10, -1, -3/5],
  [0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 0, 0, 0],
  [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 0]
]
def rhs : List Rat := [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def multipliers : List Rat := [-533417/6250000, -5274089/100000000, 34797899/50000000, -578437/25000000, 0, 2576439/50000000, 0, 0, 0, 0, 368229/100000000, 0, 933229/50000000, 0, 0, 12022431/100000000, 1043651/10000000, 0]
def coeffs : List Rat := (List.range 13).map (fun i =>
  (List.zipWith (fun row w => row[i]! * w) rows multipliers).sum)
def dualBound : Rat := (List.zipWith (· * ·) rhs multipliers).sum +
  2*(List.zipWith (fun c a => max 0 (c-a)) obj coeffs).sum

theorem nonnegative_ineq_multipliers : (multipliers.drop 4).all (fun x => 0<=x) = true := by decide +kernel
theorem exact_dual_value : dualBound = -279032127389/12059775000000 := by decide +kernel
theorem exact_dual_slack : dualBound <= -(23:Rat)/1000 := by decide +kernel
theorem foster_correction : multipliers[2]! >= (69:Rat)/100 := by decide +kernel
theorem maxroot : (17971:Rat)/8835 >= c+1/3+ell+g2 ∧
  (17971:Rat)/8835 >= c+1/3+g3 ∧
  (17971:Rat)/8835 >= c+1/4+2*ell+g2 ∧
  (17971:Rat)/8835 >= c+1/4+ell+g3 ∧
  (17971:Rat)/8835 >= c+1/4+(1+ell-c-1/5) := by grind [c,ell,g2,g3]
theorem large_cutoff (n : Rat) (h : 64<=n) :
  -(23:Rat)/1000*n-69/100+17971/8835 <= -eta*n := by
  have hc : 0<=(23:Rat)/1000-eta := by decide +kernel
  have hb : -(23:Rat)/1000*64-69/100+17971/8835 <= -eta*64 := by decide +kernel
  have h0 := Rat.mul_nonneg (show 0<=n-64 by grind) hc
  grind

#print axioms bridge3
#print axioms bridge4
#print axioms subadditive_two
#print axioms subadditive_three
#print axioms cap_saturation
#print axioms weighted_forest_algebra
#print axioms type_charge
#print axioms cut_packing
#print axioms secant
#print axioms nonnegative_ineq_multipliers
#print axioms exact_dual_value
#print axioms exact_dual_slack
#print axioms foster_correction
#print axioms maxroot
#print axioms large_cutoff
end NBMixed34Block24
