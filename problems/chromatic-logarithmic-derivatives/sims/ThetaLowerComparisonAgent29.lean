import Lean

/- Integer certificate: T_20 versus its spanning tree at x=-1/500,
   k=3. C0..C3 are coefficients of 500^60 H((1-z)/500).
   Analytic proof derives the difference as 2*500^3*N/(501^3*C0^3).
   This file checks the decisive integer inequalities. -/
def C0 : Int := 501^60 - 3*500^39*501^21 + 500^58*501*1001
def C1 : Int := -60*501^59 + 63*500^39*501^20 - 1502*500^58
def C2 : Int := 1770*501^58 - 630*500^39*501^19 + 500^58
def C3 : Int := -34220*501^57 + 3990*500^39*501^18
def N : Int := (3*C3*C0^2 - 3*C1*C2*C0 + C1^3 + 2*C0^3)*501^3 + 58*C0^3

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem c0Positive : C0 > 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lowerComparisonGap : 2*500^3*N < -(501^3*C0^3) := by decide

#print axioms c0Positive
#print axioms lowerComparisonGap
