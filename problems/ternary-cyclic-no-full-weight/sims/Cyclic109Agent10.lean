import Std

/-! Independent finite certificate for Li--Yuan's C4.1/C4.2 at prime 109.
All polynomial products are ordinary F_3 coefficient products. No axioms
beyond Lean's ordinary logic; the analytic CRT / Fourier bridge is separate. -/
namespace Cyclic109Agent10
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def coeff (p : List Nat) (i : Nat) : Nat := p[i]?.getD 0

def mulCoeff (a b : List Nat) (k : Nat) : Nat :=
  ((List.range (k+1)).foldl (fun s i => s + coeff a i * coeff b (k-i)) 0) % 3

def mul (a b : List Nat) : List Nat :=
  (List.range (a.length + b.length - 1)).map (mulCoeff a b)

def digits (s : String) : List Nat := s.toList.map (fun c => c.toNat - '0'.toNat)

def f0 := digits "21"
def f1 := digits "2210020000211010012012121121"
def f2 := digits "2220110212021200001101101101"
def f3 := digits "2122121201200202210000100211"
def f4 := digits "2022022022000012101210220111"
def g := digits "21121200001012020220220202000010101101101012020000121221"
def q := digits "200221022222012201100001001012121022022202001110210212"
def x := digits "1222211221121222122112112221111111112111111121211111111111111112121111111211111111122211211221222121122112222"
def xm1 (n : Nat) : List Nat := [2] ++ List.replicate (n-1) 0 ++ [1]

def scale (c : Nat) (a : List Nat) : List Nat := a.map (fun z => c*z % 3)

-- Prime and exact Frobenius orbit length. All the quantities are literal.
def primeTrial (n : Nat) : Bool := n > 1 && (List.range n).all (fun k => k < 2 || n % k != 0)
def powmod (a m n : Nat) : Nat := (List.range m).foldl (fun z _ => z*a % n) 1

theorem n_prime : primeTrial 109 = true := by decide

theorem order27 : powmod 3 27 109 = 1 ∧
    (List.range 26).all (fun i => powmod 3 (i+1) 109 != 1) = true := by decide

theorem factor_degrees : [f1.length, f2.length, f3.length, f4.length] = [28,28,28,28] := by decide

theorem factor_coefficients : ([f0,f1,f2,f3,f4,g,q].all (fun p => p.all (fun a => a < 3))) = true := by decide

theorem monic_factors : ([f0,f1,f2,f3,f4].all (fun p => p.getLast? == some 1)) = true := by decide

theorem factor_product : mul (mul (mul (mul f0 f1) f2) f3) f4 = xm1 109 := by decide

theorem reciprocal13 : f3 = scale 2 f1.reverse := by decide

theorem reciprocal24 : f4 = scale 2 f2.reverse := by decide

theorem generator_product : g = mul (mul f0 f1) f3 := by decide

theorem witness_product : x = mul g q := by decide

theorem witness_full : x.length = 109 ∧ x.all (fun a => a == 1 || a == 2) = true := by decide

theorem witness_zero_sum : x.foldl (· + ·) 0 % 3 = 0 := by decide

-- Actual four-orbit support labels with negation pairing 0↔2,1↔3.
def opposite (i : Nat) : Nat := (i+2)%4
def bit (m i : Nat) : Bool := m.testBit i
def avoidsOpposite (m : Nat) : Bool := (List.range 4).all (fun i => !(bit m i && bit m (opposite i)))
def containsPair (m : Nat) : Bool := (List.range 4).any (fun i => bit m i && bit m (opposite i))
def smallSupport (m : Nat) : Bool := ((List.range 4).filter (bit m)).length <= 2

theorem pair_complement (m : Nat) : avoidsOpposite m = !containsPair m := by
  simp [avoidsOpposite, containsPair, List.all_eq_not_any_not]

theorem exact_count : ((List.range 16).filter avoidsOpposite).length = 9 := by decide

theorem conjectured_count : ((List.range 16).filter smallSupport).length = 11 := by decide

theorem strict_disproof : ((List.range 16).filter avoidsOpposite).length < ((List.range 16).filter smallSupport).length := by decide

-- Finite classification of smaller eligible prime lengths.
def oddOrder (n : Nat) : Nat := ((List.range n).drop 1).find? (fun i => powmod 3 i n == 1) |>.getD 0

def smallerEligible : List Nat := ((List.range 109).drop 4).filter (fun n => primeTrial n && oddOrder n % 2 == 1)

theorem smaller_primes : smallerEligible = [11,13,23,47,59,71,83,107] := by decide

theorem smaller_orders : smallerEligible.map (fun n => (n, oddOrder n)) = [(11,5),(13,3),(23,11),(47,23),(59,29),(71,35),(83,41),(107,53)] := by decide

#print axioms n_prime
#print axioms order27
#print axioms factor_degrees
#print axioms factor_coefficients
#print axioms monic_factors
#print axioms factor_product
#print axioms reciprocal13
#print axioms reciprocal24
#print axioms generator_product
#print axioms witness_product
#print axioms witness_full
#print axioms witness_zero_sum
#print axioms pair_complement
#print axioms exact_count
#print axioms conjectured_count
#print axioms strict_disproof
#print axioms smaller_primes
#print axioms smaller_orders

-- At length 13 all triples of nonzero cosets have a full-weight word
-- by dilation from this factor of degree four.
def a13 := digits "2201"
def b13 := digits "2221"
def c13 := digits "2011"
def d13 := digits "2111"
def g13 := digits "12201"
def q13 := digits "100200211"
def x13 := digits "1222212111111"

theorem factor_product_13 : mul (mul (mul (mul f0 a13) b13) c13) d13 = xm1 13 := by decide

theorem witness_13 : g13 = mul f0 c13 ∧ x13 = mul g13 q13 ∧
    x13.length = 13 ∧ x13.all (fun a => a == 1 || a == 2) = true := by decide

def firstPair13 : List Nat := [1,3,9,4,10,12]

def sumReps13 : List (Nat × Nat) := firstPair13.flatMap fun i =>
  firstPair13.filterMap fun j => if (i+j)%13 == 1 then some (i,j) else none

theorem unique_cross_13 : sumReps13 = [(4,10),(10,4)] := by decide

theorem two_cosets_length : (smallerEligible.filter (fun n => n != 13)).all
    (fun n => (n-1)/oddOrder n == 2 && n%3 == 2) = true := by decide

#print axioms factor_product_13
#print axioms witness_13
#print axioms unique_cross_13
#print axioms two_cosets_length
end Cyclic109Agent10
