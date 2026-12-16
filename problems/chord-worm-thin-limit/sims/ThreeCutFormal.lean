import Lean

/-- Exact, unnormalised fractions. All denominators used below are positive. -/
structure QF where
  n : Int
  d : Int
  deriving DecidableEq, Repr

def q (n d : Int) : QF := ⟨n,d⟩
def qAdd (a b : QF) : QF := q (a.n*b.d+b.n*a.d) (a.d*b.d)
def qSub (a b : QF) : QF := q (a.n*b.d-b.n*a.d) (a.d*b.d)
def qMul (a b : QF) : QF := q (a.n*b.n) (a.d*b.d)
def qDiv (a b : QF) : QF := q (a.n*b.d) (a.d*b.n)
def qNeg (a : QF) : QF := q (-a.n) a.d
abbrev qEq (a b : QF) : Prop := a.n*b.d=b.n*a.d
abbrev qLt (a b : QF) : Prop := a.n*b.d<b.n*a.d
abbrev qDenPos (a : QF) : Prop := 0<a.d
notation:65 a " +q " b => qAdd a b
notation:65 a " -q " b => qSub a b
notation:70 a " *q " b => qMul a b
notation:70 a " /q " b => qDiv a b

def one : QF := q 1 1
def zero : QF := q 0 1
def x : QF := q 1 5
def y : QF := q 7 10
def lam : QF := q 1001 1000
def A : QF := q 17 50
def B : QF := q 289489 1016000
def nt : QF := q 1 7
def ns : QF := q 3 16
def rho : QF := q 3 56
def w : QF := q 6436857 3175000
def t : QF := q 1119643 1190625
def E : QF := q 1157954788207 1209675000000

def gramT : QF := (w *q nt) +q (t *q rho)
def gramS : QF := (w *q rho) +q (t *q ns)
def gramEnergy : QF := ((w *q w) *q nt) +q (((t *q t) *q ns) +q ((q 2 1) *q ((w *q t) *q rho)))
def scaledEnergy : QF := (lam *q lam) *q E

theorem gramT_exact : qEq gramT A := by decide
theorem gramS_exact : qEq gramS B := by decide
theorem gramEnergy_exact : qEq gramEnergy E := by decide
theorem gramDet_exact : qEq ((nt *q ns) -q (rho *q rho)) (q 75 3136) := by decide
theorem scaled_energy_lt_one : qLt scaledEnergy one := by decide
theorem lambda_gt_one : qLt one lam := by decide

def upperViolation : QF := lam *q gramT
def lowerViolation : QF := lam *q gramS
theorem upper_violation_exact : qEq upperViolation (q 17017 50000) := by decide
theorem lower_violation_exact : qEq lowerViolation (q 289778489 1016000000) := by decide
theorem upper_violation_strict : qLt A upperViolation := by decide
theorem lower_violation_strict : qLt B lowerViolation := by decide

def d0 : QF := ((lam *q w) *q (y -q x)) /q y
def d1 : QF := qNeg (((lam *q w) *q x) /q y) -q ((lam *q t) *q (one -q y)) /q (one -q x)
def d2 : QF := ((lam *q t) *q (y -q x)) /q (one -q x)
def fx : QF := x *q d0
def fy : QF := fx +q ((y -q x) *q d1)
def endValue : QF := fy +q ((one -q y) *q d2)
def derivativeIntegral : QF := (x *q d0) +q (((y -q x) *q d1) +q ((one -q y) *q d2))
def piecewiseEnergy : QF := ((x *q d0) *q d0) +q ((((y -q x) *q d1) *q d1) +q (((one -q y) *q d2) *q d2))

theorem fx_exact : qEq fx (q 920470551 3175000000) := by decide
theorem fy_exact : qEq fy (q (-1120762643) 6350000000) := by decide
theorem derivative_integral_zero : qEq derivativeIntegral zero := by decide
theorem graph_endpoint_zero : qEq endValue zero := by decide
theorem piecewise_energy_exact : qEq piecewiseEnergy scaledEnergy := by decide

def ntGeom : QF := (x *q (y -q x)) /q y
def nsGeom : QF := ((y -q x) *q (one -q y)) /q (one -q x)
def rhoGeom : QF := ((x *q (y -q x)) *q (one -q y)) /q (y *q (one -q x))
theorem T_kernel_norm_exact : qEq ntGeom nt := by decide
theorem S_kernel_norm_exact : qEq nsGeom ns := by decide
theorem cross_kernel_inner_product_exact : qEq rhoGeom rho := by decide

-- Chord bounds for the rejected, more aggressive line 23/100 + (11/20)x.
def R0 : QF := q 127 400
def Ry : QF := q 79 200
def Rx : QF := q 26129 63500
def R1 : QF := q 209 1000
def chordT : QF := (((y -q x) *q R0) +q (x *q Ry)) /q y
def chordS : QF := (((one -q y) *q Rx) +q ((y -q x) *q R1)) /q (one -q x)
theorem rejected_chordT_exact : qEq chordT (q 951 2800) := by decide
theorem rejected_chordS_exact : qEq chordS B := by decide
theorem rejected_cut_excluded :
  qLt (q 951 2800) A ∧ qLt A (q 17017 50000) ∧
  qLt B (q 289778489 1016000000) := by decide
theorem rejected_cut_value_at_x :
  qEq ((q 23 100) +q ((q 11 20) *q x)) (q 17 50) := by decide

-- The accepted cut 251/1000 + (499/1000)x lowers the two-cut roof on
-- [1/5,249/499], with exact triangular area saving 139129/3118750000.
def x1 : QF := q 1 5
def x2 : QF := q 249 499
def xk : QF := q 623 1250
def h1 : QF := q 627 2500
def m1 : QF := q 1 2
def h3 : QF := q 251 1000
def m3 : QF := q 499 1000
def line1 (z : QF) : QF := h1 +q (m1 *q z)
def line3 (z : QF) : QF := h3 +q (m3 *q z)
def height3 : QF := q 373 1250000
theorem stronger_cut_left_intersection : qEq (line3 x1) (line1 x1) := by decide
theorem stronger_cut_right_intersection : qEq (line3 x2) (q 1 2) := by decide
theorem old_roof_tangent_intersection : qEq (line1 xk) (q 1 2) := by decide
theorem stronger_cut_peak_height : qEq (line1 xk -q line3 xk) height3 := by decide
theorem stronger_cut_area_saving :
  qEq (((x2 -q x1) *q height3) /q (q 2 1)) (q 139129 3118750000) := by decide

-- At x=1/5,y=7/10, the chosen cut remains on the safe side of this
-- particular mixed-obstruction test (energy is strictly greater than one).
def Asafe : QF := q 877 2500
def wsafe : QF := q 33528453 15875000
def tsafe : QF := q 5454197 5953125
def Esafe : QF := q 30300843576787 30241875000000
def gramTsafe : QF := (wsafe *q nt) +q (tsafe *q rho)
def gramSsafe : QF := (wsafe *q rho) +q (tsafe *q ns)
def gramEsafe : QF := ((wsafe *q wsafe) *q nt) +q (((tsafe *q tsafe) *q ns) +q ((q 2 1) *q ((wsafe *q tsafe) *q rho)))
def RySafe : QF := q 4007 10000
def chordTSafe : QF := (((y -q x) *q R0) +q (x *q RySafe)) /q y
theorem safe_cut_threshold : qEq (line3 x1) Asafe := by decide
theorem safe_cut_chordT : qEq chordTSafe (q 23889 70000) := by decide
theorem safe_cut_chordT_below_A : qLt (q 23889 70000) Asafe := by decide
theorem safe_weights_T : qEq gramTsafe Asafe := by decide
theorem safe_weights_S : qEq gramSsafe B := by decide
theorem safe_energy_exact : qEq gramEsafe Esafe := by decide
theorem safe_pair_energy_gt_one : qLt one Esafe := by decide

theorem rejected_derived_denominators_positive :
  qDenPos gramT ∧ qDenPos gramS ∧ qDenPos gramEnergy ∧
  qDenPos scaledEnergy ∧ qDenPos upperViolation ∧ qDenPos lowerViolation ∧
  qDenPos d0 ∧ qDenPos d1 ∧ qDenPos d2 ∧ qDenPos piecewiseEnergy := by decide
theorem safe_pair_denominators_positive :
  qDenPos Asafe ∧ qDenPos wsafe ∧ qDenPos tsafe ∧ qDenPos Esafe ∧
  qDenPos gramTsafe ∧ qDenPos gramSsafe ∧ qDenPos gramEsafe := by decide

-- Left-side companion cut; its active interval is disjoint from the right cut.
def x0 : QF := q 159 910
def xm : QF := q 209 1160
def h0 : QF := q 209 1000
def m0 : QF := q 183 250
def h2 : QF := q 301 1250
def m2 : QF := q 11 20
def line0 (z : QF) : QF := h0 +q (m0 *q z)
def line2 (z : QF) : QF := h2 +q (m2 *q z)
theorem left_cut_left_intersection : qEq (line0 x0) (line2 x0) := by decide
theorem old_cuts_intersection : qEq (line0 xm) (line1 xm) := by decide
theorem left_cut_peak_height : qEq (line0 xm -q line2 xm) (q 23 23200) := by decide
theorem left_cut_area_saving :
  qEq (((x1 -q x0) *q (q 23 23200)) /q (q 2 1)) (q 529 42224000) := by decide
def leftSaving : QF := q 529 42224000
def rightSaving : QF := q 139129 3118750000
theorem left_right_cuts_meet : qEq (line2 x1) (line3 x1) := by decide
theorem exact_combined_geometric_saving :
  qEq (leftSaving +q rightSaving) (q 3762200823 65843050000000) := by decide

-- A second exact mixed-pair check for the unverified four-cut combination.
def x4 : QF := q 7 40
def y4 : QF := q 7 10
def nt4 : QF := q 21 160
def ns4 : QF := q 21 110
def rho4 : QF := q 21 440
def det4 : QF := q 441 19360
def leftRoofAtX4 : QF := q 6741 20000
def chordT4 : QF := q 23681 70000
def reflectedRoofAtX4 : QF := q 812257 2032000
def chordS4 : QF := q 1555461 5588000
def energy4 : QF :=
  (((ns4 *q chordT4) *q chordT4) -
    ((q 2 1) *q ((rho4 *q chordT4) *q chordS4)) +
    ((nt4 *q chordS4) *q chordS4)) /q det4
theorem left_cut_value_below_chordT4 : qLt leftRoofAtX4 chordT4 := by decide
theorem T_kernel_norm4 : qEq ((x4 *q (y4 -q x4)) /q y4) nt4 := by decide
theorem S_kernel_norm4 :
  qEq (((y4 -q x4) *q (one -q y4)) /q (one -q x4)) ns4 := by decide
theorem cross_kernel_inner_product4 :
  qEq (((x4 *q (y4 -q x4)) *q (one -q y4)) /q (y4 *q (one -q x4))) rho4 := by decide
theorem determinant4 : qEq ((nt4 *q ns4) -q (rho4 *q rho4)) det4 := by decide
theorem four_cut_pair_energy_gt_one : qLt one energy4 := by decide

-- Near-barrier right-side cut, with a close but strictly safe local pair.
def A2505 : QF := q 219 625
def w2505 : QF := ((ns *q A2505) -q (rho *q B)) /q ((nt *q ns) -q (rho *q rho))
def t2505 : QF := ((nt *q B) -q (rho *q A2505)) /q ((nt *q ns) -q (rho *q rho))
def E2505 : QF := (w2505 *q A2505) +q (t2505 *q B)
theorem candidate2505_pair_energy_gt_one : qLt one E2505 := by decide
theorem candidate2505_pair_energy_margin :
  qLt (q 4001 4000) E2505 ∧ qLt E2505 (q 1001 1000) := by decide
theorem candidate2505_weights_positive : qLt zero w2505 ∧ qLt zero t2505 := by decide

def h2505 : QF := q 501 2000
def m2505 : QF := q 999 2000
def line2505 (z : QF) : QF := h2505 +q (m2505 *q z)
def x0_2505 : QF := q 83 465
def xm_2505 : QF := q 209 1160
def x2_2505 : QF := q 499 999
def hm_2505 : QF := q 181 464000
def hk_2505 : QF := q 1373 2500000
def saving2505 : QF :=
  (((xm_2505 -q x0_2505) *q hm_2505) /q (q 2 1)) +q
  ((((xk -q xm_2505) *q (hm_2505 +q hk_2505)) /q (q 2 1)) +q
   (((x2_2505 -q xk) *q hk_2505) /q (q 2 1)))
theorem candidate2505_meets_old_roof_left :
  qEq (line2505 x0_2505) (line0 x0_2505) := by decide
theorem candidate2505_height_at_old_kink :
  qEq (line1 xm_2505 -q line2505 xm_2505) hm_2505 := by decide
theorem candidate2505_height_at_tangent_kink :
  qEq ((q 1 2) -q line2505 xk) hk_2505 := by decide
theorem candidate2505_meets_midpoint_tangent :
  qEq (line2505 x2_2505) (q 1 2) := by decide
theorem candidate2505_area_saving_exceeds_251_cut :
  qLt (q 139129 3118750000) saving2505 := by decide
theorem candidate2505_derived_denominators_positive :
  qDenPos A2505 ∧ qDenPos w2505 ∧ qDenPos t2505 ∧ qDenPos E2505 ∧
  qDenPos saving2505 := by decide
