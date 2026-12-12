import Std

namespace MeteredBlock91

-- All-length propagation from one common block length; comparison before
-- that block is a finite obligation. No floating-point rate is involved.
theorem blockStep {a0 a1 b0 b1 p q : Nat}
    (h0 : b0 ≤ a0) (hLower : p * a0 ≤ q * a1)
    (hUpper : q * b1 ≤ p * b0) (hq : 0 < q) : b1 ≤ a1 := by
  have h : q * b1 ≤ q * a1 :=
    Nat.le_trans hUpper (Nat.le_trans (Nat.mul_le_mul_left p h0) hLower)
  exact Nat.le_of_mul_le_mul_left h hq

theorem strictBlockStep {a0 a1 b0 b1 p q : Nat}
    (h0 : b0 ≤ a0) (hLower : p * a0 < q * a1)
    (hUpper : q * b1 ≤ p * b0) : b1 < a1 := by
  have h : q * b1 < q * a1 :=
    Nat.lt_of_le_of_lt (Nat.le_trans hUpper (Nat.mul_le_mul_left p h0)) hLower
  exact Nat.lt_of_mul_lt_mul_left h

theorem propagate (a b : Nat → Nat) (base L p q : Nat)
    (hL : 0 < L) (hq : 0 < q)
    (hBase : ∀ m, m < base + L → b m ≤ a m)
    (hLower : ∀ m, base ≤ m → p * a m ≤ q * a (m + L))
    (hUpper : ∀ m, base ≤ m → q * b (m + L) ≤ p * b m) :
    ∀ m, b m ≤ a m := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hm : m < base + L
    · exact hBase m hm
    · have hsmall : m - L < m := by omega
      have hbase : base ≤ m - L := by omega
      have heq : m - L + L = m := by omega
      have h := blockStep (ih (m-L) hsmall) (hLower (m-L) hbase)
        (hUpper (m-L) hbase) hq
      simpa only [heq] using h

-- Integer products from the exact n=14,t=10 all-unordered pair run.
def divisors : List Nat := [99,194,190,183,167,139,125,131,136,138,139,139,141,140,139,136,136]
def scaleProduct : Nat := divisors.foldl (· * ·) 1

theorem n14CountCertificate :
    45757 * scaleProduct * 10^34 < 32760 * 121^34 := by decide

-- The displayed finite hazard certificate uses m=21 (first odd) and all
-- pairs m=22,...,55; only m=21,...,53 are needed for base counts to 54.
def prefixDots : List Int := [1141527095077730,
  64821288775625,683372065582348,152561791596764,1811887992616851,
  268874227906499,3666516727149969,452592057944652,6135634041112671,
  539402000073215,6600069557636904,554379465101426,5880571120474268,
  403640989273906,4163288160605690,316298460036876,3288491508536404,
  274275883279968,3080190671823226,270383270579950,3450157910018253,
  316303052914301,4221273756008199,411017484517650,5014480420084869,
  518563705272311,5834696652351754,460527718189643,4863681195812397,
  350475886303664,3595657741020969,249332540734573,2758140350076931,
  194531331673065,2535445439717358]

theorem n14PrefixSigns : prefixDots.all (fun z => z > 0) = true := by decide

#print axioms blockStep
#print axioms strictBlockStep
#print axioms propagate
#print axioms n14CountCertificate
#print axioms n14PrefixSigns
end MeteredBlock91
