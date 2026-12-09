import Std

/- Exact finite-field coefficient certificate for the simple-pole jet theorem.
   All coefficients are reduced modulo 73. -/
namespace ReflectionJets73Agent2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def p : Nat := 73

def factMod (n : Nat) : Nat :=
  (List.range n).foldl (fun a i => (a * (i+1)) % p) 1

def powMod (a n : Nat) : Nat :=
  (List.range n).foldl (fun b _ => (b*a) % p) 1

def denom (k : Nat) : Nat := (powMod 2 (2*k) * factMod (2*k+1)) % p

def hCoeff (k : Nat) : Nat := powMod (denom k) 71

def hs : List Nat := (List.range 36).map hCoeff

def conv (a b : List Nat) : List Nat :=
  (List.range 36).map fun k =>
    ((List.range (k+1)).foldl (fun s i => (s + a[i]! * b[k-i]!) % p) 0)

def hPower (j : Nat) : List Nat :=
  (List.range j).foldl (fun a _ => conv a hs) (1 :: List.replicate 35 0)

theorem denominatorsInvertible : (List.range 36).all
    (fun k => (denom k * hCoeff k) % p == 1) = true := by decide

theorem allFiveJetsNonzero : (hPower 5).all (fun a => a != 0) = true := by decide

theorem allSevenJetsNonzero : (hPower 7).all (fun a => a != 0) = true := by decide

def logHs : List Nat :=
  (List.range 35).foldl (fun ls j =>
    let k := j+1
    let prev := ((List.range j).foldl (fun a i =>
      (a + (i+1)*ls[i+1]! * hs[k-i-1]!) % p) 0)
    ls ++ [(((k*hs[k]!)%p + p - prev)*powMod k 71)%p]) [0]

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def choose (n k : Nat) : Nat := fact n / (fact k * fact (n-k))

def oddCoeff (q r : Nat) : Nat :=
  ((List.range (r+1)).foldl (fun a i =>
    (a + (hPower 5)[r-i]! * logHs[(q+2*i+1)/2]! * choose (q+2*i+1) q) % p) 0)

theorem firstThreeOddJetsNonzero : (List.range 10).all (fun i =>
    (List.range 3).all (fun r => oddCoeff (3+2*i) r != 0)) = true := by decide

#eval hPower 5
#eval hPower 7
#eval (List.range 10).map fun i => (List.range 3).map fun r => oddCoeff (3+2*i) r
end ReflectionJets73Agent2
