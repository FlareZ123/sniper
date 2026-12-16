import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace TriangleOverlapAgent58

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def L : Rat := 1993 / 1000
def lo : Rat := 200 / 151
def Z : Rat := 151 / 100

-- Q(x) = (Z-s)*(8-x^2*(x+3*y))-x^2*y*s*(Z*x-1),
-- y=L-x, s=1/7+7*y/8.
def coeff (j : Nat) : Rat :=
  match j with
  | 0 => -(21097/7000 : Rat)
  | 1 => 7
  | 2 => 84178341/14000000
  | 3 => -(12234947793/800000000 : Rat)
  | 4 => 22700207/2800000
  | 5 => -(1057/800 : Rat)
  | _ => 0

def taylorCoeff (i k : Nat) : Rat :=
  let h := (L-lo)/16
  let a := lo+h*(i:Rat)
  (List.range 6).foldl (fun s j =>
    if k ≤ j then s + coeff j * (choose j k : Rat) * a^(j-k) * h^k else s) 0

def bernCoeff (i j : Nat) : Rat :=
  (List.range (j+1)).foldl (fun s k =>
    s + taylorCoeff i k * (choose j k : Rat) / (choose 5 k : Rat)) 0

def coeffList : List Rat := (List.range 16).flatMap (fun i => (List.range 6).map (bernCoeff i))

-- The finite rational positivity certificate is kernel-reduced.
theorem certificate : coeffList.all (fun r => decide (1/100 < r)) = true := by decide +kernel

-- The rank-four threshold in the dominating-clique estimate.
theorem dominating_clique_exclusion (k v : Nat)
    (hcap : 4*v ≤ (k+6)*(k+6))
    (hsize : (k+4)*(k+5) ≤ 2*v) : False := by
  simp only [Nat.add_mul, Nat.mul_add] at hcap hsize
  omega

#print axioms certificate
#print axioms dominating_clique_exclusion
end TriangleOverlapAgent58
