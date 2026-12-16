import Std
namespace FMPQ8176

-- Factorial quotient, independently of A60's multiplicative binomial recurrence.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def binom (n k : Nat) : Int :=
  if k<=n then (fac n / (fac k * fac (n-k)) : Nat) else 0

-- The two-by-two Kreweras determinant for lambda=(51,44), mu=(6,0).
def ehr (m : Nat) : Int :=
  binom (m+45) 45 * binom (m+44) 44 -
  binom (m+51) 52 * binom (m+38) 37

def hcoeff (L : List Int) (k : Nat) : Int :=
  (List.range (k+1)).foldl (fun a j => a + (-1 : Int)^j * binom 90 j * L.getD (k-j) 0) 0

def determinantNumerator : List Int :=
  let L := (List.range 90).map ehr
  (List.range 90).map (hcoeff L)

def descentFormula : List Int :=
  (List.range 45).map fun k =>
    binom 45 k * binom 44 k -
    (if k=0 then 0 else binom 50 (k-1) * binom 39 (k+1))

-- Verify all 90 coefficients, including zeros above degree 44.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem determinant_equals_descents : determinantNumerator = descentFormula ++ (List.replicate 45 0) := by decide

structure Jet where
  v : Int
  u : Int
  w : Int
  deriving DecidableEq, Repr

def reverseJet (a : List Int) : Jet :=
  ⟨ (List.range 45).foldl (fun v (k:Nat) => v + a.getD k 0 * (-1)^ (44-k) * 36^k) 0,
    (List.range 44).foldl (fun u (k:Nat) => u + (44-(k:Int))*a.getD k 0*(-1)^(43-k)*36^k) 0,
    (List.range 43).foldl (fun w (k:Nat) => w + (44-(k:Int))*(43-(k:Int))*a.getD k 0*(-1)^(42-k)*36^k) 0 ⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem independent_exact_jet : reverseJet descentFormula =
  ⟨-6834552339493441306813169771159283676611658471155612342977337887771,
    268380440155532380338512593579809202456734991413949957592642134556008,
    -52098984675685608737652586390498533470544392988778080478138245813022756⟩ := by decide

def defect (j : Jet) := j.u*j.u-j.v*j.w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem determinant_negative : defect (reverseJet determinantNumerator) < 0 := by
  rw [determinant_equals_descents]
  decide

#print axioms determinant_equals_descents
#print axioms independent_exact_jet
#print axioms determinant_negative
end FMPQ8176
