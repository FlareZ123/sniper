import Std

/-! Independent finite high-frequency certificate via the Wronskian flux.
The analytic review derives the exact modulus of E + i*c*E' using
Im(conj(W)*W')=1. Monotonicity in 1/c reduces to c=2/3. Here the
15 translated integer polynomials are verified with kernel reduction. -/
namespace CircleFlux116

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat :=
  if k ≤ n then fact n / (fact k * fact (n-k)) else 0

def oddProd : Nat → Nat
  | 0 => 1
  | j+1 => (2*j+1)*oddProd j

def b (m j : Nat) : Nat :=
  if j ≤ m then choose (m+j) (2*j) * (oddProd j)^2 else 0

def p (m k : Nat) : Nat :=
  if k ≤ m then choose m k * fact (2*(m-k)+1) else 0

def s (m k : Nat) : Int :=
  let main := Int.ofNat (4*(List.range (k+1)).foldl (fun r i => r + p m i*p m (k-i)) 0)
  if k ≤ m+1 then
    let j := m+1-k
    main - Int.ofNat ((2^m*fact m)^2) *
      (Int.ofNat (9*b m j + 4*b (m+1) j) - (if j=0 then 12 else 0))
  else main

def shifted (m : Nat) (cs : Array Int) (i : Nat) : Int :=
  let u := if m=2 then 169 else (m+2)^2
  let v := if m=2 then 9 else 1
  (List.range (2*m+1-i)).foldl (fun r h =>
    let k := i+h
    r + cs.getD k 0 * Int.ofNat (choose k i*u^h*v^(2*m-k))) 0

def check (m : Nat) : Bool :=
  let cs := ((List.range (2*m+1)).map (s m)).toArray
  (List.range (2*m+1)).all (fun i => decide (0<shifted m cs i))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem case_2 : check 2 = true := by decide
theorem case_3 : check 3 = true := by decide
theorem case_4 : check 4 = true := by decide
theorem case_5 : check 5 = true := by decide
theorem case_6 : check 6 = true := by decide
theorem case_7 : check 7 = true := by decide
theorem case_8 : check 8 = true := by decide
theorem case_9 : check 9 = true := by decide
theorem case_10 : check 10 = true := by decide
theorem case_11 : check 11 = true := by decide
theorem case_12 : check 12 = true := by decide
theorem case_13 : check 13 = true := by decide
theorem case_14 : check 14 = true := by decide
theorem case_15 : check 15 = true := by decide
theorem case_16 : check 16 = true := by decide

theorem largeBase : (5*2^17*fact 17)^4 < 16*19^63 := by decide
#print axioms case_2
#print axioms case_3
#print axioms case_4
#print axioms case_5
#print axioms case_6
#print axioms case_7
#print axioms case_8
#print axioms case_9
#print axioms case_10
#print axioms case_11
#print axioms case_12
#print axioms case_13
#print axioms case_14
#print axioms case_15
#print axioms case_16
#print axioms largeBase
end CircleFlux116
