import Std

/-! Finite integer certificate for the infinite-family limit, x=292.
The analytic convergence and ratio bound are established in prose. -/
namespace PolymatroidInfinite31
set_option maxHeartbeats 0
set_option maxRecDepth 200000
set_option exponentiation.threshold 10000

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def common : Nat := fac 101 * fac 130

def term (j r k : Nat) : Nat :=
  if r ≤ j ∧ k ≤ j then
    (common / (fac (j-r) * fac (j+27+r))) * fac 27 * (fac j / fac (j-k)) * 292^(j-k)
  else 0

def termSum (j k : Nat) : Nat := ((List.range 3).map (fun r => term j r k)).sum

def signed (j k : Nat) : Int :=
  if j % 2 = 0 then Int.ofNat (termSum j k) else -(Int.ofNat (termSum j k))

def S (k : Nat) : Int := ((List.range 101).map (fun j => signed j k)).sum

def E (k : Nat) : Int := Int.ofNat (2*termSum 101 k)

def M : Int := Int.ofNat common

theorem lower0 : 38*M < (S 0-E 0)*10^10 := by decide

theorem upper1 : (Int.ofNat (S 1).natAbs+E 1)*10^12 < 530*M := by decide

theorem lower2 : 67*M < (S 2-E 2)*10^11 := by decide

theorem negativeLimit : (Int.ofNat (S 1).natAbs+E 1)^2 < (S 0-E 0)*(S 2-E 2) := by decide

theorem firstPositive : S 0-E 0 > 0 := by decide

theorem secondPositive : S 2-E 2 > 0 := by decide

#print axioms lower0
#print axioms upper1
#print axioms lower2
#print axioms negativeLimit
#print axioms firstPositive
#print axioms secondPositive
end PolymatroidInfinite31
