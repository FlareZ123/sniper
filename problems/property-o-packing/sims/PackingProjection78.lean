import Std

set_option maxHeartbeats 0

namespace Packing78

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def deltaNum (k : Nat) : Int :=
  ((List.range (k+1)).map fun j =>
    let p : Nat := ((List.range j).map fun i => k+1+2*i-j).foldl (·*·) 1
    let a : Int := (fac k / fac j * (fac (2*k) / fac (k+j)) * 2^j * p : Nat)
    if j%2=0 then a else -a).foldl (·+·) 0

-- Exact scalar values, with denominator (2*k)!.
theorem delta_2 : 6 * deltaNum 2 = 1 * (fac 4 : Int) := by decide
theorem delta_3 : 15 * deltaNum 3 = 2 * (fac 6 : Int) := by decide
theorem delta_4 : 168 * deltaNum 4 = 23 * (fac 8 : Int) := by decide
theorem delta_5 : 7560 * deltaNum 5 = 1027 * (fac 10 : Int) := by decide
theorem delta_6 : 55440 * deltaNum 6 = 7523 * (fac 12 : Int) := by decide
theorem delta_7 : 540540 * deltaNum 7 = 73279 * (fac 14 : Int) := by decide
theorem delta_8 : 259459200 * deltaNum 8 = 35155363 * (fac 16 : Int) := by decide

def p9 (k : Int) : Int :=
  15 * ((362880) * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (-725760) * (k + 0) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (725760) * (k - 1) * (k + 1) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (-483840) * (k - 2) * (k + 0) * (k + 2) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (241920) * (k - 3) * (k - 1) * (k + 1) * (k + 3) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (-96768) * (k - 4) * (k - 2) * (k + 0) * (k + 2) * (k + 4) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
      + (32256) * (k - 5) * (k - 3) * (k - 1) * (k + 1) * (k + 3) * (k + 5) * (k + 7) * (k + 8) * (k + 9)
      + (-9216) * (k - 6) * (k - 4) * (k - 2) * (k + 0) * (k + 2) * (k + 4) * (k + 6) * (k + 8) * (k + 9)
      + (2304) * (k - 7) * (k - 5) * (k - 3) * (k - 1) * (k + 1) * (k + 3) * (k + 5) * (k + 7) * (k + 9)
      + (-512) * (k - 8) * (k - 6) * (k - 4) * (k - 2) * (k + 0) * (k + 2) * (k + 4) * (k + 6) * (k + 8)) - 2 * (362880 * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9))

theorem p9_identity (k : Int) : p9 k = 9600 * k^9 + 501120 * k^8 + 9596160 * k^7 + 102574080 * k^6 + 708301440 * k^5 + 3381194880 * k^4 + 12386173440 * k^3 + 40681854720 * k^2 + 111762927360 * k^1 + 179005075200 * k^0 := by
  unfold p9
  grind

theorem p9_positive (k : Int) (hk : 0 ≤ k) : 0 < p9 k := by
  rw [p9_identity]
  have h (c : Int) (d : Nat) (hc : 0 ≤ c) : 0 ≤ c*k^d := Int.mul_nonneg hc (Int.pow_nonneg hk)
  have h9 := h 9600 9 (by decide)
  have h8 := h 501120 8 (by decide)
  have h7 := h 9596160 7 (by decide)
  have h6 := h 102574080 6 (by decide)
  have h5 := h 708301440 5 (by decide)
  have h4 := h 3381194880 4 (by decide)
  have h3 := h 12386173440 3 (by decide)
  have h2 := h 40681854720 2 (by decide)
  have h1 := h 111762927360 1 (by decide)
  simp only [Int.pow_zero]
  omega

end Packing78

#print axioms Packing78.p9_identity
#print axioms Packing78.p9_positive
#print axioms Packing78.delta_8
