import Std

namespace MinimaxMoment114

def M (b : Rat) : Rat := 1/2+b+3/2*b^2
def L (b : Rat) : Rat := 7/2+15/2*b
def Q (b : Rat) : Rat := 1/4+25/4*b+81/4*b^2+105/4*b^3+15*b^4
def P (b : Rat) : Rat := 12*b^4-3*b^3-15*b^2-3*b+1

theorem third_identity (b : Rat) :
  3/2*(1+b)^2-2*(1+b)+1 = M b := by
  unfold M
  grind

theorem fifth_identity (b t : Rat) :
  15/2*(1+b)*(1+3*b+3*M b+t)-15*(1+b)^4-1-4*b-6*M b-4*t = L b*t-Q b := by
  unfold M L Q
  grind

theorem factor_obstruction (b : Rat) :
  M b^3 - M b^2 * L b * b + Q b * b^2 = (b+1)^2*P b/8 := by
  unfold M L Q P
  grind

theorem slope_factor (b : Rat) : 2*M b-b*L b = (1-3*b)*(2+3*b)/2 := by
  unfold M L
  grind

theorem poly_difference (b r : Rat) :
  P b-P r=(r-b)*(3+15*(b+r)+3*(b^2+b*r+r^2)-12*(b^3+b^2*r+b*r^2+r^3)) := by
  unfold P
  grind

theorem endpoint_positive : 0 < P (7/40) := by unfold P; grind

theorem small_atom_constants :
  (7/40 : Rat)^2 / M (7/40) = 98/2307 ∧
  1-(7/40 : Rat)^2 / (M (7/40)+7/40) = 2769/2867 := by unfold M; grind

theorem power2_le (b r : Rat) (h0 : 0 ≤ b) (h1 : b ≤ r) (hr : 0 ≤ r) : b^2 ≤ r^2 := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 hr
  grind

theorem positive_small (b : Rat) (h0 : 0 ≤ b) (h1 : b ≤ 7/40) : 0 < P b := by
  let r : Rat := 7/40
  have hr : 0 ≤ r := by unfold r; grind
  have hbr : b ≤ r := h1
  have hb2 := Rat.pow_nonneg (n := 2) h0
  have hr2 := Rat.pow_nonneg (n := 2) hr
  have h2 := power2_le b r h0 hbr hr
  have h3a := Rat.mul_le_mul_of_nonneg_right h2 h0
  have h3b := Rat.mul_le_mul_of_nonneg_left hbr hr2
  have h3c := Rat.mul_le_mul_of_nonneg_right h2 hr
  have h3 : b^3 ≤ r^3 := by grind
  have hbr0 : 0 ≤ b*r := Rat.mul_nonneg h0 hr
  have hsum : 0 ≤ 3+15*(b+r)+3*(b^2+b*r+r^2)-12*(b^3+b^2*r+b*r^2+r^3) := by
    have hR : 0 < 3-48*r^3 := by unfold r; grind
    grind
  have hdiff : 0 ≤ r-b := by grind
  have hprod := Rat.mul_nonneg hdiff hsum
  have heq := poly_difference b r
  have he : 0 < P r := endpoint_positive
  grind

def expUpper (x : Rat) : Rat :=
  1+x+x^2/2+x^3/6+x^4/24+x^5/120+x^6/720+(x^7/5040)/(1-x/8)

theorem exponential_certificate : expUpper (2769/2867) < 263/100 ∧
  (1-98/2307 : Rat)*(263/100) < 63/25 := by
  unfold expUpper
  grind

#print axioms third_identity
#print axioms fifth_identity
#print axioms factor_obstruction
#print axioms slope_factor
#print axioms poly_difference
#print axioms endpoint_positive
#print axioms small_atom_constants
#print axioms positive_small
#print axioms exponential_certificate
end MinimaxMoment114
