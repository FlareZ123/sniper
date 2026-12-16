import MixedRankHigh41
import MixedRankLow41

namespace MixedRankInactive41

open MixedRankHigh41 (choose coeff)
open MixedRankLow41 (signs)

def highPrimes : List Nat := [3,5,7,11,13]

def lowPrimes : List Nat := [3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149]

def highCutoffs : List (Nat × Nat × Nat) :=
  [(3,3,1153),(3,4,1441),(3,5,1729),(3,6,2017),(3,7,2305),(3,8,2593),
   (3,9,2881),(3,10,3169),(3,11,3457),(3,12,3745),(3,13,4033),(3,14,4321),
   (3,15,4609),(3,16,4897),(3,17,5185),(3,18,5473),(3,19,5761),(3,20,1235),
   (3,21,6337),(3,22,1291),(3,23,1317),(3,24,1345),(3,25,1371),(3,26,325),
   (3,27,1421),(3,28,333),(3,29,337),(3,30,341),(3,31,343),(3,32,179),
   (3,33,351),(3,34,181),(3,35,183),(3,36,183),(3,37,185),(3,38,131),
   (3,39,187),(3,40,131),(3,41,133),(3,42,133),(3,43,133),(3,44,109),
   (3,45,135),(3,46,111),(3,47,111),(3,48,111),(3,49,111),(3,50,99),
   (3,51,111),(3,52,99),(3,53,99),(3,54,99),(3,55,99),(3,56,93),
   (3,57,101),(3,58,93),(3,59,93),(3,60,93),(3,61,93),(3,62,89),
   (3,63,93),(3,64,91),(3,65,91),(3,66,91),(3,67,91),(3,68,89),
   (3,69,91),(3,70,89),(3,71,89),(3,72,89),(3,73,89),(3,74,89),
   (3,75,89),(3,76,89),(3,77,89),(3,78,89),(3,79,89),(3,80,89),
   (3,81,89),(3,82,89),(3,83,89),(3,84,89),(3,85,89),(3,86,89),
   (5,5,4801),(5,6,5601),(5,7,6401),(5,8,7201),(5,9,8001),(5,10,8801),
   (5,11,9601),(5,12,503),(5,13,521),(5,14,145),(5,15,557),(5,16,149),
   (5,17,153),(5,18,85),(5,19,87),(5,20,87),(5,21,89),(5,22,65),
   (5,23,65),(5,24,55),(5,25,67),(5,26,57),(5,27,57),(5,28,51),
   (5,29,51),(5,30,51),(5,31,51),(7,7,12545),(7,8,14113),(7,9,15681),
   (7,10,457),(7,11,477),(7,12,129),(7,13,131),(7,14,135),(7,15,137),
   (11,11,567)]

def lowCutoffs : List (Nat × Nat × Nat) :=
  [(7,5,1013),(7,6,339),(11,5,1589),(11,6,531),(13,5,1877),(13,6,627),
   (17,5,2453),(17,6,819),(19,5,2741),(19,6,915),(23,5,3317),(23,6,1107),
   (29,5,4181),(29,6,1395),(31,5,4469),(31,6,1491),(37,5,5333),(37,6,1779),
   (41,5,5909),(41,6,1971),(43,5,6197),(43,6,2067),(47,5,6773),(53,5,7637),
   (59,5,8501),(61,5,8789),(67,5,9653),(71,5,10229),(73,5,10517),(79,5,11381),
   (83,5,11957),(89,5,12821),(97,5,13973),(101,5,14549),(103,5,14837),(107,5,15413),
   (109,5,15701),(113,5,16277),(127,5,18293),(131,5,18869),(137,5,19733),(139,5,20021) ]

def start (p s : Nat) : Nat :=
  let x := max ((p+2)^2) (s+1)
  if x%2==0 then x+1 else x

def upper (tbl : List (Nat × Nat × Nat)) (p s : Nat) : Nat :=
  ((tbl.find? (fun x => x.1 == p && x.2.1 == s)).map (fun x => x.2.2)).getD (start p s)

def ratGt (n d k b : Nat) : Bool :=
  decide ((List.range k).foldl (fun x i => x*(n-d*i)) 1 >
      b*d^k*((List.range k).foldl (fun x i => x*(i+1)) 1))

def highSafe (p s g : Nat) : Bool :=
  let t:=s/2
  let c:=s/p
  let u:=s-1-t
  let v:=s-1-c
  let z:=t-c
  decide (g>=32*p*p*(s+1)) ||
    (decide (u>=1 ∧ v>=2 ∧ z>=2 ∧ choose (g-1) u > 4*p*g*s) &&
     ratGt ((2*p-2)*g-3*p) p v (16*p*p*g*g*s*(s+1)) &&
     ratGt ((p-2)*g-2*p) p z (4*p*p*g*g*(s+1)))

def lowSafe (p s g : Nat) : Bool :=
  let t:=s/2
  let u:=s-1-t
  decide (choose (g-1) u > 4*p*g*s ∧
          choose (2*g-3) (s-1) > 4*p*g*g*s*(s+1)^2 ∧
          choose (g-2) t > 2*p*g*(s+1)^2)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem high_cutoffs : highPrimes.all (fun p => (List.range (120-p)).all (fun i =>
  let s:=i+p
  let H:=upper highCutoffs p s
  decide (start p s<=H ∧ (H-start p s)%2=0) && highSafe p s H)) = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem low_cutoffs : lowPrimes.all (fun p => (List.range (p-5)).all (fun i =>
  let s:=i+5
  let H:=upper lowCutoffs p s
  decide (start p s<=H ∧ (H-start p s)%2=0) && lowSafe p s H)) = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem terminal :
  coeff [3,5,5] 10 [1,0,0] 3 = 336 ∧ coeff [3,5,5] 10 [1,1,1] 0 = 66 ∧
  coeff [3,5,5] 12 [1,0,0] 3 = 528 ∧ coeff [3,7,7] 12 [1,0,0] 3 = 576 ∧
  (let (O,E):=signs 3 25 3 1; 336+66 < min (O+E).natAbs (O-E).natAbs) ∧
  4*336 < 3*(choose 48 3-choose 24 1) ∧
  4*528 < 3*(choose 48 3-choose 24 2) ∧
  4*576 < 3*(choose 96 3-choose 48 2) := by decide +kernel

theorem large_base : (151+2:Nat)^2-3 > 48*151 ∧
  (151+2:Nat)^4 > 17280*151 ∧ (151+2:Nat)^2-5 > 144*151 := by decide +kernel

end MixedRankInactive41

#print axioms MixedRankInactive41.high_cutoffs
#print axioms MixedRankInactive41.low_cutoffs
#print axioms MixedRankInactive41.terminal
#print axioms MixedRankInactive41.large_base
