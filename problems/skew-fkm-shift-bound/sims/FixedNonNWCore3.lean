import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace FixedNonNWCore3

theorem evenPower (b : Nat) (hb : b % 2 = 0) : (-1 : Int)^b = 1 := by
  have h : b = 2*(b/2) := by omega
  calc
    (-1:Int)^b = (-1:Int)^(2*(b/2)) := congrArg (fun n : Nat => (-1:Int)^n) h
    _ = 1 := by rw [Int.pow_mul, show (-1:Int)^2 = 1 by decide, Int.one_pow]

theorem oddTransport (m d b : Nat) (hm : m = d+b) (hb : b%2=1) :
    (-1:Int)^(m+1) = (-1:Int)^d := by
  have h : m+1=d+(b+1) := by omega
  rw [h, Int.pow_add, evenPower (b+1) (by omega)]
  simp

theorem evenTransport (m d b : Nat) (hm : m=d+b) (hb : b%2=0) :
    (-1:Int)^m = (-1:Int)^d := by
  rw [hm, Int.pow_add, evenPower b hb]
  simp

theorem balancedDerivativeMismatch (R m d b : Nat) (hR : R>0)
    (hm : m=d+b) (hb : b%2=0) :
    (-1:Int)^(2*R+m-1) = -((-1:Int)^d) := by
  let e := 2*R+b-2
  have he : e%2=0 := by omega
  have h : 2*R+m-1=d+e+1 := by omega
  rw [h, Int.pow_add, Int.pow_add, evenPower e he]
  simp

theorem offsetDigitLegal (R S k : Nat) (hS : 0<S) (hR : S<R) (hk : k<S) :
    k+1≤R-1 := by omega

theorem constantLoss (m S : Nat) (h : S≥m+3) :
    2*(m+1)+(m+1)^2+2*(m+1)*S ≤ 4*S^2 := by
  have h1 : m+1≤S := by omega
  have h2 : 1≤S := by omega
  have a : 2*(m+1)≤2*S := Nat.mul_le_mul_left 2 h1
  have b : (m+1)^2≤S^2 := by
    rw [Nat.pow_two,Nat.pow_two]
    exact Nat.mul_le_mul h1 h1
  have c : 2*(m+1)*S≤2*S*S := Nat.mul_le_mul_right S a
  have d : 2*S≤S^2 := by
    rw [Nat.pow_two]
    exact Nat.mul_le_mul_right S (by omega)
  calc
    _ ≤ 2*S+S^2+2*S*S := Nat.add_le_add (Nat.add_le_add a b) c
    _ ≤ S^2+S^2+2*S*S := Nat.add_le_add_right (Nat.add_le_add_right d (S^2)) (2*S*S)
    _ = 4*S^2 := by grind

#print axioms evenPower
#print axioms oddTransport
#print axioms evenTransport
#print axioms balancedDerivativeMismatch
#print axioms offsetDigitLegal
#print axioms constantLoss
end FixedNonNWCore3
