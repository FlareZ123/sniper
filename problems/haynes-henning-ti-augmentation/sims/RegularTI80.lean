import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def ok4 (n i b : Nat) : Bool :=
  if 6 ≤ n ∧ i+b ≤ n ∧ b ≤ i ∧ 7*i ≤ 3*n ∧ 3*b+n ≤ 5*i ∧ 2*(n/6) < b then
    let c := n-i-b
    let a := min (c/4) ((4*i-4*b-c)/6)
    decide (26*i+13*a+156*(b-2*(n/6)-1) < 10*(4*b-3*i)+52*b)
  else true

def ok5 (n i b : Nat) : Bool :=
  if 6 ≤ n ∧ n % 2 = 0 ∧ i+b ≤ n ∧ b ≤ i ∧ 9*i ≤ 4*n ∧ 4*b+n ≤ 6*i ∧ 2*(n/6) < b then
    let c := n-i-b
    let a := min (c/5) ((5*i-5*b-c)/12)
    decide (63*i+21*a+140*(b-2*(n/6)-1) < 103*b)
  else true

def small (f : Nat → Nat → Nat → Bool) : Bool :=
  (List.range 35).all fun n =>
    (List.range (n+1)).all fun i =>
      (List.range (i+1)).all (f n i)

theorem small4 : small ok4 = true := by decide
theorem small5 : small ok5 = true := by decide

-- Scaled greedy potential: nonnegative, nondecreasing marginal costs.
-- d=4 weights have denominator 156: w3=13, w4=36.
theorem greedy4 : 12*13 = 156 ∧ 36+12*(36-13) = 2*156 ∧
    13 ≤ 36-13 := by decide
-- d=5 weights have denominator 560: w3=35, w4=84, w5=160.
theorem greedy5 : 16*35 = 560 ∧ 4*84+16*(84-35) = 2*560 ∧
    160+20*(160-84) = 3*560 ∧ 35 ≤ 84-35 ∧ 84-35 ≤ 160-84 := by decide

-- The two coarse linear bounds after counting candidate vertices.
theorem global4 (n i b : Int) (hi : 7*i ≤ 3*n) (hb : 21*b ≤ 8*n) :
    243*b+211*i+13*n ≤ 196*n := by omega
theorem global5 (n i b : Int) (hi : 9*i ≤ 4*n) (hb : 12*b ≤ 5*n) :
    164*b+294*i+21*n ≤ 220*n := by omega

-- For doubled integer cost L, the strict bound L < 2 floor(n/6)+1
-- implies ceil(L/2) ≤ floor(n/6).
theorem large4 (n L : Nat) (hn : 35 ≤ n) (h : 156*L ≤ 49*n) :
    L ≤ 2*(n/6) := by omega
theorem large5 (n L : Nat) (hn : 35 ≤ n) (even : n % 2 = 0) (h : 35*L ≤ 11*n) :
    L ≤ 2*(n/6) := by omega

#print axioms small4
#print axioms small5
#print axioms greedy4
#print axioms greedy5
#print axioms global4
#print axioms global5
#print axioms large4
#print axioms large5
