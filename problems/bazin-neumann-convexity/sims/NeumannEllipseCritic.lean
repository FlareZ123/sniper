import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace NeumannEllipseCritic

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c i => c * (n-i) / (i+1)) 1

def q (n : Nat) : Rat := n

def eccentricity (p d : Nat) : Rat := q (p*p-d*d) / q (p*p+d*d)

def factor (p d k : Nat) : Rat :=
  if k = 0 then 1 else
    let m := 2*k
    let A := (p+d)^m
    let B := (p-d)^m
    q p * q d * q m * q (A+B) / (q (d*d) * q (A-B)) - q (p*p) / q (d*d)

def coeff (j k : Nat) : Rat :=
  if k > j || (j-k)%2 != 0 then 0 else
    q (choose j ((j-k)/2) * (if k = 0 then 1 else 2)) / q (2^j)

def summand (p d j : Nat) : Rat :=
  q (choose (2*j) j) / q (4^j*(2*j-1)) * (eccentricity p d)^j *
    (List.range (j+1)).foldl (fun acc k => acc + coeff j k * factor p d k) 0

def truncSum (p d J : Nat) : Rat := (List.range J).foldl (fun acc i => acc + summand p d (i+1)) 0

def tail (p d J : Nat) : Rat :=
  let e := eccentricity p d
  e^(J+1) * (1/(1-e) + (4/3 : Rat)*(q (J+1)/(1-e)+e/(1-e)^2))

-- Exact brackets, independent of floating-point computations.
theorem lowerBracket : truncSum 3 1 60 + tail 3 1 60 < 1 := by decide +kernel

theorem upperBracket : 1 < truncSum 31 10 60 := by decide +kernel

theorem narrowLower : truncSum 30867 10000 100 + tail 30867 10000 100 < 1 := by decide +kernel

theorem narrowUpper : 1 < truncSum 30869 10000 100 := by decide +kernel

#print axioms narrowLower
#print axioms narrowUpper
#print axioms lowerBracket
#print axioms upperBracket
end NeumannEllipseCritic
