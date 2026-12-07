import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 100000

namespace RankTiltFiber23

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def rising (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (x+n+1)*rising x n

-- p=3/25, q=71/100, g=6601/1704, qg=6601/2400,
-- c=qg/(2p)=6601/576, B^6=N/D.
def N : Nat := 20000^6*100^3
def D : Nat := 6601^6*29*17^2

theorem pair15_16 : (fact 15*fact 16)^6*D^31*10000^12 ≥ N^31*7739^12 := by decide
theorem single16 : (fact 16)^6*D^16*200^6 ≥ N^16*213^6 := by decide
theorem growth17 : 17^6*D ≥ N := by decide
theorem qg_lt_three : 6601 ≤ 3*2400 := by decide
theorem ratio_large : 288*17*6000 ≥ 2*6601*100 := by decide
theorem endpoint_large : 6000*288^2 ≥ 2*6601^2 := by decide
theorem overhead_degree16 : 16*6601 ≤ 184*576 := by decide
theorem overhead_degree28 : 28*6601 ≤ 321*576 := by decide

-- Exact polynomial-overhead base inequalities, with no floating-point arithmetic.
theorem overhead31_base :
    3*(16*20000+1)*rising (16*20000) 184*100^20000 ≤ fact 184*109^20000 := by decide
theorem overhead31_growth : 100*20001^185 ≤ 109*20000^185 := by decide
theorem overhead32_base :
    3*(28*6000+1)*rising (28*6000) 321*2^6000 ≤ fact 321*3^6000 := by decide
theorem overhead32_growth : 2*6001^322 ≤ 3*6000^322 := by decide

-- Linear correction can be charged to factorial imbalance: integer cross multiplication.
theorem correction_factor (m a R c : Nat) (h : a ≤ m) :
    a*(R+c*m) ≤ m*(R+c*a) := by
  have hr := Nat.mul_le_mul_right R h
  calc
    a*(R+c*m) = a*R+a*c*m := by simp [Nat.mul_add, Nat.mul_assoc]
    _ ≤ m*R+a*c*m := Nat.add_le_add_right hr _
    _ = m*(R+c*a) := by simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

#print axioms pair15_16
#print axioms single16
#print axioms growth17
#print axioms qg_lt_three
#print axioms ratio_large
#print axioms endpoint_large
#print axioms overhead_degree16
#print axioms overhead_degree28
#print axioms overhead31_base
#print axioms overhead31_growth
#print axioms overhead32_base
#print axioms overhead32_growth
#print axioms correction_factor

end RankTiltFiber23
