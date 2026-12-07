import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ShearMoment30

-- Degree budget for a first derivative after extracting a pth power.
theorem derivative_degree (p r s : Nat) (_hp : 3 <= p)
    (hs : p <= s) (h : r + s = p*p - 2) : r + p <= p*p - 2 := by
  omega

theorem mixed_degree (p : Nat) (hp : 3 <= p) :
    (p*p - 1 - 2*p) + (p - 1) = p*p - p - 2 := by
  have h : 2*p+1 <= p*p := by
    have h' : 3*p <= p*p := Nat.mul_le_mul_right p hp
    omega
  omega

-- All fields used below have the form Fp[i]/(i^2-d), with d nonsquare.
def add (p a b : Nat) : Nat := ((a%p+b%p)%p)+p*((a/p+b/p)%p)
def mul (p d a b : Nat) : Nat :=
  ((a%p*(b%p)+d*(a/p)*(b/p))%p)+p*((a%p*(b/p)+(a/p)*(b%p))%p)
def neg (p a : Nat) : Nat := ((p-a%p)%p)+p*((p-a/p%p)%p)
def pow (p d a : Nat) : Nat -> Nat
  | 0 => 1
  | n+1 => mul p d a (pow p d a n)
def trace (p a : Nat) : Nat := (2*(a%p))%p

def digitPowerSum (p d n r : Nat) : Nat :=
  (List.range (p*p)).foldl (fun u x =>
    if trace p x == r then add p u (pow p d x n) else u) 0

def moment (p d i : Nat) : Nat :=
  let U := (List.range p).map (digitPowerSum p d (p*p-1-i*p))
  let V := (List.range p).map (digitPowerSum p d (i*p-1))
  (List.range p).foldl (fun u x =>
    (List.range p).foldl (fun v y =>
      if x+y >= p then add p v (mul p d U[x]! V[y]!) else v) u) 0

def coeffTest (p d : Nat) : Bool :=
  moment p d 1 == p-1 && moment p d 2 == (p+1)/2

def annihilatorTest (p d : Nat) : Bool :=
  (List.range (p*p)).all fun a => (List.range (p*p)).all fun b =>
    let c := add p (mul p d (p-1) (pow p d a p))
                   (mul p d ((p+1)/2) (pow p d b p))
    (c != 0) || (b == add p a a)

theorem p3_coeff : coeffTest 3 2 = true := by decide
theorem p5_coeff : coeffTest 5 2 = true := by decide
theorem p7_coeff : coeffTest 7 3 = true := by decide
theorem p3_annihilator : annihilatorTest 3 2 = true := by decide
theorem p5_annihilator : annihilatorTest 5 2 = true := by decide
theorem p7_annihilator : annihilatorTest 7 3 = true := by decide

#print axioms derivative_degree
#print axioms mixed_degree
#print axioms p3_coeff
#print axioms p5_coeff
#print axioms p7_coeff
#print axioms p3_annihilator
#print axioms p5_annihilator
#print axioms p7_annihilator
end ShearMoment30
