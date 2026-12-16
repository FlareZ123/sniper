import Lean

/- Finite arithmetic certificates; all unbounded graph arguments are separate. -/
def wt (x : Nat) : Nat := (List.range 15).countP (fun i => x.testBit i)
def dist (x y : Nat) : Nat := wt (Nat.xor x y)
def wits : List Nat := [0,1,2,4] ++ ((List.range 3).flatMap (fun i => (List.range 3).map (fun j => 2^i + 2^(3+j))))
def good (d : Nat) : Bool := (List.range 128).any fun c =>
  (wits.countP fun w => dist d w > 2 && dist c w > 1) <= 1

theorem exact_good_centres : (List.range 64).filter good = [0,3,5,6] := by native_decide

-- I={0,1,2}, J={3,4,5}, K={6,7,8}; A2=I union J, A3=I union K.
def profileA4 (a : Nat) : Nat := (2^a-1) + 2^3*(2^(3-a)-1) + 2^6*(2^(3-a)-1) + 2^9*(2^a-1)
def countProfile (a q : Nat) : Nat := (List.range (2^(9+a))).countP fun d =>
  let k := wt d + q
  k <= 5 && 2*wt (Nat.land d 63)+1 > k &&
  2*wt (Nat.land d 455)+2 > k && 2*wt (Nat.land d (profileA4 a))+3 > k

theorem exact_profile_counts : ((List.range 4).map fun a => (List.range 3).map (countProfile a)) =
  [[325,120,0],[445,120,6],[565,129,9],[698,142,13]] := by native_decide

-- First four disjoint triples in original coordinates. The final candidate count.
def finalEligible (d : Nat) : Bool := (List.range 4).all fun j =>
  dist d (7*2^(3*j)) <= 5+j

def countFinal (q : Nat) : Nat := (List.range 4096).countP fun d =>
  finalEligible (d + 4096*(2^q-1))

theorem final_counts : (List.range 3).map countFinal = [698,142,13] := by native_decide

#print axioms exact_good_centres
#print axioms exact_profile_counts
#print axioms final_counts
