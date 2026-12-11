import Std
set_option autoImplicit false
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace Q1Centered3
private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind
private theorem mul_mono {a b c d : Rat} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hab hc
  have hb : 0 ≤ b := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hcd hb
  grind

theorem isolated (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 38/125)
    (ha : alpha ≤ 751/1000) : 2*v*(alpha-v) < (1-v)*(1-2*v) := by
  have h1 : 0 ≤ (38/125-v)*(2251/500-4*(v+38/125)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 2*v*(751/1000-alpha) := Rat.mul_nonneg (by grind) (by grind)
  grind

def starMargin (x h alpha : Rat) : Rat :=
  (1-x)^2*(1-2*h)-2*h*(1-h)*(alpha-h)+2*h*(x-h)^2

theorem star_gate (x h alpha : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 9/20)
    (hh0 : 0 ≤ h) (hh : h ≤ 9/40) (ha : alpha ≤ 751/1000) :
    0 < starMargin x h alpha := by
  have h1 : 0 ≤ (9/20-x)*(2-x-9/20-4*h+4*h*h) :=
    Rat.mul_nonneg (by grind) (by grind [sq_nonneg h])
  have h2 : 0 ≤ 2*h*(1-h)*(751/1000-alpha) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h3 : 0 ≤ (31-40*h)*(9-40*h) := Rat.mul_nonneg (by grind) (by grind)
  have h4 : 2*h*(1-h) ≤ 1/2 := by grind [sq_nonneg (h-1/2)]
  unfold starMargin
  grind

theorem cubic_mono (h H : Rat) (hh : 0 ≤ h) (hH : h ≤ H) (hmax : H ≤ 7/25) :
    2*h*(1-h)*(751/1000-h) ≤ 2*H*(1-H)*(751/1000-H) := by
  have h1 : 0 ≤ (7/25-H)*(1751/500-3*(7/25+H)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 751/1000-1751/500*H+3*H*H := by grind
  have h3 : 0 ≤ (H-h)*(751/1000-1751/500*H+3*H*H) := Rat.mul_nonneg (by grind) h2
  have h4 : 0 ≤ (H-h)*(H-h)*(1751/1000-3*H) := Rat.mul_nonneg (sq_nonneg _) (by grind)
  have h5 : 0 ≤ (H-h)*(H-h)*(H-h) := Rat.mul_nonneg (sq_nonneg _) (by grind)
  grind

theorem coarse_gate (x h alpha X H : Rat) (hx0 : 0 ≤ x) (hx : x ≤ X)
    (hX : X ≤ 1) (hh0 : 0 ≤ h) (hh : h ≤ H) (hH : H ≤ 7/25)
    (ha : alpha ≤ 751/1000)
    (hmargin : (1-X)^2*(1-2*H) ≥ 2*H*(1-H)*(751/1000-H)) :
    2*h*(1-h)*(alpha-h) ≤ (1-x)^2*(1-2*h) := by
  have h1 := cubic_mono h H hh0 hh hH
  have h0 : 0 ≤ 2*h*(1-h)*(751/1000-alpha) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h2 : (1-X)*(1-X) ≤ (1-x)*(1-x) := mul_mono (by grind) (by grind) (by grind) (by grind)
  have h3 : (1-X)*(1-X)*(1-2*H) ≤ (1-x)*(1-x)*(1-2*h) :=
    mul_mono (by grind [sq_nonneg (1-X)]) (by grind) h2 (by grind)
  grind

def pathMargin (X H : Rat) : Rat := (1-X)^2*(1-2*H)-2*H*(1-H)*(751/1000-H)
theorem path_margins :
    pathMargin (17/50) (7/25) > 0 ∧
    pathMargin (471/1000) (3/25) > 0 ∧
    pathMargin (631/1000) (3/50) > 0 ∧
    pathMargin (751/2000) (1/4) > 0 ∧
    pathMargin (411/1000) (21/100) > 0 ∧
    pathMargin (541/1000) (251/2000) > 0 := by unfold pathMargin; grind

def matchN (x : Rat) : Rat := (1-2*x)*((197/100)*x+(124/125)*(1-x))
def matchD (x : Rat) : Rat := x*(2*x+(3/100)*(1-2*x))

theorem match_product (x y : Rat) (hx : 38/125 ≤ x) (hxy : x ≤ y)
    (hs : x+y = 751/1000) : matchD x * matchD y < matchN x * matchN y := by
  have hy : y = 751/1000-x := by grind
  subst y
  let z := x*(751/1000-x)
  have hxmax : x ≤ 751/2000 := by grind
  have hz : (38/125:Rat)*(447/1000) ≤ z := by
    have h1 : 0 ≤ (x-38/125)*(751/1000-x-38/125) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have hpos : 0 ≤ z := by grind
  have h2 : (38/125:Rat)*(447/1000)*((38/125)*(447/1000)) ≤ z*z :=
    mul_mono (by grind) (by grind) hz hz
  have he : matchN x * matchN (751/1000-x) - matchD x * matchD (751/1000-x) =
      (487000000*z*z+49421105750*z-6716862659)/7812500000 := by
    unfold matchD matchN z
    grind
  grind

theorem star_mean_constant : (1/3:Rat) + (1/2)*(1/3)^2*(9/10)^2 > 3/8 := by grind

theorem shore_centered_constant (d_inv D_inv ratio : Rat) (hd0 : 0 ≤ d_inv)
    (hd : d_inv ≤ 1/18) (hD : D_inv ≤ 1/18) (hr0 : 0 ≤ ratio)
    (hc : ratio ≤ (10/9)*D_inv) (t : Rat) (ht : 0 ≤ t) :
    1/10+(4/5)*d_inv+(9/2)*(1-2*d_inv)*t > ratio + 4*t := by
  have h1 : 0 ≤ ((9/2)*(1-2*d_inv)-4)*t := Rat.mul_nonneg (by grind) ht
  grind

theorem match_constants : (197/100:Rat) < 2*(124/125)*(1-2/(250*(2-751/1000))) ∧
    (249/1000:Rat)^2*(124/125)*250 > 2*(751/1000) := by grind

#print axioms isolated
#print axioms star_gate
#print axioms cubic_mono
#print axioms coarse_gate
#print axioms path_margins
#print axioms match_product
#print axioms star_mean_constant
#print axioms shore_centered_constant
#print axioms match_constants
end Q1Centered3
