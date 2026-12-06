import Std

namespace OddMassAgent48

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def choose (n k : Nat) : Nat := if k <= n then fact n / (fact k * fact (n-k)) else 0

def upper (m : Nat) : Rat :=
  ((List.range ((m-1)/6)).map (fun i =>
    let q := i+1
    (Rat.ofInt (Int.ofNat (choose ((m-2)/3) q * (m-6*q)))) /
      (Rat.ofInt (Int.ofNat (m * choose m (3*q)))))).foldl (· + ·) 0

def check (m : Nat) : Bool := decide (upper m < (2 : Rat) / Rat.ofInt (Int.ofNat (m*(m+3))))

theorem allSmall : ((List.range 62).all fun i => check (i+2)) = true := by decide +kernel

theorem small (m : Nat) (h2 : 2 ≤ m) (h64 : m < 64) : check m = true := by
  have hm : m-2 < 62 := by omega
  have hp := List.all_eq_true.mp allSmall (m-2) (List.mem_range.mpr hm)
  have he : m-2+2=m := by omega
  simpa only [he] using hp

theorem largeQ2Constant : 40*40^4 < 55*39*38*36*35 := by decide

theorem largeTailConstant : 55*64 + 10000 < 4*64^2 := by decide

theorem oddMassGap (m : Nat) (h : 2 ≤ m) :
  4*(m+9)*m > 4*(m-1)*(m+3) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  grind

#print axioms allSmall
#print axioms small
#print axioms largeQ2Constant
#print axioms largeTailConstant
#print axioms oddMassGap
end OddMassAgent48
