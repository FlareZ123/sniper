/- Exact arithmetic audit for Agent 89's two-theta cap fixture.
   These are rational cross-multiplication certificates only; graph
   admissibility and Kirchhoff equations are checked in the companion Python. -/
namespace Cap20TwoTheta89

def jcN : Nat := 8890167115206232620097271
def jcD : Nat := 3217073576970060910694592
def j0N : Nat := 6499295065897
def j0D : Nat := 2312893472400
def tN : Nat := 87097993
def tD : Nat := 26309700

theorem cross_le_baseline : jcN * j0D ≤ j0N * jcD := by decide

theorem baseline_lt_target : j0N * tD < tN * j0D := by decide

theorem cross_lt_target : jcN * tD < tN * jcD := by decide

end Cap20TwoTheta89
