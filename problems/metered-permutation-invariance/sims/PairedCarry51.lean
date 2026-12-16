import Std

/-! Scalar arithmetic certificates for the paired two-hole carry theorem.
The interval and analytic bridges are proved in the accompanying manuscript.
All declarations below use kernel reduction, not native_decide. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace PairedCarry51

def g : List Nat := [275049,275049,275049,275049,275049,275049,275049,275049,275049,275049,275049,292143,308684,324710,340255,355347,370011,384268,398138,411636,424779,437579,450049,462201,474043,485587,496839,507809,518556,529029,539234,549180,558874,568326,577542,586530,595291,603837,612175,620314,628252,636037,643672,651161,658508,665715,672787,679725,686533,693214,699770,706204,712517,718712,724791,730756,736609,742351,752008,762115,772202,782174,792028,801763,811376,820866,830232,839471,848582,857562,866411,875126,883706,892150,900454,908618,916641,925217,933963,942675,951338,959968,968541,977075,985554,993983,1002372,1010711,1019001,1027244,1035442,1043595,1051706,1059770,1067809,1075798,1083789,1091730,1099650,1107546,1115394,1123220,1131025,1138832,1151634,1165388,1179166,1193011,1206944,1221069,1235281,1249548,1263808,1278127,1292546,1306988,1321482,1336000,1350540,1365073]
-- Positive-denominator, nonnegative fractions; no reduction by gcd is needed.
abbrev Q := Nat × Nat
def q (n d : Nat) : Q := (n,d)
def plus (x y : Q) : Q := (x.1*y.2+y.1*x.2,x.2*y.2)
def times (x y : Q) : Q := (x.1*y.1,x.2*y.2)
def minus (x y : Q) : Q := (x.1*y.2-y.1*x.2,x.2*y.2)
def divide (x y : Q) : Q := (x.1*y.2,x.2*y.1)
def pow (x : Q) (j : Nat) : Q := (x.1^j,x.2^j)
def lt (x y : Q) : Bool := x.1*y.2 < y.1*x.2
local infixl:65 " +q " => plus
local infixl:65 " -q " => minus
local infixl:70 " *q " => times
local infixl:70 " /q " => divide

def n0 : Nat := 6600
def C : Q := q 8722 10000
def D : Q := q 87328 100000
def a : Q := q 23 100
def ell : Q := q 77 100
def A : Q := a +q q 1 n0
def S1 : Q := A /q q 2 1 +q pow A 2 /q (q 8 1 *q ell)
def S2 : Q := pow A 2 /q q 3 1 +q q 385 1000 *q pow A 3 /q (q 3 1 *q ell)
def M : Q := S1 +q S2 /q q 2 1 +q A *q S2 /q (q 3 1 *q (q 1 1 -q A))
def E : Q := q 1 1 -q M +q pow M 2 /q q 2 1 -q pow M 3 /q q 6 1
def Z : Q := q 76 100 *q q n0 1 *q (D /q C -q q 1 1)
def fact (j : Nat) : Nat := (List.range j).foldl (fun p i => p*(i+1)) 1
def growth : Q := (List.range 20).foldl (fun s i => s +q pow Z (i+1) /q q (fact (i+1)) 1) (q 0 1)

theorem table_length : g.length = 120 := by decide
theorem max_low_coefficient : 4*1000000^2 <= 27*384901^2 := by decide
theorem cubic_max_coefficient : 4*1000^2 < 27*385^2 := by decide
theorem top_bin_ratio : g[119]! < 3*g[27]! := by decide
theorem left_bin_below_C : lt (q g[27]! 1000000) C = true := by decide
theorem floor_stays_in_bin : lt (q 27 120) (a -q q 1 n0) = true := by decide
theorem riemann_margin : 3*9^11 < 10^11 := by decide

def prodNum : Nat := (List.range 462).foldl (fun z i => z*g[(i+138)/5]!) 1
set_option exponentiation.threshold 1000 in
theorem product_margin : 10*prodNum < 9*872200^462 := by decide

theorem lower_margin : lt D E = true := by decide
theorem M_range : lt (q 0 1) M = true ∧ lt M (q 1 1) = true := by decide
theorem growth_margin : lt (q 11 10 *q q n0 1 /q (q 18 1 *q C)) growth = true := by decide
theorem length_margin : 76*n0+1900 <= 77*n0 := by decide
theorem cube_margin : 18^3 <= n0 := by decide
-- No subtraction is truncated and no denominator used in these fractions is zero.
theorem positivity_checks : lt A (q 1 1) = true ∧ lt C D = true ∧
  lt (pow M 3 /q q 6 1) (q 1 1 -q M +q pow M 2 /q q 2 1) = true ∧
  A.2 > 0 ∧ M.2 > 0 ∧ E.2 > 0 ∧ growth.2 > 0 := by decide

#print axioms table_length
#print axioms max_low_coefficient
#print axioms cubic_max_coefficient
#print axioms top_bin_ratio
#print axioms left_bin_below_C
#print axioms floor_stays_in_bin
#print axioms riemann_margin
#print axioms product_margin
#print axioms lower_margin
#print axioms M_range
#print axioms growth_margin
#print axioms length_margin
#print axioms cube_margin
#print axioms positivity_checks
end PairedCarry51
