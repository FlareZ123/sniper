import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure Fr where
  num : Nat
  den : Nat

def F (a b : Nat) : Fr := ⟨a,b⟩
def Fr.add (x y : Fr) : Fr := F (x.num*y.den+y.num*x.den) (x.den*y.den)
def Fr.sub (x y : Fr) : Fr := F (x.num*y.den-y.num*x.den) (x.den*y.den)
def Fr.mul (x y : Fr) : Fr := F (x.num*y.num) (x.den*y.den)
def Fr.div (x y : Fr) : Fr := F (x.num*y.den) (x.den*y.num)
def Fr.pow (x : Fr) (n : Nat) : Fr := F (x.num^n) (x.den^n)
def Fr.lt (x y : Fr) : Prop := x.num*y.den < y.num*x.den
instance (x y : Fr) : Decidable (x.lt y) := inferInstanceAs (Decidable (x.num*y.den < y.num*x.den))
def sumFr : List Fr → Fr := List.foldl Fr.add (F 0 1)

-- C7: Z_2/n^2 <= 1/2, and all Z_r/n^r <= 1 for r=3,...,7.
def zeroSumGate (C : Fr) : Fr := sumFr ((F 3 1).div (C.pow 2) :: ([3,4,5,6,7].map fun r => (F (8-r) 1).div (C.pow r)))
theorem c7_zero_sum_gate : (zeroSumGate (F 5 2)).lt (F 1 1) := by decide

def q (p : Fr) : Fr := (F 1 1).sub p
def threshold (p : Fr) : Fr := ((F 1 1).sub ((F 3 1).mul p)).div ((F 1 1).add p)
def plusCost (p : Fr) : Fr := (q p).div ((F 1 1).sub ((F 3 1).mul p))
def minusCost (p : Fr) : Fr := (F 3 4).add p
def costCoeff (p : Fr) : Fr :=
  (((F 4 1).mul p).div ((F 1 1).sub ((F 3 1).mul p))).add ((F 2 1).mul ((plusCost p).add (minusCost p)))
def diag (p : Fr) : Fr := (((threshold p).div p).sub (F 1 1)).pow 2
def c7Mean (n : Nat) (p : Fr) : Fr := (F 6 1).add (((F (5*n) 2).mul p).div (q p))
def charge (n : Nat) (p : Fr) : Fr := (costCoeff p).mul (c7Mean n p)

-- Compare positive charge to diagonal + 2; no truncated negative subtraction.
theorem c7_n44_endpoint : (charge 44 (F 1 13)).lt ((diag (F 1 13)).add (F 2 1)) := by decide
theorem c7_n26_endpoint : (charge 26 (F 1 12)).lt ((diag (F 1 12)).add (F 2 1)) := by decide
theorem c7_n35_endpoint : (charge 35 (F 2 25)).lt ((diag (F 2 25)).add (F 2 1)) := by decide
theorem thirty_compensation : ((costCoeff (F 1 16)).mul (F 30 1)).lt ((diag (F 1 16)).add (F 2 1)) := by decide
theorem c7_rate_nine : (((F 5 2).mul (F 9 1)).div (F 15 16)).num = 720 := by decide
-- Exact identity as a rational comparison rather than unreduced representation.
theorem c7_rate_nine_eq : ((F 6 1).add (((F 5 2).mul (F 9 1)).div (F 15 16))).num = 30 * ((F 6 1).add (((F 5 2).mul (F 9 1)).div (F 15 16))).den := by decide

#print axioms c7_zero_sum_gate
#print axioms c7_n44_endpoint
#print axioms c7_n26_endpoint
#print axioms c7_n35_endpoint
#print axioms thirty_compensation
#print axioms c7_rate_nine
#print axioms c7_rate_nine_eq
