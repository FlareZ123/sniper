import Std
namespace AngleMargin44
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- Rational skeleton of the cap and integrated margin. The real beta integral
-- and logarithmic concavity bridge are in the accompanying manuscript.
def A (r : Rat) : Rat := (1-r)/(1+r)
def B (r : Rat) : Rat := 2*r/(1+r)^2
def C (r : Rat) : Rat := 2*r^2/(1+r)^2

theorem cap_transform_sum (r : Rat) (hr : 0 < r) :
    A r + B r + C r = 1 := by unfold A B C; grind

theorem even_cap_margin (a e j r : Rat) (hr : 0 < r) :
    2*(a*j-e)-(a*j+e/r) = a*j-(2+1/r)*e := by grind

theorem odd_cap_positive_prev (a e j r : Rat) (hr : 0 < r)
    (he : 0 <= e) : 2*(a*j+e)-(a*j-e/r) >= a*j := by
  have h : 0 <= e/r := Rat.mul_nonneg he ((show 0 <= r⁻¹ from by have h := Rat.inv_pos.mpr hr; grind))
  grind

theorem odd_cap_negative_prev (a c e j r : Rat) (hr : 0 < r)
    (ha : 0 <= a) (hc : c <= a) (hj : 1 <= j) (he : 0 <= e)
    (hbound : e/r <= 2*c) : 2*(a*j+e)+(a*j-e/r) >= a*j := by
  have h := Rat.mul_le_mul_of_nonneg_left hj ha
  grind

theorem odd_cap_large_r (a e j r : Rat) (hr : 0 < r) (hr2 : 1/2 <= r)
    (ha : 0 <= a) (hj : 0 <= j) (he : 0 <= e) :
    2*(a*j+e)+(a*j-e/r) >= a*j := by
  have h0 := Rat.mul_le_mul_of_nonneg_right (show (1:Rat) <= 2*r by grind) he
  have h1 : e/r <= 2*e := by
    apply Rat.le_of_mul_le_mul_right (c := r) _ hr
    grind
  have h2 := Rat.mul_nonneg ha hj
  grind

-- Cross-multiplied average comparison, j positive in the manuscript.
theorem average_append (s j t : Rat) (h : s <= j*t) :
    s*(j+1) <= (s+t)*j := by grind

theorem average_append_decreasing (s j t : Rat) (h : j*t <= s) :
    (s+t)*j <= s*(j+1) := by grind

theorem cap_four_factor (r : Rat) (hr : 0 < r) :
    A r-(2+1/r)*C r*(1-r^4)/4 = A r*(1-r*(2*r+1)*(1+r^2)/2) := by
  unfold A C; grind

def poly (r : Rat) : Rat := 1-2*r+2*r^2-2*r^3+2*r^4-2*r^5+2*r^6-2*r^7

theorem truncation (r : Rat) (hr : 0 < r) : A r - poly r = 2*r^8/(1+r) := by
  unfold A poly; grind

theorem cap_four_bracket (r : Rat) (hr : 0 <= r) (ht : r <= 3/5) :
    0 < 1-r*(2*r+1)*(1+r^2)/2 := by
  have h0 : 0 <= 2*r+1 := by grind
  have h1 : 0 <= 1+r^2 := by have h := Rat.pow_nonneg (n := 2) hr; grind
  have h2 := Rat.mul_le_mul_of_nonneg_right ht h0
  have h3 := Rat.mul_le_mul_of_nonneg_left (show 2*r+1 <= 11/5 by grind) (show 0 <= (3/5:Rat) by decide +kernel)
  have h4 : r^2 <= 9/25 := by
    have h := Rat.mul_le_mul_of_nonneg_right ht hr
    have h' := Rat.mul_le_mul_of_nonneg_left ht (show 0 <= (3/5:Rat) by decide +kernel)
    grind
  have h5 := Rat.mul_le_mul_of_nonneg_right (show r*(2*r+1) <= 33/25 by grind) h1
  have h6 := Rat.mul_le_mul_of_nonneg_left (show 1+r^2 <= 34/25 by grind) (show 0 <= (33/25:Rat) by decide +kernel)
  grind

theorem log_integral_bound : (3:Rat)/10+(3/5)^2/6+(3/5)^3/12+(3/5)^4/(20*(1-3/5)) < 2/5 := by decide +kernel

theorem endpoint_product (r : Rat) (hr : 0 < r) (ht : r <= 3/5) :
    r*r <= (3/5)*(1-r^2) := by
  have h := Rat.mul_le_mul_of_nonneg_right ht (show 0 <= r by grind)
  have h' := Rat.mul_le_mul_of_nonneg_left ht (show 0 <= (3/5:Rat) by decide +kernel)
  grind

theorem prefactor_at_seven (u : Rat) (hu : 0 <= u) (ht : u <= 1) :
    (1+u/7)^2*(1+u/6)*(1+u/5) <= 1+u := by
  have h2 := Rat.mul_le_mul_of_nonneg_right ht hu
  have h3 := Rat.mul_le_mul_of_nonneg_right ht (Rat.mul_nonneg hu hu)
  have h4 := Rat.mul_le_mul_of_nonneg_right ht (Rat.mul_nonneg (Rat.mul_nonneg hu hu) hu)
  grind

theorem integrand_polynomial (r : Rat) :
    r^2 * poly r * (1-r*(2*r+1)*(1+r^2)/2) =
      2*r^13-r^12+3*r^11-2*r^10+r^6-3*r^5/2+2*r^4-5*r^3/2+r^2 := by
  unfold poly; grind

theorem integral_exact :
    let t : Rat := 3/5
    t^14/7-t^13/13+t^12/4-2*t^11/11+t^7/7-t^6/4+2*t^5/5-5*t^4/8+t^3/3
      = 700657585371/48876953125000 := by decide +kernel

theorem integral_bound : (700657585371:Rat)/48876953125000 > 1/70 := by decide +kernel

def quadA (u : Rat) : Rat := 160*(3-u)*(2-u)*(u+1)/((u+2)*(u+3)*(u+4)*(u+5)^2)
def quadB (u : Rat) : Rat := 20*(2-u)*(u+1)*(29*u^2+65*u-36)/((u+2)*(u+3)*(u+4)^2*(u+5)^2)
def quadC (u : Rat) : Rat := 20*(u+1)*(47*u^4+194*u^3+245*u^2+74*u+168)/((u+2)*(u+3)^2*(u+4)^2*(u+5)^2)

def smallNumerator (u : Rat) : Rat :=
    8*u^9+216*u^8-113625*u^7-645116*u^6+343496*u^5+7684710*u^4+18752249*u^3+20380142*u^2+17730720*u+9237600

theorem smallNumerator_pos (u : Rat) (hu : 0 <= u) (ht : u <= 1) :
    0 < smallNumerator u := by
  have hpow : forall k : Nat, 0 <= u^k /\ u^k <= 1 := by
    intro k; induction k with
    | zero => rw [Rat.pow_zero]; decide +kernel
    | succ k ih =>
      rw [Rat.pow_succ]; constructor
      · exact Rat.mul_nonneg ih.1 hu
      · calc u^k*u <= 1*u := Rat.mul_le_mul_of_nonneg_right ih.2 hu
           _ <= 1 := by grind
  have h2 := hpow 2; have h3 := hpow 3; have h4 := hpow 4; have h5 := hpow 5
  have h6 := hpow 6; have h7 := hpow 7; have h8 := hpow 8; have h9 := hpow 9
  unfold smallNumerator; grind

-- Clear denominators before checking the n=5 discriminant identity.
def qa (u : Rat) : Rat := 160*(3-u)*(2-u)*(u+1)*(u+3)*(u+4)
def qb (u : Rat) : Rat := 20*(2-u)*(u+1)*(29*u^2+65*u-36)*(u+3)
def qc (u : Rat) : Rat := 20*(u+1)*(47*u^4+194*u^3+245*u^2+74*u+168)
def qden (u : Rat) : Rat := (u+2)*(u+3)^2*(u+4)^2*(u+5)^2

theorem quad_discriminant (u : Rat) :
    4*qa u*(35*qc u-qden u)-35*(qb u)^2 =
      80*(2-u)*(u+1)*(u+3)*smallNumerator u := by
  unfold qa qb qc qden smallNumerator; grind

theorem square_completion_scaled (a b c x : Rat) (ha : 0 < a) :
    4*a*(a*x^2+b*x+c) >= 4*a*c-b^2 := by
  have h : 0 <= (2*a*x+b)^2 := by
    by_cases h : 0 <= 2*a*x+b
    · exact Rat.pow_nonneg h
    · have h' := Rat.mul_nonneg (show 0 <= -(2*a*x+b) by grind) (show 0 <= -(2*a*x+b) by grind)
      grind
  grind

#print axioms cap_four_factor
#print axioms cap_four_bracket
#print axioms prefactor_at_seven
#print axioms integral_bound
#print axioms smallNumerator_pos
#print axioms quad_discriminant
#print axioms square_completion_scaled
end AngleMargin44
