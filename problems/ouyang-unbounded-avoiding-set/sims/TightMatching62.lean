import Std.Tactic

/- Scalar algebra for the overlap-entropy and factorial-moment proofs,
   plus an exact finite certificate of the six-label rainbow relation.
   The group counting and real convexity/expectation steps are analytic. -/
namespace TightMatching62
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Equality in the elementary excess bound forces both sides tight. -/
theorem tightSizes (a b k e N r : Nat) (hab : a+b=N+e)
    (hr : k*e <= r) (ha : r <= a) (hb : r <= b)
    (hN : N+e=2*(k*e)) : a=k*e /\ b=k*e /\ r=k*e := by omega

/-- The non-tight overlap gap cancels all isolated-vertex counts. -/
theorem driftGap (k u iB delta : Rat) (h : u-iB=(k-1)*delta) :
    (2*k-1)*u-((k-1)*u+k*iB)=k*(k-1)*delta := by grind

/-- The actual two-step overlap regression, before dividing by k^2. -/
theorem regression (k z u W zNext iB : Rat) (hk : 1 <= k)
    (hW : k*W <= (k-1)*z+u) (hN : k*zNext <= (k-1)*W+iB) :
    k^2*zNext <= (k-1)^2*z+(k-1)*u+k*iB := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hN (show 0 <= k by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hW (show 0 <= k-1 by grind)
  grind

/-- The exact rational recurrence obtained from the two moment bounds. -/
theorem factorialRecurrence (k r M L P : Rat) (_hk : 2 <= k)
    (hr : 2 <= r) (hrk : r <= k-1)
    (h1 : (r-1)*L <= k*(L-M))
    (h2 : k*(L-M) <= (k-r+1)*P-r*M) :
    (r*(2*k-r+1)-k)*M <= (k-r+1)^2*P := by
  have hkp : 0 <= k-r+1 := by grind
  have hA := Rat.mul_le_mul_of_nonneg_left h1 (show 0 <= k by grind)
  have hB := Rat.mul_le_mul_of_nonneg_left h2 hkp
  have hC : (r-1)*k*M <= (k-r+1)*(k*(L-M)) := by grind
  grind

/-- A simpler factorial denominator for telescoping. -/
theorem factorialDenominator (k r : Rat) (h : r <= k+1) :
    (r-1)*(2*k-r+1) <= r*(2*k-r+1)-k := by grind

/-- The cheap-pair threshold entropy constant. -/
theorem ratioBound (t : Rat) (ht : 2 <= t) :
    t*(2*t-1) <= 6*(t-1)^2 := by
  have h := Rat.mul_nonneg (show 0 <= t-2 by grind) (show 0 <= 4*t-3 by grind)
  grind

-- Six explicit involutions on X={0,...,4}, Y={5,...,10}.
def perms : Array (Array Nat) := #[
  #[8,7,10,6,9,5,3,1,0,4,2],
  #[5,10,7,8,9,0,6,2,3,4,1],
  #[8,10,9,6,5,4,3,7,0,2,1],
  #[5,6,7,9,10,0,1,2,8,3,4],
  #[5,6,10,7,8,0,1,3,4,9,2],
  #[6,7,8,9,5,4,0,1,2,3,10]]

def p (i x : Nat) : Nat := perms[i]![x]!

def trajectory (x : Nat) : Nat := (List.range 6).foldl (fun x i => p i x) x

theorem permutationCertificate :
    (List.range 6).all (fun i => (List.range 11).all (fun x =>
      p i x < 11 && p i (p i x) == x)) = true := by decide

theorem privatePointCertificate :
    (List.range 6).all (fun i => (List.range 6).all (fun j =>
      if i == j then p i (5+j) == 5+j else p i (5+j) < 5)) = true := by decide

theorem rainbowIdentityCertificate :
    (List.range 11).all (fun x => trajectory x == x) = true := by decide

#print axioms tightSizes
#print axioms driftGap
#print axioms regression
#print axioms factorialRecurrence
#print axioms factorialDenominator
#print axioms ratioBound
#print axioms permutationCertificate
#print axioms privatePointCertificate
#print axioms rainbowIdentityCertificate
end TightMatching62
