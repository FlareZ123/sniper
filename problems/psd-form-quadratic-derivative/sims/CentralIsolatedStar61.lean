import Std

/- Rational core for the isolated-axis central augmentation threshold.
   The manuscript proves the real moment representation, support positivity,
   apolar separation, relative-interior and heavy-bias limiting arguments. -/
namespace CentralIsolatedStar61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def x : Rat := 16/15
def rho : Rat := 15*x-8
def lam0 : Rat := 32/225
def gam : Rat := 13/15

theorem threshold_constants :
    rho=8 /\ x*x/rho=lam0 /\ 0 < 8-x /\
    (2/15 : Rat)+gam=1 /\ 30*gam*gam>x /\
    8*gam+x=8 /\ 240*(1-gam)^2+30*lam0-8*x=0 := by decide +kernel

theorem rare_pairing (l : Rat) :
    30*(8+l)+8*(30*gam^2-x)+8*(-x-60*gam)+
      15*30*(4*x/225) = 30*(l-lam0) := by
  unfold gam x lam0
  grind

theorem perturb_main (eps : Rat) (he : 0 < eps) :
    8*(gam-eps)*(1+eps)+(2/15+gam-eps)*x-8 < 0 := by
  have hsq := Rat.mul_nonneg (Rat.le_of_lt he) (Rat.le_of_lt he)
  unfold gam x
  grind

def vr (l : Rat) : Rat := (l-lam0)/8
def vc (l : Rat) : Rat := (28+5*x+l-x*vr l)/7
def fixedMargin (l : Rat) : Rat :=
    15*(8+l)*(8+x) - (14*(4+vc l)^2+8*x*(1+vr l)^2+x^4/64)

theorem fixed_row (l : Rat) (hl : lam0 <= l) :
    0 <= vr l /\ 0 < vc l := by
  unfold vc vr lam0 x at *
  grind

theorem fixed_margin_identity (l : Rat) :
    fixedMargin l = -4*(6935625*l*l-2063537550*l-85490992)/79734375 := by
  unfold fixedMargin vc vr x lam0
  grind

theorem fixed_endpoints :
    fixedMargin lam0 = 320704/16875 /\
    fixedMargin 100 = 548331983968/79734375 /\
    0 < fixedMargin lam0 /\ 0 < fixedMargin 100 := by decide +kernel

theorem singleton_determinants (s : Rat) (hs : 10 <= s) :
    0 < 7*(s*s+6*s+5)-s*s /\ 0 < 7*s*s-(s+1)^2 := by
  have hsn : 0 <= s := by grind
  have hs2 := Rat.mul_le_mul_of_nonneg_right hs hsn
  grind

def largeNumerator (s : Rat) : Rat :=
    6*s^5+46*s^4-209*s^3-552*s^2-504*s-200

theorem large_margin_identity (s : Rat) :
    (15*(8+s*s)*(9+s)-904)*s*(s+1) -
      8*(s*s+6*s+5)^2*(s+1) - s^5 = largeNumerator s := by
  unfold largeNumerator
  grind

theorem large_shift (t : Rat) :
    largeNumerator (10+t) =
      6*t^5+346*t^4+7631*t^3+80778*t^2+409756*t+790560 := by
  unfold largeNumerator
  grind

theorem large_positive (t : Rat) (ht : 0 <= t) :
    0 < largeNumerator (10+t) := by
  rw [large_shift]
  have t2 := Rat.mul_nonneg ht ht
  have t3 := Rat.mul_nonneg t2 ht
  have t4 := Rat.mul_nonneg t3 ht
  have t5 := Rat.mul_nonneg t4 ht
  grind

theorem asymptotic_threshold : (lam0/4 : Rat)=8/225 := by decide +kernel

#print axioms threshold_constants
#print axioms rare_pairing
#print axioms perturb_main
#print axioms fixed_row
#print axioms fixed_margin_identity
#print axioms fixed_endpoints
#print axioms singleton_determinants
#print axioms large_margin_identity
#print axioms large_shift
#print axioms large_positive
#print axioms asymptotic_threshold
end CentralIsolatedStar61
