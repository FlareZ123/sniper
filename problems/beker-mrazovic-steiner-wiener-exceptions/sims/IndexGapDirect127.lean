import Std

namespace IndexGapDirect127
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def q : Rat := 657 / 857
def lo : Rat := 56806 / 100000
def hi : Rat := 74098 / 100000
def lamH : Rat := 2 / 5
def lamL : Rat := 19145 / 100000
def rho : Rat := 80307 / 100000
def R : Rat := 98802 / 100000
def s : Rat := 267 / 200
def u : Rat := 109 / 100
def beta : Rat := 803 / 1000
def C : Rat := 3 * rho
def alpha : Rat := 2 * (lo - (1-q)) / q

-- Degree-12 Taylor upper bounds on exp(-x) and exp(x), for 0 <= x <= 1.
def Eminus (x : Rat) : Rat := 1-x+x^2/2-x^3/6+x^4/24-x^5/120+x^6/720-x^7/5040+x^8/40320-x^9/362880+x^10/3628800-x^11/39916800+x^12/479001600
def Eplus (x : Rat) : Rat := 1+x+x^2/2+x^3/6+x^4/24+x^5/120+x^6/720+x^7/5040+x^8/40320+x^9/362880+x^10/3628800+x^11/39916800+x^12/479001600+x^13/5000000000

def v (a b : Nat) : Rat := Rat.ofInt (Int.ofNat ([
1000000000,1090934606,1119668810,1172783383,1205333070,1232869918,1244047149,1279942640,1310337469,1335517152,
1304529257,1343280247,1376115848,1403332588,1425503978,1354922207,1396063398,1430943193,1459866769,1483436654,1502386466,
1396430749,1439549040,1476120603,1506457335,1531185471,1551070875,1566904025,1430491429,1475239022,1513205489,1544707893,1570391752,1591049354,1607499973,1620526809,
1458595593,1504693885,1543817370,1576287069,1602764268,1624063024,1641026404,1654461318,1665126672,
1482199139,1529437207,1569537443,1602823987,1629971284,1651811672,1669208231,1682987808,1693928941,1702813151,
1502697247,1550926735,1591876345,1625873014,1653602711,1675913724,1693686549,1707765307,1718945409,1728026272,1735973498,
1521447409,1570571402,1612285492,1646920047,1675172067,1697904608,1716014046,1730360079,1741753108,1751008061,1759110036,1767620836,
1539836478,1589776965,1632184388,1667394606,1696116205,1719226585,1737637022,1752221501,1763803895,1773212675,1781449313,1790101572,1802332603].getD (a*(a+1)/2+b) 0))

def nextA (a y : Nat) : Nat := if y ≥ 1 then min (a+1) 12 else 0
def nextB (b y : Nat) : Nat := if y ≥ 2 then min (b+1) 12 else 0
def cost (a b y : Nat) : Rat :=
  (if y ≥ 1 ∧ a < 12 then q^(a+1) else 0) + (if y ≥ 2 ∧ b < 12 then q^(b+1) else 0)
def term (a b y : Nat) : Rat := Eminus (lamH * cost a b y) * v (nextA a y) (nextB b y)

theorem rowCertificate : ∀ (a b : Fin 13), b.val ≤ a.val →
  term a.val b.val 0 + term a.val b.val 1 + term a.val b.val 2 ≤ C * v a.val b.val ∧
  term a.val b.val 0 + term a.val b.val 1 ≤ C / s * v a.val b.val ∧
  term a.val b.val 0 ≤ C / s^2 * v a.val b.val ∧
  term a.val b.val 2 ≤ v a.val b.val := by decide +kernel

theorem positiveVector : ∀ (a b : Fin 13), b.val ≤ a.val → 0 < v a.val b.val := by decide +kernel

theorem costsInRange : ∀ (a b : Fin 13) (y : Fin 3), 0 ≤ lamH * cost a.val b.val y.val ∧ lamH * cost a.val b.val y.val ≤ 1 := by decide +kernel

theorem expArguments : 0 ≤ lamH*q ∧ lamH*q ≤ 1 ∧ 0 ≤ lamL*alpha ∧ lamL*alpha ≤ 1 ∧ 0 ≤ lamL ∧ 2*lamL ≤ 1 ∧ 0 ≤ lamH*2*(1-hi) ∧ lamH*2*(1-hi) ≤ 1 := by decide +kernel

theorem extraLevels : 1 < u ∧ 1 < s ∧ 0 < beta ∧ beta < 1 ∧ Eminus (lamH*q)*u ≤ beta ∧
  C+beta ≤ C*s ∧ C/u+1 ≤ C*s ∧
  C+beta+beta^2 ≤ C*s^2 ∧ C/u+1+beta ≤ C*s^2 ∧ C/u^2+1/u+1 ≤ C*s^2 ∧
  C+3 ≤ C*s^3 ∧ 1 ≤ (C+3)*(s-1) := by decide +kernel

theorem lowRate : Eplus (lamL*alpha)*(1+Eminus lamL+Eminus (2*lamL))/3 < R := by decide +kernel
theorem highRate : rho * Eplus (lamH*2*(1-hi)) < R := by decide +kernel
theorem gap : hi < lo/q ∧ 0 < hi ∧ lo/q < 1 := by decide +kernel
theorem entropyRate : (296406:Nat)^857 * 200^400 * 657^1314 < 100000^857 * 857^1714 := by decide +kernel
theorem above1025 : (41:Nat)^200 * 200^200 * 657^657 < 4^200 * 857^857 := by decide +kernel

#print axioms rowCertificate
#print axioms positiveVector
#print axioms costsInRange
#print axioms expArguments
#print axioms extraLevels
#print axioms lowRate
#print axioms highRate
#print axioms gap
#print axioms entropyRate
#print axioms above1025
end IndexGapDirect127
