import Std

/- Exact rational arithmetic for the sharp heavy-imbalance first correction.
   The manuscript gives the analytic moment and local dual positivity arguments.
   b is the coefficient B/sqrt(15), and A is the dual central coefficient /sqrt(15). -/
namespace HeavyBiasFirstCorrection61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def lam0 : Rat := 32/225
def reserve : Rat := 320704/16875
def kopt : Rat := -73041993/106256188
def bstar : Rat := 24585225233/29884552875

def delta (k b : Rat) : Rat := 225*b/8 - 3518*k*k/45 - 1307*k/15 + 973/4
def residual (k : Rat) : Rat := 352*k/135 + 5696/75

theorem primal_identity (b : Rat) :
    reserve * delta kopt b - residual kopt ^ 2 = reserve * (225/8) * (b-bstar) := by
  unfold reserve delta kopt residual bstar
  grind

theorem primal_positive_at_threshold : 0 < delta kopt bstar /\ 0 < residual kopt := by
  decide +kernel

theorem primal_margin (b : Rat) (hb : bstar < b) :
    0 < reserve * delta kopt b - residual kopt ^ 2 := by
  rw [primal_identity]
  have h : 0 < b-bstar := by grind
  have hr : 0 < reserve*(225/8) := by decide +kernel
  exact Rat.mul_pos hr h

def ap : Rat := -12438019125/212512376
def sp : Rat := -29369346525/425024752
def up : Rat := -3115739997/212512376
def vp : Rat := 2770224661/212512376

def cancel (a s u v : Rat) : Rat := 352*a/135 - 20*s/9 + 3*u + v

def jcost (a s u v : Rat) : Rat :=
    160352*a*a/253125+5696*a/75+8*s*s/3375-6*s/5+
    169*u*u/386+191*u*v/193+2*u+225*v*v/386

theorem dual_cancel : cancel ap sp up vp = -30 := by decide +kernel
theorem dual_value : jcost ap sp up vp = -937618484139/425024752 := by decide +kernel
theorem matching_threshold :
    4336/15 + 30*bstar + lam0*jcost ap sp up vp = 0 := by decide +kernel

theorem dual_margin (b : Rat) :
    4336/15 + 30*b + lam0*jcost ap sp up vp = 30*(b-bstar) := by
  have h := matching_threshold
  grind

theorem hessian_constants :
    (169 : Rat)*225-191*191=1544 /\ 0 < (1544 : Rat) /\ 0 < (169 : Rat) := by decide +kernel

theorem original_threshold : bstar*(8/225)/4 = 49170450466/6724024396875 := by decide +kernel

#print axioms primal_identity
#print axioms primal_positive_at_threshold
#print axioms primal_margin
#print axioms dual_cancel
#print axioms dual_value
#print axioms matching_threshold
#print axioms dual_margin
#print axioms hessian_constants
#print axioms original_threshold
end HeavyBiasFirstCorrection61
