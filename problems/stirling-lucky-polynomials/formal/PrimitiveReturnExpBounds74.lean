import Std

namespace PrimitiveReturnExpBounds74

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def sumUpTo : Nat -> (Nat -> Nat) -> Nat
  | 0, f => f 0
  | n + 1, f => sumUpTo n f + f (n + 1)

def expNum (p q N : Nat) : Nat :=
  sumUpTo N (fun k => p ^ k * q ^ (N - k) * (fact N / fact k))

def expDen (q N : Nat) : Nat := q ^ N * fact N

def tailNum (p q N : Nat) : Nat := p ^ (N + 1) * ((N + 2) * q)

def tailDen (p q N : Nat) : Nat :=
  q ^ (N + 1) * fact (N + 1) * ((N + 2) * q - p)

theorem exp_412_125_gt_27 :
    expNum 412 125 36 > 27 * expDen 125 36 := by decide

theorem exp_347_500_gt_2 :
    expNum 347 500 36 > 2 * expDen 500 36 := by decide

theorem exp_27_125_upper_lt_1250_1007 :
    1007 * (expNum 27 125 36 * tailDen 27 125 36 +
      tailNum 27 125 36 * expDen 125 36) <
    1250 * expDen 125 36 * tailDen 27 125 36 := by decide

#print axioms exp_412_125_gt_27
#print axioms exp_347_500_gt_2
#print axioms exp_27_125_upper_lt_1250_1007

end PrimitiveReturnExpBounds74
