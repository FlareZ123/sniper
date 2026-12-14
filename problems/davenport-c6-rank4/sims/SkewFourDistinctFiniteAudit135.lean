import Std

def checkedPrimes : List Nat := [43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101]

def primeCheck (p : Nat) : Bool :=
  p >= 2 && (List.range p).all (fun d => d < 2 || p % d != 0)

def normalizedTupleCount (p : Nat) : Nat :=
  (p - 2) * (p - 3) * (p - 4)

def totalChecked : Nat :=
  checkedPrimes.foldl (fun acc p => acc + normalizedTupleCount p) 0

theorem checked_moduli_are_prime : checkedPrimes.all primeCheck = true := by decide

theorem exact_tuple_total : totalChecked = 4922412 := by decide

theorem each_prime_has_expected_count :
    checkedPrimes.map normalizedTupleCount =
      [63960, 85140, 124950, 175560, 195054, 262080, 314364,
       342930, 438900, 511920, 635970, 830490, 941094] := by decide
