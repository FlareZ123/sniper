import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace C4FreeTI

def qBound (i b c : Nat) : Nat := if i-b ≤ 1 ∨ c ≤ 3 then 0 else min (i-b) c
def passes (a d n i b c : Nat) : Bool :=
  decide (d*(d-a)*b + a*a*(qBound i b c+2*c) < d*d*(2*(n/6)+1))
abbrev exceptional (i b c : Nat) : Prop :=
  (i=7 ∧ b=7 ∧ (c=3 ∨ c=9)) ∨ (i=8 ∧ b=8 ∧ c=7)
def check (n i b : Nat) : Bool :=
  if 3 ≤ i ∧ i+b ≤ n ∧ b ≤ i ∧ b ≤ 10 ∧ 2*(n/6) < b
      ∧ 6*b ≤ i*(i-1) ∧ n-i-b ≠ 1 ∧ ¬ exceptional i b (n-i-b) then
    let c := n-i-b
    passes 2 5 n i b c || passes 9 20 n i b c || passes 1 2 n i b c
  else true
def cells : Bool :=
  (List.range 36).all fun n =>
    (List.range (n+1)).all fun i =>
      (List.range (i+1)).all (check n i)
theorem finite_certificate : cells = true := by decide
theorem large_rounding (n i b c L : Nat) (hn : n=i+b+c)
    (hbi : b ≤ i) (hb : 11 ≤ b)
    (h : 25*L ≤ 15*b + 4*(i-b) + 8*c) :
    L ≤ 2*(n/6) := by omega
theorem small_order (n b : Nat) (hb : b ≤ 10) (h : 2*(n/6) < b) :
    n < 36 := by omega
theorem private_groups :
    (2*2*5+2^2 ≤ 6*2^2) ∧ (2*9*20+9^2 ≤ 6*9^2) ∧
    (2*1*2+1^2 ≤ 6*1^2) ∧
    (2*5 ≤ 4*2^2) ∧ (9*20 ≤ 4*9^2) ∧ (1*2 ≤ 4*1^2) := by decide
theorem charge_base :
    (3^3+3*2^3 ≤ 3*5^2) ∧
    (11^3+3*9^3 ≤ 11*20^2) ∧
    (1^3+3*1^3 ≤ 1*2^2) := by decide
end C4FreeTI

#print axioms C4FreeTI.finite_certificate
#print axioms C4FreeTI.large_rounding
#print axioms C4FreeTI.small_order
#print axioms C4FreeTI.private_groups
#print axioms C4FreeTI.charge_base
