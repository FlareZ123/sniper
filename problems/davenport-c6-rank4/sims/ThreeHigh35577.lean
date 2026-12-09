import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ThreeHigh35577

-- If the high labels a,b,c satisfy c=alpha*a+beta*b and all three
-- have five identical positions, the centered cubic identity on their
-- two-plane forces alpha+beta=1.  An even-count zero subset follows.
def evenCounts : List Nat := [0,2,4]
def hasEvenZero (a b : Nat) : Bool :=
  evenCounts.any (fun i => evenCounts.any (fun j => [2,4].any (fun k =>
    (i+a*k)%5==0 && (j+b*k)%5==0)))

theorem affine_even_zero : (List.range 4).all (fun a => (List.range 4).all (fun b =>
  ((a+b+2)%5 != 1) || hasEvenZero (a+1) (b+1))) = true := by decide

theorem affine_cases : ((List.range 4).flatMap (fun a => (List.range 4).filterMap (fun b =>
  if (a+b+2)%5 == 1 then some (a+1,b+1) else none))) = [(2,4),(3,3),(4,2)] := by decide

theorem high_capacity (d : Nat) (h : 6 <= d) : ¬ (d+3 <= 8) := by omega

theorem raw_count : 204*3*84 = 51408 := by decide

theorem fourth_counts : 115*(3125+625+125+25+5+1) = 449190 := by decide

def digit (a j : Nat) : Nat := (a / 5^j) % 5
-- First CRT cover from the independent replay, high types 4,5,6.
-- F=2*u1^3*u2^2*u3^2*product of six remaining forms.  The good
-- triple (4,5,6) consumes one factor on each high axis.  Therefore
-- the required residual exponents are (0,1,1,4).
def factors : List Nat := [125,348,344,456,444,343]
def coefficient : Nat :=
  (2 * (List.range 4096).foldl (fun s a =>
    let choices := (List.range 6).map (fun i => (a >>> (2*i)) &&& 3)
    if choices.count 0 == 0 && choices.count 1 == 1 &&
       choices.count 2 == 1 && choices.count 3 == 4 then
      s + (List.range 6).foldl (fun p i => p * digit factors[i]! choices[i]!) 1
    else s) 0) % 5

theorem rejected_cover : coefficient = 0 := by decide

def dualWords : List Nat := [0,2730,3276,1638,3855,1445,963,2409,4080,1370,828,2454,255,2645,3123,1689]
def weight (m : Nat) : Nat := (List.range 12).foldl (fun s j => s + ((m >>> j) &&& 1)) 0

theorem unique_class : (dualWords.all (fun d =>
  (weight (7 ^^^ d) >= 3) && ((weight (7 ^^^ d) != 3) || d == 0))) = true := by decide

#print axioms affine_even_zero
#print axioms affine_cases
#print axioms high_capacity
#print axioms raw_count
#print axioms fourth_counts
#print axioms rejected_cover
#print axioms unique_class
end ThreeHigh35577
