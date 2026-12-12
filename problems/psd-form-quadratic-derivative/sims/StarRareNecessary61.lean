import Std

/- Rational core for the two-leaf moment obstruction. The manuscript proves
   the real measure, apolar separation, and coordinate transformation steps. -/
namespace StarRareNecessary61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Rare-face mixed-moment identities after setting the rare multiplier to 1.
theorem rare_residual (w d a t e : Rat) :
    (w+d*d+6*d*a+d*e)-2*(w+d*t)+w = d*(6*a-2*t+d+e) := by grind

-- Main face test at arithmetic mean 1: h is the odd coefficient sum.
theorem main_face (a t b h : Rat) :
    8*a+6*t+h-2*(8*b-t) = 8*(a-t)+16*(t-b)+h := by grind

-- Monotone nonnegative product, used for the rectangular estimates.
theorem product_le (a b A B : Rat) (ha : 0 <= a) (hb : 0 <= b)
    (hA : a <= A) (hB : b <= B) : a*b <= A*B := by
  have hAn : 0 <= A := Rat.le_trans ha hA
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hA hb)
    (Rat.mul_le_mul_of_nonneg_left hB hAn)

-- Rational comparisons used in the manuscript's real estimates.
theorem arithmetic :
    (120*(1+(1/10 : Rat)^2) < (111/10)^2) /\
    ((8 : Rat)+13=21) /\
    ((150 : Rat)<13^2) /\
    ((75 : Rat)<9^2) /\
    ((111/10 : Rat)+9/10000 < (93/100)*12) /\
    ((12 : Rat)<(7/2)^2) /\
    ((21 : Rat)*(7/2)/100+9/10000<37/50) /\
    ((48 : Rat)+2*(37/50)+1/10000+28/100<50) /\
    ((750 : Rat)<28^2) /\
    ((11 : Rat)<(10/3)^2) := by decide +kernel

-- Lower bound 64 from Cauchy and upper bounds on both factors.
def upper (eta H R s : Rat) : Rat :=
    224*(1+R)*s+(128/3)*eta+4*H*(111/5+28*s)
def cap (s : Rat) : Rat := 111/10+28*s

theorem rectangular_contradiction (eta H R s M D : Rat)
    (hM : 0 <= M) (hD : 0 <= D)
    (hM1 : M <= upper eta H R s) (hD1 : D <= cap s)
    (hLower : 64 <= M*D)
    (hUpper : upper eta H R s * cap s < 64) : False := by
  have hprod := product_le M D (upper eta H R s) (cap s) hM hD hM1 hD1
  grind

theorem monotone_upper (eta H R s E K U S : Rat)
    (he : 0 <= eta) (hh : 0 <= H) (hr : 0 <= R) (hs : 0 <= s)
    (he1 : eta <= E) (hh1 : H <= K) (hr1 : R <= U) (hs1 : s <= S) :
    upper eta H R s <= upper E K U S := by
  have p := product_le (1+R) s (1+U) S (by grind) hs (by grind) hs1
  have q := product_le H (111/5+28*s) K (111/5+28*S) hh (by grind) hh1 (by grind)
  unfold upper
  grind

-- Explicit boxes. s is an upper bound for sqrt(d).
theorem box_A : upper (1/10) (1/100) 1 (1/1000) * cap (1/1000) < 64 := by decide +kernel
theorem box_B : upper (1/20) (1/100) 1 (1/200) * cap (1/200) < 64 := by decide +kernel
theorem box_C : upper (1/100) (1/200) 1 (1/100) * cap (1/100) < 64 := by decide +kernel
theorem box_D : upper 0 (1/16) 1 (1/2500) * cap (1/2500) < 64 := by decide +kernel

#print axioms rare_residual
#print axioms main_face
#print axioms arithmetic
#print axioms rectangular_contradiction
#print axioms monotone_upper
#print axioms box_A
#print axioms box_B
#print axioms box_C
#print axioms box_D
end StarRareNecessary61
