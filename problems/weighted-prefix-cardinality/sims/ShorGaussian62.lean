import Std

set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

namespace ShorGaussian62

def pairs : List (Int × Int) :=
  [(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
   (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]

def firstDiffs : List Int :=
  pairs.flatMap (fun x => pairs.map (fun y => y.1 - x.1))

def sameFirstLastDiffs : List Int :=
  pairs.flatMap (fun x => (pairs.filter (fun y => x.1 == y.1 && x.2 != y.2)).map (fun y => x.2 - y.2))

-- If the left exponents coincide but the pairs differ, the right
-- difference can neither finish nor be the next left difference.
theorem no_first_ambiguity :
  sameFirstLastDiffs.all (fun d => d != 0 && !firstDiffs.contains d) = true := by decide

theorem bounded_diffs :
  firstDiffs.all (fun d => -11 <= d && d <= 11) = true ∧
  sameFirstLastDiffs.all (fun d => -14 <= d && d <= 14) = true := by decide

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0

def counts (j : Nat) : Nat :=
  (pairs.filter (fun x => x.1.toNat + x.2.toNat + 1 == j)).length

def stock (k r : Nat) : Int :=
  (choose k r : Int) -
  if r = 0 then 0 else
    ((List.range (k+1)).foldl (fun s j => s + counts j * choose (k-j) (r-1)) 0 : Nat)

def stockRow (k : Nat) : List Int := (List.range (k+1)).map (stock k)

theorem early_nonnegative :
  ((List.range 15).all fun k => (stockRow k).all fun x => 0 <= x) = true := by decide

theorem row15 : stockRow 15 =
  [1,-1,20,117,361,740,1079,1155,919,541,230,67,12,1,0,0] := by decide

theorem row16_nonnegative : (stockRow 16).all (fun x => 0 <= x) = true := by decide

theorem marker26_nonnegative :
  ((List.range 27).all fun r => 0 <= stock 26 r - (if r = 0 then 1 else 0)) = true := by decide

-- The two normalized Bernstein coefficient lower bounds.
theorem positive_middle :
  ((List.range 9).all fun j => 250 * stock 15 (j+2) >= 19 * (choose 15 (j+2) : Int)) = true := by decide

theorem positive_far :
  ((List.range 12).all fun j => 105 * stock 15 (j+2) >= (choose 15 (j+2) : Int)) = true := by decide

-- Max of 15 q^(14/15)(1-q)^(196/15) at q=1/15,
-- raised to the fifteenth power and cleared of denominators.
theorem max_one_bound :
  (15 : Nat) * 14^196 * 100^15 < 49^15 * 15^196 := by decide

-- Bound for at least 11 b's when q <= 3/8.
theorem many_b_bound :
  25 * choose 15 11 * 3^10 < 2 * 8^10 := by decide

theorem small_q_margin :
  (19 : Nat) * 43 * 3 = 49 * 50 + 1 := by decide

theorem exponent_gap : 2 * (196 * 13 - 28 * 15 : Nat) > 21 * 15 * 13 := by decide

theorem large_q_margin : (8 : Nat)^21 > 120^2 * 5^21 := by decide

-- At p=99/100, all demands of lengths <=15 have total mass
-- greater than the mass of paths that are not all-a.
def earlyWeightNumerator : Nat :=
  (List.range 15).foldl (fun s j => s + counts (j+1) * 99^j * 100^(14-j)) 0

theorem discrete_deficit :
  earlyWeightNumerator > 100^15 - 99^15 := by decide

#print axioms no_first_ambiguity
#print axioms bounded_diffs
#print axioms early_nonnegative
#print axioms row15
#print axioms row16_nonnegative
#print axioms marker26_nonnegative
#print axioms positive_middle
#print axioms positive_far
#print axioms max_one_bound
#print axioms many_b_bound
#print axioms small_q_margin
#print axioms exponent_gap
#print axioms large_q_margin
#print axioms discrete_deficit
end ShorGaussian62
