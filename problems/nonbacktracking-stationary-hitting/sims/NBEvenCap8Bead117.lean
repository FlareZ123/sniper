import Std
/-!
Exact scalar certificate for the degree-eight canonical-bead reserve.
The rank-one Green-matrix calculation and target-star response are derived
analytically in the accompanying note; this file checks their rational constants.
-/
namespace NBEvenCap8Bead117
def c : Rat := 1156379/17539800
def M01 : Rat := -6129403/38002900
def M02 : Rat := -6129403/19001450
def M03 : Rat := -4172173/8769900
def M1 : Rat := -4172173/26309700
def M2 : Rat := -4172173/13154850
def M3 : Rat := -4172173/8769900
def h2 : Rat := 1/8+c-M3
def h4 : Rat := 1/8+c-M2
def h6 : Rat := 1/8+c-M1
def h8 : Rat := 1/8+c
def root2 : Rat := h2-M1
def root4 : Rat := h4-M2
def root6 : Rat := h6-M3
def rootMax : Rat := 21711973/26309700
theorem potential_dominates : M1>=M01 /\ M2>=M02 /\ M3=M03 := by decide +kernel
theorem potential_superadditive : M1+M1=M2 /\ M1+M2=M3 := by decide +kernel
theorem potential_cycle_bounds : M1>= -7/30 /\ M1<=c := by decide +kernel
theorem degree_two_charge : h2=2/3 := by decide +kernel
theorem balanced_root_budgets : root2=rootMax /\ root4=rootMax /\ root6=rootMax := by decide +kernel

def w0 : Rat := 2/9
def A0 : Rat := 23/18
def alpha : Rat := 3/8
def beadR (w : Rat) : Rat := 11388337/26309700-(145/126)*w-w*w/14
def beadCredit : Rat := 3044399/52619400
def R0 : Rat := 2/7
def Tmin : Rat := 5/2
def kappa : Rat := 5111/15435
def terminalLossCoeff : Rat := 135/791
def bulkLoss : Rat := 7/558
def knew : Rat := 279868/1744155
def bcnew : Rat := 411611/5846600
def e4 : Rat := 7/90
def a : Rat := 1/4
theorem bead_polynomial_coefficients :
  beadR 0=11388337/26309700 /\
  2*(beadR 1+beadR 0-2*beadR (1/2))= -1/14 /\
  beadR 1-beadR 0-(-1/14)= -145/126 := by decide +kernel
theorem bead_positive_credit : beadR 0-alpha=beadCredit /\ beadCredit>0 := by decide +kernel
theorem bead_kappa : kappa=R0*((145/126)+(R0/(14*Tmin))) := by decide +kernel
theorem target_star_constants : knew=kappa-terminalLossCoeff /\
  bcnew=beadCredit+bulkLoss /\ terminalLossCoeff>0 /\ bulkLoss>0 := by decide +kernel
theorem bead_class_compensation : knew/(1+a)-3*bcnew<0 /\
  (knew-e4*a)/Tmin-bcnew<0 := by decide +kernel

def twoBeadF3 : Rat := 5764191373/2302098750
def twoBeadMargin : Rat := 129596921/4604197500
def classW3 : Rat := 1-A0*3/(3+4/7)+3/(3+4/7)^2-(3+2/7)*(2/7)/(3+4/7)
def twoBeadDelta (L : Nat) : Rat :=
  ((L:Rat)-3)*(19831*(L:Rat)+6532)/(625*(7*(L:Rat)+4)^2)
theorem two_bead_F3_eval : 3-A0+2*beadR (2/25)-classW3=twoBeadF3 := by decide +kernel
theorem two_bead_endpoint : twoBeadF3-3*rootMax=twoBeadMargin /\ twoBeadMargin>0 := by decide +kernel
theorem two_bead_delta_at_three : twoBeadDelta 3=0 := by decide +kernel
def base : Rat := 4319/1800
def baseGap : Rat := -4014511/52619400
theorem global_base_gap : base-3*rootMax=baseGap /\ baseGap<0 := by decide +kernel
#print axioms potential_dominates
#print axioms potential_superadditive
#print axioms potential_cycle_bounds
#print axioms degree_two_charge
#print axioms balanced_root_budgets
#print axioms bead_positive_credit
#print axioms target_star_constants
#print axioms bead_class_compensation
#print axioms two_bead_F3_eval
#print axioms two_bead_endpoint
#print axioms two_bead_delta_at_three
#print axioms global_base_gap
end NBEvenCap8Bead117
