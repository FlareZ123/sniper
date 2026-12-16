import Std

namespace BierOrbit51

set_option maxRecDepth 100000
set_option exponentiation.threshold 10000
set_option maxHeartbeats 0

/-- The factor 2 form of the pointwise second-order inclusion-exclusion bound. -/
def twicePresent (n : Nat) : Nat := if n = 0 then 0 else 2

theorem multiplicity_bound (n : Nat) :
    2 * n ≤ twicePresent n + n * (n - 1) := by
  cases n with
  | zero => decide
  | succ k =>
    cases k with
    | zero => decide
    | succ k =>
      change 2 * (k + 2) ≤ 2 + (k + 2) * (k + 1)
      have h : 2 * (k + 1) ≤ (k + 2) * (k + 1) :=
        Nat.mul_le_mul_right (k + 1) (by omega)
      omega

/-- The finite incidence bound; multiplicities are the number of relabeled
    subcubes containing each labelled family. -/
theorem union_bonferroni (xs : List Nat) :
    2 * xs.sum ≤ (xs.map twicePresent).sum + (xs.map (fun n => n * (n - 1))).sum := by
  induction xs with
  | nil => decide
  | cons n xs ih =>
    simp only [List.sum_cons, List.map_cons, Nat.mul_add]
    have h := multiplicity_bound n
    omega

/-- Exact elementary-product coefficients via binomial expansion. -/
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun x i => x * (n - i) / (i + 1)) 1

def elem (j : Nat) : Nat :=
  ((List.range (j + 1)).map fun l =>
    choose 462 l * choose 330 (j - l) * 5^l * 4^(j - l)).sum

def countBound : Nat :=
  2^12 * (1 + ((List.range 121).map fun i =>
    let j := i + 1
    choose 121 j * 4^(121 - j) * elem j).sum)

def masks : List Nat :=
  [118,151,171,181,357,569,589,690,713,902,1101,1173,1317,1428,1441,
   1442,1543,1732,2071,2101,2150,2246,2330,2345,2374,2444,2691,3113,
   3172,3280,3296,3408,3716,3842,3872]

def weight12 (n : Nat) : Nat :=
  ((List.range 12).map (fun i => if n.testBit i then 1 else 0)).sum

theorem masks_valid : masks.length = 35 ∧ masks.Nodup ∧
    masks.all (fun n => decide (n < 4096 ∧ weight12 n = 5)) = true := by decide

def histogram : List Nat :=
  [95656589,160722131,127887501,64177762,22839761,6140667,1307428,226771,
   35457,5522,1219,416,164,87,43,29,11,10,11,8,6,3,2,1,
   0,0,0,0,0,0,0,0,0,0,0,1]

def groupSize : Nat := (List.range 12).foldl (fun a n => a * (n + 1)) 1

def overlapSum : Nat :=
  (histogram.zipWith (fun h j => h * 2^j) (List.range histogram.length)).sum

def priorBound : Nat := 235109495785708293161470529641517649115903546967676699929610819010657399838421141269994501202070541591801200105727959276952534779054543841337209361857054533999740599658321784136156393383976613018546714709784684704864709953764040096550912

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_bound : countBound = priorBound := by decide

theorem histogram_card : histogram.sum = groupSize := by decide

theorem group_card : groupSize = 479001600 := by decide

theorem orbit_moment : overlapSum = 36531964263 := by decide

/-- Second-moment certificate: N=792, q=35.  The product inequality
    avoids rounding or a rational-number library. -/
theorem strict_second_moment : 2^792 * groupSize > priorBound * overlapSum := by decide

/-- Alternative Bonferroni certificate, using ordered distinct pairs. -/
theorem strict_bonferroni :
    2 * groupSize * 2^(792-35) >
      2 * priorBound + groupSize * 2^(792-2*35) * (overlapSum - 2^35) := by decide

#print axioms multiplicity_bound
#print axioms union_bonferroni
#print axioms exact_bound
#print axioms masks_valid
#print axioms histogram_card
#print axioms group_card
#print axioms orbit_moment
#print axioms strict_second_moment
#print axioms strict_bonferroni

end BierOrbit51
