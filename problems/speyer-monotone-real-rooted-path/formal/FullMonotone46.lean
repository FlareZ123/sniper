import Std

namespace FullMonotone46

-- Each intervening original zero run contributes its length plus one
-- precisely when its right free endpoint has to be sacrificed.
def gapCost (g : Nat) : Nat := g + g % 2

theorem gapCost_formula (g : Nat) : gapCost g = 2 * ((g+1)/2) := by
  unfold gapCost
  omega

theorem gapCost_even (g : Nat) : gapCost g % 2 = 0 := by
  unfold gapCost
  omega

def paddedCost (gaps : List Nat) : Nat := (gaps.map gapCost).sum

theorem paddedCost_even (gaps : List Nat) : paddedCost gaps % 2 = 0 := by
  induction gaps with
  | nil => rfl
  | cons g gs ih =>
    have he := gapCost_even g
    simp only [paddedCost, List.map_cons, List.sum_cons] at *
    omega

theorem surviving_row_parity (a : Nat) (gaps : List Nat) :
    (a + paddedCost gaps) % 2 = a % 2 := by
  have h := paddedCost_even gaps
  omega

theorem cofactor_cardinality (a b : Nat) (gaps : List Nat) (hb : 1 <= b) :
    a + (b-1) + paddedCost gaps = (1+a+b+paddedCost gaps)-2 := by omega

theorem negative_axis_sign (a b i : Nat) (gaps : List Nat)
    (hi : i <= 1+a+b+paddedCost gaps) :
    (a+i+1+(1+a+b+paddedCost gaps-i)) % 2 = b % 2 := by
  have h := paddedCost_even gaps
  omega

-- Exact exhaustive support-mask audit. Indices are 1,...,n-1;
-- d_n=0 always. Padding freezes the right endpoint of each odd gap.
def chosen (n mask : Nat) : List Nat :=
  (List.range (n-1)).map (fun i => i+1) |>.filter
    (fun i => (mask / 2^(i-1)) % 2 == 1)

def gaps : List Nat → List Nat
  | x::y::xs => (y-x-1) :: gaps (y::xs)
  | _ => []

def sacrificed : List Nat → List Nat
  | x::y::xs => if (y-x-1)%2 == 1 then y :: sacrificed (y::xs)
                else sacrificed (y::xs)
  | _ => []

def checkMask (n mask : Nat) : Bool :=
  let js := chosen n mask
  match js with
  | [] => true
  | j1::_ =>
    let a := j1-1
    let b := n-(js.getLast!)
    let r := 1+a+b+paddedCost (gaps js)
    let surv := js.filter (fun j => !(sacrificed js).contains j)
    let z := ((List.range (n-1)).map (fun i => i+1)).filter (fun j => !surv.contains j)
    (2 <= r) && (r <= n) && (z.length == r-2) && surv.contains j1 &&
      surv.all (fun j => ((z.filter (fun h => h<j)).length % 2) == a % 2) &&
      ((a+r+1)%2 == b%2)

def checkDegree (n : Nat) : Bool :=
  (List.range (2^(n-1))).all (checkMask n)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 20000000 in
theorem support_masks_through_9 : ((List.range 10).filter (fun n => 2<=n)).all checkDegree = true := by decide

-- Two distinct magnitudes in a repeated source cluster are ordered on
-- the target side; a positive then negative coordinate difference is impossible.
theorem no_reverse_split (p q1 q2 : Rat) (h : q1 <= q2) :
    ¬ (0 < q1-p ∧ q2-p < 0) := by grind

-- A sign-reversing secant is made a collision by nonnegative diagonal addition.
theorem diagonal_collision (s d c : Rat) (hs : s = 1 ∨ s = -1)
    (hrev : s*d <= 0) (hc : c = -(s*d)) : 0 <= c ∧ d+c*s = 0 := by
  rcases hs with h | h <;> subst s <;> grind

#print axioms gapCost_formula
#print axioms paddedCost_even
#print axioms surviving_row_parity
#print axioms cofactor_cardinality
#print axioms negative_axis_sign
#print axioms support_masks_through_9
#print axioms no_reverse_split
#print axioms diagonal_collision
end FullMonotone46
