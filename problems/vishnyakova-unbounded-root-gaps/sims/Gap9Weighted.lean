import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Gap9Weighted

-- For weight a=A/B, if S_r(z)/(1-z)^(a+r) is (z d/dz)^r
-- applied to (1-z)^(-a), then H_r=B^r S_r obeys this recurrence.
def coeffAt (xs : List Int) (i : Nat) : Int := xs[i]?.getD 0

def step (A B : Int) (r : Nat) (xs : List Int) : List Int :=
  (List.range (r+2)).map fun (k : Nat) =>
    B * Int.ofNat k * coeffAt xs k +
      (if k = 0 then 0 else
        (A + B * (Int.ofNat r - Int.ofNat k + 1)) * coeffAt xs (k-1))

def powerNumerator (A B : Int) : Nat → List Int
  | 0 => [1]
  | r+1 => step A B r (powerNumerator A B r)

theorem power_length (A B : Int) (r : Nat) : (powerNumerator A B r).length = r+1 := by
  cases r <;> simp [powerNumerator, step]

-- Coefficientwise operation of multiplication by (1-z).
def timesOneMinus (xs : List Int) : List Int :=
  (List.range (xs.length+1)).map fun (k : Nat) =>
    coeffAt xs k - if k = 0 then 0 else coeffAt xs (k-1)

-- Degree-34 witness P(x)=x^32(2x-5)^2, weight a=1/2.
-- Integer coefficient list of 2^34 S_{34,1/2}(z).
def coeffs : List Int :=
  let h := powerNumerator 1 2 32
  let g := powerNumerator 1 2 33
  let f := powerNumerator 1 2 34
  (List.range 35).map fun (k : Nat) =>
    4 * coeffAt f k - 40 * coeffAt (timesOneMinus g) k +
      100 * coeffAt (timesOneMinus (timesOneMinus h)) k

-- Independent coefficient formula using the literal weighted samples.
def fac (n : Nat) : Int := (List.range n).foldl (fun (p : Int) (i : Nat) => p * (Int.ofNat i+1)) 1

-- Clear the common denominator 2^k k! in the direct convolution.
def binom (k i : Nat) : Int := fac k / (fac i * fac (k-i))

def binomHalfNumerator (n i : Nat) : Int :=
  (List.range i).foldl (fun (p : Int) (j : Nat) => p * (2*Int.ofNat n+1-2*Int.ofNat j)) 1

def weightHalfNumerator (k : Nat) : Int :=
  (List.range k).foldl (fun (p : Int) (j : Nat) => p * (2*Int.ofNat j+1)) 1

def sampled (k : Nat) : Int := (Int.ofNat k)^32 * (2*Int.ofNat k-5)^2

def directClearedCoeff (k : Nat) : Int :=
  (List.range (k+1)).foldl (fun s i =>
    s + (-1 : Int)^i * binom k i * binomHalfNumerator 34 i *
      weightHalfNumerator (k-i) * sampled (k-i)) 0

theorem direct_coefficients_match :
  (List.range 35).all (fun k =>
    2^k * fac k * coeffAt coeffs k == 2^34 * directClearedCoeff k) = true := by decide

def scaledEval (p q : Int) : Int :=
  (coeffs.reverse.foldl (fun (v, qp) c => (-p*v+c*qp, qp*q)) (0,1)).1

-- All numbers are positive rationals q=p/d; test S(-q).
def grid : List (Int × Int) := [
 (1,2596148429267413814265248164610048),(395,137438953472),
 (279,67108864),(159,16777216),(431,1048576),(19,8192),
 (1,128),(19,1024),(19,512),(267,4096),(431,4096),
 (159,1024),(235,1024),(159,512),(225,512),(19,32),
 (103,128),(267,256),(181,128),(245,128),(83,32),
 (225,64),(159,32),(235,32),(347,32),(73,4),(32,1),
 (64,1),(159,1),(534,1),(3160,1),(55168,1),(14745600,1),
 (1662461581197312,1)]

theorem endpoints : coeffAt coeffs 0 = 0 ∧ coeffAt coeffs 1 = 77309411328 ∧ coeffAt coeffs 34 = 144 := by decide

theorem grid_size : grid.length = 34 := by decide

theorem grid_positive : grid.all (fun x => 0 < x.1 && 0 < x.2) = true := by decide

theorem grid_order : (grid.zip (grid.drop 1)).all (fun (x,y) => x.1*y.2 < y.1*x.2) = true := by decide

theorem alternating_signs : grid.zipIdx.all (fun ((p,q),i) => 0 < (-1 : Int)^(i+1) * scaledEval p q) = true := by decide

#print axioms power_length
#print axioms direct_coefficients_match
#print axioms endpoints
#print axioms grid_size
#print axioms grid_positive
#print axioms grid_order
#print axioms alternating_signs

end Gap9Weighted
