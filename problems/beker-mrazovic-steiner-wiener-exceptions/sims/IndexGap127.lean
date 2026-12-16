import Std

namespace IndexGap127

-- Exact rational certificate for the entropy-gap argument.
-- The analytic Taylor, coupling, and tree lemmas are in the manuscript.
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def q : Rat := 161 / 211
def lo : Rat := 591 / 1000
def hi : Rat := 1547 / 2000
def lamH : Rat := 37 / 1000
def lamL : Rat := 27 / 250
def rho : Rat := 97959 / 100000
def R : Rat := 9963 / 10000
def alpha : Rat := 2 * (lo - (1-q)) / q
def S : Rat := q + q^2 + q^3 + q^4 + q^5

-- Eminus is an even alternating Taylor upper bound on exp(-x).
-- Eplus is an upper bound on exp(x) for 0 <= x <= 1.
def Eminus (x : Rat) : Rat := 1-x+x^2/2-x^3/6+x^4/24-x^5/120+x^6/720
def Eplus (x : Rat) : Rat := 1+x+x^2/2+x^3/6+x^4/24+x^5/120+x^6/720+x^7/4000

def v (a b : Nat) : Rat :=
  Rat.ofInt (Int.ofNat ([100000000,100970657,101270922,101772336,102076564,
    102317181,102466051,102773719,103017093,103223291,103112311,
    103423142,103669035,103877412,104094933,103776627,104090447,
    104338705,104549085,104768698,105109363].getD (a*(a+1)/2+b) 0))

def nextA (a y : Nat) : Nat := if y ≥ 1 then min (a+1) 5 else 0
def nextB (b y : Nat) : Nat := if y ≥ 2 then min (b+1) 5 else 0

def cost (a b y : Nat) : Rat :=
  (if y ≥ 1 ∧ a < 5 then q^(a+1) else 0) +
  (if y ≥ 2 ∧ b < 5 then q^(b+1) else 0)

def term (a b y : Nat) : Rat := Eminus (lamH * cost a b y) * v (nextA a y) (nextB b y)

def row (a b : Nat) : Rat := (term a b 0 + term a b 1 + term a b 2) / 3

theorem rowCertificate : ∀ (a b : Fin 6), b.val ≤ a.val → row a.val b.val < rho * v a.val b.val := by decide +kernel

theorem positiveVector : ∀ (a b : Fin 6), b.val ≤ a.val → 0 < v a.val b.val := by decide +kernel

theorem costsInRange : ∀ (a b : Fin 6) (y : Fin 3), 0 ≤ lamH * cost a.val b.val y.val ∧ lamH * cost a.val b.val y.val ≤ 1 := by decide +kernel

theorem expArguments : 0 ≤ lamH*(S+q) ∧ lamH*(S+q) ≤ 1 ∧ 0 ≤ lamH*q ∧ lamH*q ≤ 1 ∧ 0 ≤ lamL*alpha ∧ lamL*alpha ≤ 1 ∧ 0 ≤ lamL ∧ 2*lamL ≤ 1 ∧ 0 ≤ lamH*2*(1-hi) ∧ lamH*2*(1-hi) ≤ 1 := by decide +kernel

theorem coupling : Eplus (lamH * (S+q)) < 9/8 ∧ Eplus (lamH*q) < 3/2 := by decide +kernel

theorem lowRate : Eplus (lamL*alpha)*(1+Eminus lamL+Eminus (2*lamL))/3 < R := by decide +kernel

theorem highRate : rho * Eplus (lamH*2*(1-hi)) < R := by decide +kernel

theorem gap : q < hi ∧ hi < lo/q := by decide +kernel

theorem entropyRate : (29889:Nat)^211 * 50^100 * 161^322 < 10000^211 * 211^422 := by decide +kernel

theorem above1008 : (504:Nat)^50 * 161^161 < 211^211 := by decide +kernel

#print axioms rowCertificate
#print axioms positiveVector
#print axioms costsInRange
#print axioms expArguments
#print axioms coupling
#print axioms lowRate
#print axioms highRate
#print axioms gap
#print axioms entropyRate
#print axioms above1008

end IndexGap127
