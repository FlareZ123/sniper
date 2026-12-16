import Std

/- Exact finite support for the analytic all-parameter matching identity.
   No native_decide, no external axioms. -/
namespace Matching92
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat :=
  if k > n then 0 else fac n / (fac k * fac (n-k))

def sg (n : Nat) : Int := if n % 2 = 0 then 1 else -1

def alt (a k : Nat) : Int :=
  ((List.range (2*k+1)).map fun j =>
    sg j * Int.ofNat (choose (2*k) j * fac (a+j) * fac (a+2*k-j))).sum

def rhs (a k : Nat) : Int :=
  Int.ofNat (fac a * fac (a+k) * fac (2*k) / fac k)

-- All 169 coefficient cases in the square, checked by kernel reduction.
theorem coefficientGrid :
  (List.range 13).all (fun a => (List.range 13).all (fun k => alt a k == rhs a k)) = true := by decide

-- The normalization in the ordinary (q=1) matching identity is exactly
-- 1/(N^2(N-1)) after cancellation of the two factorial ratios.
theorem ordinaryNormalization (m : Nat) :
    fac (m+2) * fac (m+2) =
    (m+2)*(m+2)*(m+1) * (fac m * fac (m+1)) := by
  simp [fac]
  ac_rfl

-- The intersection and symmetric-difference sizes, for a monomial of
-- the product e_{m+j} e_{m+2q-j}, have the asserted forms.
theorem intersectionSizes (m q j i l u n : Nat)
    (hn : n = m + 2*q) (_hj : j ≤ 2*q)
    (hs : 2*i+l = 2*m+2*q) (hpartition : i+l+u=n) :
    i = m+u ∧ l = 2*(q-u) ∧ u ≤ q := by omega

-- At the special endpoint with multiplicity d0 in the reversed
-- polynomial, the matching minimum 2 max(0,d0-q) becomes the stated
-- generator endpoint exponent after d factors.
theorem endpointMultiplicity (m q d : Nat) :
    2*((m+2*q-d)-q) = 2*(m+q-d) := by omega

#print axioms coefficientGrid
#print axioms ordinaryNormalization
#print axioms intersectionSizes
#print axioms endpointMultiplicity
end Matching92
