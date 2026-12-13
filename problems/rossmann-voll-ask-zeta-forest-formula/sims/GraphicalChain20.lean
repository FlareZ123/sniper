import Std

namespace GraphicalChain20

-- The internal spanning-tree law interpolates four explicit trees at z=0
-- and a single tree at z=1. These are the resulting degree margins.
theorem internal_margins (z : Rat) (h0 : 0 ≤ z) (h1 : z ≤ 1) :
    let p01 := (1-z)/2
    let p02 := (1-z)/2
    let p12 := (1+z)/2
    let p6 := (3+z)/4
    0 ≤ p01 ∧ 0 ≤ p02 ∧ 0 ≤ p12 ∧ 0 ≤ p6 ∧ p6 ≤ 1 ∧
    p01+p02=1-z ∧ p01+p12=1 ∧ p02+p12=1 ∧
    2*p6+(1-z)/2=2 := by grind

theorem chain_step (y : Rat) (h0 : (1:Rat)/2 ≤ y) (h1 : y ≤ 1) :
    let x := 1-y/2
    (1:Rat)/2 ≤ x ∧ x ≤ 1 ∧ 0 ≤ 2*x-1 ∧ 2*x-1 ≤ 1 ∧
    2*x+y=2 ∧ 1+x ≥ 2*x ∧ 2*x ≥ 1 := by grind

theorem weight_sum (x : Rat) :
    2*(3+3*x+(2*x-1))-(3*(1+x)+3*(2*x)+1)=x := by grind

theorem recurrence_denominator (a : Int) (d : Nat) (ha : a % 2 = 1) :
    ((2: Int)*(d:Int)-a) % 2 = 1 := by omega

theorem sum_denominator (a b : Int) (ha : a % 2 = 1) :
    (a+2*b)%2=1 := by omega

#print axioms internal_margins
#print axioms chain_step
#print axioms weight_sum
#print axioms recurrence_denominator
#print axioms sum_denominator
end GraphicalChain20
