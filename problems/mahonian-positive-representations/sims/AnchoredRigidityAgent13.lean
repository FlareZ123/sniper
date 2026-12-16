import Std

namespace AnchoredRigidityAgent13

-- A two-piece affine conditional expectation is globally additive only when
-- the comparison kernel has two separate comparator contributions.
theorem kernel_coefficients (a b c d e f : Int)
    (hc : c = f) (hx : a-b = e-f) (hy : b-c = d-e) :
    d = a ∧ e = a+c-b := by omega

-- Exact normalized five-bit quadratic kernel. Pair order is lexicographic.
def bit (m i : Nat) : Int := if m.testBit i then 1 else 0

def kernel (m : Nat) : Int :=
  let a := bit m 0; let b := bit m 1; let c := bit m 2
  let d := bit m 3; let e := bit m 4
  a+b+c+2*d+3*e-a*b-a*c+a*d-a*e+2*b*c-b*d-b*e-c*d-c*e-2*d*e

def vals : List Int := (List.range 32).map kernel

def hist : List Nat := (List.range 6).map fun i => vals.count (Int.ofNat i)

theorem kernel_values : vals = [0,1,1,1,1,1,4,3,2,4,2,3,2,3,4,4,
     3,3,3,2,3,2,5,3,3,4,2,2,2,2,3,2] := by decide
theorem binomial_histogram : hist = [1,5,10,10,5,1] := by decide
theorem kernel_range : ∀ i : Fin 32, 0 ≤ kernel i.val ∧ kernel i.val ≤ 5 := by decide

-- For a nonnegative pair table vanishing at (0,0), a negative mixed
-- coefficient of -m forces at least m units of unary mass.
theorem negative_edge_mass (a b c m : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (h : c-a-b = -m) : m ≤ a+b := by omega

-- Aggregate deficit, a certificate against integer nonnegative tables;
-- identical inequality in the analytic proof applies to real tables.
theorem mass_deficit (x01 x02 x04 x13 x14 x23 x24 x34 : Int)
    (h01 : 1 ≤ x01) (h02 : 1 ≤ x02) (h04 : 1 ≤ x04)
    (h13 : 1 ≤ x13) (h14 : 1 ≤ x14) (h23 : 1 ≤ x23)
    (h24 : 1 ≤ x24) (h34 : 2 ≤ x34)
    (budget : x01+x02+x04+x13+x14+x23+x24+x34 ≤ 8) : False := by omega

-- Coefficient elimination bound for t=2 uses M=8; M=7 fails.
theorem inflation_M_two : 8^3 > 6*8^2+3*(2*2-1)*8+2*2*(2-1) ∧
    7^3 ≤ 6*7^2+3*(2*2-1)*7+2*2*(2-1) := by decide

-- Cross-term cancellation forces the +/-1 signs once a change of size two
-- has exhausted the normalized variance. Arithmetic formulation only.
theorem signs_of_variation (a b h : Int) (hh : h=1 ∨ h= -1)
    (ha : a=0 ∨ a= -2*h) (hb : b=0 ∨ b= -2*h) :
    (h+a=1 ∨ h+a= -1) ∧ (h+b=1 ∨ h+b= -1) := by omega

end AnchoredRigidityAgent13

#print axioms AnchoredRigidityAgent13.kernel_coefficients
#print axioms AnchoredRigidityAgent13.kernel_values
#print axioms AnchoredRigidityAgent13.binomial_histogram
#print axioms AnchoredRigidityAgent13.kernel_range
#print axioms AnchoredRigidityAgent13.mass_deficit
#print axioms AnchoredRigidityAgent13.inflation_M_two
#print axioms AnchoredRigidityAgent13.signs_of_variation
