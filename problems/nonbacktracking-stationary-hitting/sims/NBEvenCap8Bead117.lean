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

/- Degree-at-most-two polynomial arithmetic. The bead formula contains only
   products of affine expressions, so this truncated multiplication is exact. -/
structure Poly2 where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  deriving DecidableEq, Repr

def pc (x : Rat) : Poly2 := ⟨x, 0, 0⟩
def pv : Poly2 := ⟨0, 1, 0⟩
def padd (p q : Poly2) : Poly2 := ⟨p.c0+q.c0,p.c1+q.c1,p.c2+q.c2⟩
def pneg (p : Poly2) : Poly2 := ⟨-p.c0,-p.c1,-p.c2⟩
def psub (p q : Poly2) : Poly2 := padd p (pneg q)
def pscale (a : Rat) (p : Poly2) : Poly2 := ⟨a*p.c0,a*p.c1,a*p.c2⟩
def pmul (p q : Poly2) : Poly2 :=
  ⟨p.c0*q.c0,
   p.c0*q.c1+p.c1*q.c0,
   p.c0*q.c2+p.c1*q.c1+p.c2*q.c0⟩
def psq (p : Poly2) : Poly2 := pmul p p
def evalPoly2 (p : Poly2) (x : Rat) : Rat := p.c0+p.c1*x+p.c2*x*x

/- Cleared numerator of the B-coefficient in
   (9Q + (g-1)B) * (Q/9 + kB), using Q^2=Q, QB=BQ=B, B^2=2B,
   g-1=(9w-2)/(2(1-w)), and k=(2-9w)/126. -/
def rankOneCoefficientNumerator : Poly2 :=
  padd
    (padd
      (pscale 9 (pmul (psub (pc 2) (pscale 9 pv)) (psub (pc 1) pv)))
      (pscale 7 (psub (pscale 9 pv) (pc 2))))
    (pmul (psub (pc 2) (pscale 9 pv)) (psub (pscale 9 pv) (pc 2)))
theorem rank_one_pseudoinverse_coefficient : rankOneCoefficientNumerator=pc 0 := by decide +kernel

def kPoly : Poly2 := pscale (1/126) (psub (pc 2) (pscale 9 pv))
def sumW2 : Poly2 := padd (padd (pc (21*w0*w0)) (pscale 14 (psq (padd (pc w0) kPoly)))) (psq pv)
def gradPoly : Poly2 := padd (pscale 14 (psq kPoly)) (pscale (4/9) (padd (pc (8/9)) (pscale 2 kPoly)))
def ruvPoly : Poly2 := pscale (2/7) (psub (pc 1) pv)
def beadRaw : Poly2 :=
  padd (psub (pc (27*h8-(3-A0))) (pscale (3/2) (padd sumW2 gradPoly)))
    (pmul (psub (pc 1) pv)
      (padd (padd (pc w0) (pscale (1/2) ruvPoly)) (pscale (-3/2) pv)))
def beadExpected : Poly2 := ⟨11388337/26309700,-145/126,-1/14⟩

theorem bead_polynomial_expansion : beadRaw=beadExpected := by decide +kernel
/- Clear the common denominator (7L+4)^2 in the two-bead class formula.
   Equality of these coefficient triples is the all-length factorization. -/
def Lpoly : Poly2 := pv
def denPoly : Poly2 := padd (pscale 7 pv) (pc 4)
def denSq : Poly2 := psq denPoly
def classWNum : Poly2 :=
  padd
    (padd (psub denSq (pscale (7*A0) (pmul Lpoly denPoly))) (pscale 49 Lpoly))
    (pneg (pscale (2/7) (pmul (padd (pscale 7 Lpoly) (pc 2)) denPoly)))
def beadNum : Poly2 :=
  padd (padd (pscale (11388337/26309700) denSq)
    (pscale (-290/126) denPoly)) (pc (-4/14))
def twoBeadRawNum : Poly2 :=
  psub (padd (pscale (3-A0) denSq) (pscale 2 beadNum)) classWNum
def twoBeadClosedNum : Poly2 :=
  padd (pscale (5764191373/2302098750) denSq)
    (pscale (1/625) (pmul (psub Lpoly (pc 3)) (padd (pscale 19831 Lpoly) (pc 6532))))

theorem two_bead_factorization_polynomial : twoBeadRawNum=twoBeadClosedNum := by decide +kernel
theorem two_bead_factorization_eval (x : Rat) :
  evalPoly2 twoBeadRawNum x=evalPoly2 twoBeadClosedNum x := by
  have h := congrArg (fun p : Poly2 => evalPoly2 p x) two_bead_factorization_polynomial
  exact h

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
theorem two_bead_delta_nonneg (L : Nat) (hL : 3 <= L) : 0 <= twoBeadDelta L := by
  let x : Rat := (L:Rat)
  let num : Rat := (x-3)*((19831:Rat)*x+6532)
  let den : Rat := 625*((7:Rat)*x+4)^2
  have hx0 : 0 <= x := by exact Rat.natCast_nonneg
  have hsubEq : x-3 = ((L-3:Nat):Rat) := by
    dsimp [x]
    rw [← Nat.sub_add_cancel hL, Rat.natCast_add]
    exact Rat.add_sub_cancel
  have hsub : 0 <= x-3 := by
    rw [hsubEq]
    exact Rat.natCast_nonneg
  have hlinear : 0 <= (19831:Rat)*x+6532 :=
    Rat.add_nonneg (Rat.mul_nonneg (by exact Rat.natCast_nonneg) hx0) (by exact Rat.natCast_nonneg)
  have hnum : 0 <= num := Rat.mul_nonneg hsub hlinear
  have hbaseEq : (7:Rat)*x+4 = ((7*L+4:Nat):Rat) := by
    simp [x, Rat.natCast_add, Rat.natCast_mul]
  have hbase : 0 < (7:Rat)*x+4 := by
    rw [hbaseEq]
    exact (Rat.natCast_pos).2 (Nat.add_pos_right (7*L) (by decide))
  have hden : 0 < den := by
    have hsq : 0 < ((7:Rat)*x+4)^2 := Rat.pow_pos hbase
    exact Rat.mul_pos (Rat.natCast_pos.mpr (by decide)) hsq
  have hden0 : den ≠ 0 := by
    intro hz
    rw [hz] at hden
    exact Rat.lt_irrefl hden
  have hquot : 0 <= num/den := by
    apply Rat.le_of_mul_le_mul_right (c:=den) ?_ hden
    rw [Rat.div_mul_cancel hden0]
    simpa using hnum
  simpa [twoBeadDelta, x, num, den] using hquot
def base : Rat := 4319/1800
def baseGap : Rat := -4014511/52619400
theorem global_base_gap : base-3*rootMax=baseGap /\ baseGap<0 := by decide +kernel
#print axioms potential_dominates
#print axioms potential_superadditive
#print axioms potential_cycle_bounds
#print axioms degree_two_charge
#print axioms balanced_root_budgets
#print axioms rank_one_pseudoinverse_coefficient
#print axioms bead_polynomial_expansion
#print axioms two_bead_factorization_polynomial
#print axioms bead_positive_credit
#print axioms target_star_constants
#print axioms bead_class_compensation
#print axioms two_bead_factorization_eval
#print axioms two_bead_F3_eval
#print axioms two_bead_endpoint
#print axioms two_bead_delta_at_three
#print axioms two_bead_delta_nonneg
#print axioms global_base_gap
end NBEvenCap8Bead117
