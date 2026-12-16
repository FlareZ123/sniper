import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def rectCount (m a x y : Nat) : Nat :=
  ((List.range m).map (fun i => i + 1)).countP (fun j =>
    let r := (a*j) % (2*m)
    a+2 <= r && r <= m && (j <= x || r < a+y))

def checkPair (m a b : Nat) : Bool :=
  (List.range (m-2*b)).all (fun i =>
    let x := b+1+i
    (List.range (m-2*a)).all (fun k =>
      let y := a+1+k
      2*(rectCount m a x y + rectCount m b y x) > x+y))

theorem exceptions33 : (List.range 7).all (fun i => checkPair (14+i) 3 3) = true := by decide
theorem exceptions35 : (List.range 3).all (fun i => checkPair (23+i) 3 5) = true := by decide
theorem exceptions37 : checkPair 32 3 7 = true := by decide
theorem exceptions55 : checkPair 38 5 5 && checkPair 39 5 5 = true := by decide
theorem threshold_counterexample :
  2*(rectCount 13 3 10 10 + rectCount 13 3 10 10) = 20 := by decide

theorem remainder_low (Q A T : Int) (hA : 0 < A) (hQ : 2*A <= Q)
    (hT0 : 0 <= T) (hT : T <= 2*A) : T*Q <= 2*A*Q+2*A*T := by
  have h := Int.mul_le_mul_of_nonneg_right hT (by omega : 0 <= Q)
  have h' := Int.mul_nonneg (by omega : 0 <= 2*A) hT0
  omega

theorem both_tail_large (p w z wz : Int) (hz : 0 < z)
    (h1 : 3*wz <= 2*p) (h2 : 12*w <= wz) :
    0 < p-wz-6*w+z := by omega

#print axioms exceptions33
#print axioms exceptions35
#print axioms exceptions37
#print axioms exceptions55
#print axioms threshold_counterexample
#print axioms remainder_low
#print axioms both_tail_large
