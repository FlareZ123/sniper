import Std

namespace TruncatedLaguerre33

-- The actual closed finite formula from the two binomial deficits.
def chooseSmall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => chooseSmall n k * (n-k)/(k+1)

def choose (n k : Nat) : Nat :=
  if k > n then 0 else chooseSmall n (min k (n-k))

def hcoef (j : Nat) : Nat :=
  ([0,1] : List Nat).foldl (fun acc e =>
    acc + (List.range 4).foldl (fun acc k =>
      if e ≤ k ∧ k+e ≤ j then
        acc + choose 3 k * (List.range (k-e+1)).foldl (fun t i =>
          t + choose 561 (j-i-e) * choose 600 (j-k+i)) 0
      else acc) 0) 0

-- Exact direct integer powers, not the original Horner evaluator.
def falling (k s : Nat) : Nat :=
  if s=0 then 1 else if s=1 then k else k*(k-1)

def evalPrefix (m s : Nat) : Int :=
  (List.range (m+1)).foldl (fun acc k =>
    if s ≤ k then acc + Int.ofNat (hcoef (564-k)*falling k s) *
      (-481 : Int)^(k-s) * (318096 : Int)^(m-k)
    else acc) 0

def denom (m s : Nat) : Int := Int.ofNat (hcoef 564) * (318096 : Int)^(m-s)

-- Endpoint signs from the evalPrefix sums at k=44 and 45. The analytic
-- decreasing alternating-tail argument uses the inequalities below.
def bounds : Prop :=
  0 < (hcoef 564) ∧
  3 * denom 44 0 < 1000000000000 * evalPrefix 44 0 ∧
  3 * denom 45 0 < 1000000000000 * evalPrefix 45 0 ∧
  0 < evalPrefix 44 1 ∧ 0 < evalPrefix 45 1 ∧
  10000000 * evalPrefix 44 1 < 14 * denom 44 1 ∧
  10000000 * evalPrefix 45 1 < 14 * denom 45 1 ∧
  denom 44 2 < evalPrefix 44 2 ∧
  denom 45 2 < evalPrefix 45 2

-- Tail ratio <= 481/318096 * 524^2/(38*77) * 41/39 < 1/4.
theorem tail_ratio : (4:Nat)*481*524^2*41 < 318096*38*77*39 := by decide

-- An arbitrary finite nonnegative decreasing alternating tail has its
-- sum between zero and the preceding magnitude.
def descending (a : Rat) : List Rat → Prop
  | [] => True
  | b::bs => 0 ≤ b ∧ b ≤ a ∧ descending b bs

def alternating : List Rat → Rat
  | [] => 0
  | b::bs => b - alternating bs

theorem alternating_bounds (a : Rat) (bs : List Rat) (ha : 0 ≤ a)
    (h : descending a bs) : 0 ≤ alternating bs ∧ alternating bs ≤ a := by
  induction bs generalizing a with
  | nil => simp [alternating,ha]
  | cons b bs ih =>
    rcases h with ⟨hb,hba,ht⟩
    have hbnd := ih b hb ht
    simp only [alternating]
    grind

-- General rational version of the final interval comparison. The same
-- ordered-field inequality is used over R in the analytic proof.
theorem interval_violation (x y z : Rat)
    (hx : 3 < 1000000000000*x)
    (hy : 0 < y ∧ 10000000*y < 14)
    (hz : 1 < z) : y*y < x*z := by
  have hy0 : 0 < y := hy.1
  have hy1 : 10000000*y < 14 := hy.2
  have hx0 : 0 < x := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hy1 hy0
  have h2 := Rat.mul_lt_mul_of_pos_left h1 (by decide : (0 : Rat) < 10000000)
  have h3 := Rat.mul_lt_mul_of_pos_left hy1 (by decide : (0 : Rat) < 14)
  have h4 : 100000000000000*(y*y) < 196 := by grind
  have h5 : y*y < x := by grind
  have h6 := Rat.mul_lt_mul_of_pos_left hz hx0
  have hxz : x < x*z := by grind
  grind

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_partial_bounds : bounds := by unfold bounds; decide

#print axioms tail_ratio
#print axioms alternating_bounds
#print axioms interval_violation
#print axioms exact_partial_bounds
end TruncatedLaguerre33
