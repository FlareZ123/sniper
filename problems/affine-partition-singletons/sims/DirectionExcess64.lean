import Std

namespace DirectionExcess64

/-- The arithmetic consequences of the parallel-pair identity. -/
theorem pairLower (q m ju jf c : Nat)
    (hq : q = 2*m) (hj : ju + jf >= m-2)
    (hc : c >= q*ju + m*jf) : c >= m*(m-2) := by
  have hqm : m <= q := by omega
  have h1 := Nat.mul_le_mul_right ju hqm
  have h2 := Nat.mul_le_mul_left m hj
  rw [Nat.mul_add] at h2
  omega
theorem pairBudget (q m ju jf c e z : Nat)
    (hq : q = 2*m) (hj : ju+jf >= m-2)
    (hc : c >= q*ju + m*jf)
    (hs : m*jf <= 3*e + (q-4)*z) :
    q*(m-2) <= c + 3*e + (q-4)*z := by
  have h := Nat.mul_le_mul_left q hj
  rw [Nat.mul_add] at h
  have hqf : q*jf = 2*(m*jf) := by rw [hq, Nat.mul_assoc]
  omega

/-- Combine the pair budget with the maximum repeated-direction weight M. -/
theorem combinedBudget (q m e M z c : Nat)
    (hz : z <= M) (hc : 2*c <= (M+1)*e)
    (h : q*(m-2) <= c + 3*e + (q-4)*z) :
    2*(q*(m-2)) <= (M+7)*e + 2*((q-4)*M) := by
  have hz' := Nat.mul_le_mul_left (q-4) hz
  have hE : (M+7)*e = (M+1)*e + 6*e := by
    rw [show M+7 = (M+1)+6 by omega, Nat.add_mul]
  omega

/-- All four necessary scalar inequalities, with the union-of-lines projection bound. -/
def allowed (q e M : Nat) : Bool :=
  let m := q/2
  M < q && (M+1)*(q+1) <= e+q+m+1+(M+1)*M/2 &&
  2*(m*(m-2)) <= (M+1)*e &&
  2*(q*(m-2)) <= (M+7)*e + 2*((q-4)*M)

def excluded (q b : Nat) : Bool :=
  (List.range b).all fun e => (List.range q).all fun M => !allowed q e M

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound8 : excluded 8 8 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound16 : excluded 16 32 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound32 : excluded 32 106 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound64 : excluded 64 320 = true := by decide +kernel

#print axioms pairLower
#print axioms pairBudget
#print axioms combinedBudget
#print axioms bound8
#print axioms bound16
#print axioms bound32
#print axioms bound64
end DirectionExcess64
