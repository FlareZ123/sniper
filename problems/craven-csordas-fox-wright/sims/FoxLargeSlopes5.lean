import Lean
open Lean.Grind

/- Arithmetic certificate for the weighted half-order Fox--Wright estimate.
   All quantities are exact rationals. The analytic bridge (Gamma integral,
   Hankel formula, and zero count) is deliberately not formalized here. -/
namespace FoxLargeSlopes5

def intervals : List (Rat × Rat × Rat) :=
  [(2, 81/40, 419/1000), (81/40, 41/20, 423/1000),
   (41/20, 21/10, 430/1000), (21/10, 11/5, 445/1000),
   (11/5, 47/20, 466/1000), (47/20, 5/2, 487/1000),
   (5/2, 11/4, 521/1000), (11/4, 3, 555/1000)]

def powRat (x : Rat) (n : Nat) : Rat := x^n

def logUpper (y : Rat) (n : Nat := 12) : Rat :=
  let t := (y-1)/(y+1)
  2 * ((List.range n).foldl (fun s i => s + powRat t (2*i+1) / (2*i+1 : Nat)) 0
       + powRat t (2*n+1) / ((2*n+1 : Nat) * (1-t*t)))

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def expUpper (x : Rat) : Rat :=
  (List.range 11).foldl (fun s i => s + powRat x i / (fact i : Nat)) 0
  + 2 * powRat x 11 / (fact 11 : Nat)

def integralUpper (hi : Rat) : Rat :=
  let w := 1/(2*hi)
  (-23/40 : Rat)*w + (5/6)*w^2 - (7/18)*w^3 + (9/32)*w^4
    + logUpper hi / 2 + w*logUpper (2*hi) - 1/2 + w

def lBound (lo hi : Rat) : Rat :=
  hi/(157/25) * (2 + (5/3)/(lo^2-1/4))

def decayUpper (t : Rat) : Rat := 1/(1+t+t^2/2+t^3/6)

def pBound (lo hi : Rat) (j : Nat) : Rat :=
  (9*(4*j-1 : Nat) : Nat) / (8*hi) * (lo-2)

def mEven (lo hi : Rat) : Rat :=
  (7/3)*(1 + (63/(8*hi)-1/2)*(lo-2))

def evenCut (hi : Rat) : Rat := if hi <= 5/2 then 0 else 1/8

def rowOK (row : Rat × Rat × Rat) : Bool :=
  let (lo, hi, tv) := row
  let u := integralUpper hi
  decide (2 <= lo ∧ lo < hi ∧ hi <= 3 ∧ 0 < tv ∧
          0 <= u ∧ u <= 1/2 ∧ expUpper u - 1 < tv ∧
          tv * (1 + lBound lo hi * decayUpper (pBound lo hi 1)) < 11/12 ∧
          tv * (1 + lBound lo hi * decayUpper (pBound lo hi 2)) <
            1 - ((4/7)+evenCut hi)/mEven lo hi)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allEightRows : intervals.all rowOK = true := by decide +kernel

-- Elementary rational inputs to the analytic estimates.
theorem gammaConstantMargin : (7381/2520 : Rat) - 2303/1000 - 1/20 > 23/40 := by decide +kernel

theorem zetaThreeLower : (1 : Rat) + 1/8 + 1/27 + 1/64 > 7/6 := by decide +kernel

theorem zetaFourUpper : (1 : Rat) + 1/16 + 1/24 < 9/8 := by decide +kernel

theorem piRationalMargins : (157/50 : Rat)^2 > 9 ∧
    (157/50 : Rat) > 49/16 ∧ (157/50 : Rat) > 28/9 ∧
    (22/7 : Rat)^2/6 < 5/3 ∧ (4/7 : Rat) + (22/7)/36 < 2/3 ∧
    (1 : Rat)/(9*3*(3/2)) + (22/7)/36 < 1/8 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem logTenUpper : logUpper 10 30 < 2303/1000 := by decide +kernel

def expLower (x : Rat) : Rat :=
  (List.range 16).foldl (fun s i => s + powRat x i / (fact i : Nat)) 0

theorem exponentialMargins : expLower (9/5) > 6 ∧ expLower (9/4) > 9 := by decide +kernel

def contiguous : List (Rat × Rat × Rat) → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => (a.2.1 == b.1) && contiguous (b :: rest)

theorem coverage : intervals.head!.1 = 2 ∧ intervals.getLast!.2.1 = 3 ∧ contiguous intervals = true := by decide +kernel

-- Uniform parameter arithmetic, not just the sample table.
theorem largeSlopeAmplitude (a b delta : Rat) (ha : 1 <= a) (hb : 1 <= b)
    (hs : delta + 2 <= a+b) : a+b+delta <= 2*a*b := by
  have h : 0 <= (a-1)*(b-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem smallSumBudget (a b delta : Rat) (ha : 1 <= a) (hb : 1 <= b)
    (hd : delta <= 2) (hs : a+b <= delta+2) :
    2*(a+b+delta)*a*b <= 9*(a+b-1)^2 := by
  let s := a+b
  let u := s-2
  have hs2 : 2 <= s := by dsimp [s]; grind
  have hs4 : s <= 4 := by dsimp [s]; grind
  have hu : 0 <= u := by dsimp [u]; grind
  have hv : 0 <= 2-u := by dsimp [u]; grind
  have hsq := Rat.mul_nonneg hu hu
  have hcube := Rat.mul_nonneg hsq hv
  have hlin := Rat.mul_nonneg (show (0:Rat) <= 16 by decide) hu
  have hsq8 := Rat.mul_nonneg (show (0:Rat) <= 8 by decide) hsq
  have hi : s*s*(s+2) < 18*(s-1)*(s-1) := by
    have he : 18*(s-1)*(s-1)-s*s*(s+2) = 2+16*u+8*u*u+u*u*(2-u) := by
      dsimp [u]; grind
    grind
  have hab : 4*a*b <= s*s := by
    have h : 0 <= (a-b)*(a-b) := by
      rcases (show a ≤ b ∨ b ≤ a by grind) with h | h
      · have hp : 0 <= b-a := by grind
        have hpp := Rat.mul_nonneg hp hp
        grind
      · have hp : 0 <= a-b := by grind
        exact Rat.mul_nonneg hp hp
    dsimp [s] at *
    grind
  have hab0 : 0 <= a*b := Rat.mul_nonneg (by grind) (by grind)
  have hs0 : 0 <= s+2 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right (show s+delta <= s+2 by grind) hab0
  have h2 := Rat.mul_le_mul_of_nonneg_left hab hs0
  dsimp [s] at *
  grind

#print axioms allEightRows
#print axioms gammaConstantMargin
#print axioms zetaThreeLower
#print axioms zetaFourUpper
#print axioms piRationalMargins
#print axioms logTenUpper
#print axioms exponentialMargins
#print axioms coverage
#print axioms largeSlopeAmplitude
#print axioms smallSumBudget
end FoxLargeSlopes5
