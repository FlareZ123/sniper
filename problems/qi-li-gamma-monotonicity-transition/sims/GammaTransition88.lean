import Std

/-! Exact rational and polynomial sublemmas for the all-parameter Gamma
transition theorem. The analytic special-function arguments are in the
companion manuscript. No native_decide or additional axioms. -/
namespace GammaTransition88

/-- Unreduced positive rational arithmetic, so closed comparisons reduce in the kernel. -/
structure Q where
  n : Nat
  d : Nat

def Q.add (a b : Q) : Q := ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩
def Q.mul (a b : Q) : Q := ⟨a.n*b.n,a.d*b.d⟩
def Q.lt (a b : Q) : Prop := a.n*b.d < b.n*a.d
instance (a b : Q) : Decidable (Q.lt a b) := inferInstanceAs (Decidable (a.n*b.d < b.n*a.d))

def sumQ (xs : List Q) : Q := xs.foldl Q.add ⟨0,1⟩
def harmonic (n : Nat) : Q := sumQ ((List.range n).map (fun j => ⟨1,j+1⟩))
def logLo (p q : Nat) : Q := sumQ ((List.range 8).map (fun j => ⟨2*p^(2*j+1),(2*j+1)*q^(2*j+1)⟩))
def logHi (p q : Nat) : Q := (logLo p q).add ⟨2*p^17*q^2,17*q^17*(q^2-p^2)⟩
def log2Lo : Q := logLo 1 3
def log2Hi : Q := logHi 1 3

def log50Lo : Q := (Q.mul ⟨5,1⟩ log2Lo).add (logLo 9 41)
def log51Hi : Q := (Q.mul ⟨5,1⟩ log2Hi).add (logHi 19 83)
def log24Hi : Q := (Q.mul ⟨4,1⟩ log2Hi).add (logHi 1 5)
def log120Lo : Q := (Q.mul ⟨6,1⟩ log2Lo).add (logLo 7 23)
def log120Hi : Q := (Q.mul ⟨6,1⟩ log2Hi).add (logHi 7 23)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gamma_upper_check : Q.lt (harmonic 50) (log50Lo.add ⟨59,100⟩) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gamma_lower_check : Q.lt (log51Hi.add ⟨14,25⟩) (harmonic 50) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem log24_upper_check : Q.lt log24Hi ⟨16,5⟩ := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem log120_lower_check : Q.lt ⟨47,10⟩ log120Lo := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem log120_upper_check : Q.lt log120Hi ⟨24,5⟩ := by decide

theorem e5_check : 125*4 < 168*3 := by decide
theorem e6_check : 900*20 < 1397*13 := by decide
theorem r5_check : 27 < 28 := by decide
theorem r6_check : 24*132 < 127*25 := by decide
theorem log11_10_check : 25*200 < 19*264 := by decide
theorem small_x_gate : 3*22 < 17*4 := by decide
theorem large_x_gate : 13*12^2*200 < 161*20*11^2 := by decide

/-- The lower bound for the normalized third derivative of D. -/
theorem quadratic_gate (a : Rat) (hlo : (7 : Rat) < 40*a)
    (hhi : 15*a < 8) : (161 : Rat) < 200*(6*a-8*a*a) := by
  have h1 : (0 : Rat) < 40*a-7 := (Rat.lt_iff_sub_pos _ _).mp hlo
  have h2 : (0 : Rat) < 23-40*a := by grind
  have hp := Rat.mul_pos h1 h2
  grind

/-- Tangency with positive log-derivative and b <= a forces a < 2/3. -/
theorem tangency_first_gate (a b e : Rat) (ha : 0 < a) (hb : 0 < b)
    (hba : b ≤ a) (he : 0 < e)
    (ht : e*(2*a-b) = 2*a-4*a*a+b*b) : 3*a < 2 := by
  have hd : 0 < 2*a-b := by grind
  have hp := Rat.mul_pos he hd
  have hs : 0 ≤ a-b := (Rat.le_iff_sub_nonneg _ _).mp hba
  have hplus : 0 ≤ a+b := by grind
  have hsq := Rat.mul_nonneg hs hplus
  by_cases hn : 3*a < 2
  · exact hn
  · have hn' : 0 ≤ 3*a-2 := by grind
    have hz := Rat.mul_nonneg (Rat.le_of_lt ha) hn'
    grind

/-- The exact relation between the two normalized denominator variables. -/
theorem tangency_b_gate (a b x : Rat) (hx : 6 ≤ x) (hb : 0 < b)
    (ha : 3*a < 2) (hr : b*(x-(x-1)*a)=a) : 2*b < a := by
  have h1 : (0 : Rat) < 1-a := by grind
  have h2 : 0 ≤ x-6 := by grind
  have hp := Rat.mul_nonneg h2 (Rat.le_of_lt h1)
  have hd : (2 : Rat) < x-(x-1)*a := by grind
  have h := Rat.mul_lt_mul_of_pos_left hd hb
  grind

/-- Sharper upper bound from 2b<a and positive D''. -/
theorem tangency_upper_gate (a b e : Rat) (ha : 0 < a) (hb : 0 < b)
    (hba : 2*b < a) (he : 0 < e)
    (ht : e*(2*a-b) = 2*a-4*a*a+b*b) : 15*a < 8 := by
  have hd : 0 < 2*a-b := by grind
  have hp := Rat.mul_pos he hd
  have hm : 0 < a-2*b := by grind
  have hplus : 0 < a+2*b := by grind
  have hsq := Rat.mul_pos hm hplus
  by_cases hn : 15*a < 8
  · exact hn
  · have hn' : 0 ≤ 15*a-8 := by grind
    have hz := Rat.mul_nonneg (Rat.le_of_lt ha) hn'
    grind

/-- Lower a bound: e<13/20 and the tangency relation imply a>7/40. -/
theorem tangency_lower_gate (a b e : Rat) (ha : 0 < a) (hb : 0 < b)
    (hba : b ≤ a) (he : 20*e < 13)
    (ht : e*(2*a-b) = 2*a-4*a*a+b*b) : 7 < 40*a := by
  by_cases hn : 7 < 40*a
  · exact hn
  · have h1 : 0 < 1-2*a+b := by grind
    have hp := Rat.mul_pos hb h1
    have hd : 0 < 2*a-b := by grind
    have h2 : 0 < 13-20*e := by grind
    have hq := Rat.mul_pos hd h2
    have h3 : 0 ≤ 7-40*a := by grind
    have hz := Rat.mul_nonneg h3 (Rat.le_of_lt hd)
    grind

/-- Denominator-normalized third derivative exceeds the quadratic bound. -/
theorem third_derivative_gate (a b : Rat) (ha : 0 < a) (hb : 0 < b)
    (hlo : 7 < 40*a) (hhi : 15*a < 8) (hba : b ≤ a) :
    161*(2*a-b) < 200*(12*a*a-16*a*a*a+2*b*b*b) := by
  have hq := quadratic_gate a hlo hhi
  have hd : 0 < 2*a-b := by grind
  have h1 : 0 < 200*(6*a-8*a*a)-161 := by grind
  have hp := Rat.mul_pos h1 hd
  have h2 : 0 < 6-8*a := by grind
  have h3 := Rat.mul_pos ha h2
  have h4 := Rat.mul_pos hb h3
  have h5 := Rat.mul_pos hb hb
  have h6 := Rat.mul_pos hb h5
  grind

#print axioms gamma_upper_check
#print axioms gamma_lower_check
#print axioms log24_upper_check
#print axioms log120_lower_check
#print axioms log120_upper_check
#print axioms quadratic_gate
#print axioms tangency_first_gate
#print axioms tangency_b_gate
#print axioms tangency_upper_gate
#print axioms tangency_lower_gate
#print axioms third_derivative_gate
end GammaTransition88
