import Std

set_option maxRecDepth 4096
set_option maxHeartbeats 8000000

namespace Order180Agent49

-- A normalized skew selector on C9; four independent opposite pairs.
def skew (mask y : Nat) : Int :=
  if y == 0 then 1
  else if y <= 4 then if mask.testBit (y-1) then 1 else 0
  else if mask.testBit (8-y) then 0 else 1

def delta (y : Nat) : Int := if y == 0 then 1 else 0

-- Three times u - 2*P(u), where P averages the order-three subgroup.
def twisted (u : Nat → Int) (y : Nat) : Int :=
  3 * u y - 2 * (u (y % 3) + u (y % 3 + 3) + u (y % 3 + 6))

def paired (u : Nat → Int) (a b : Int) : Bool :=
  (List.range 9).all fun y => (a + u y) * (b + u ((9-y)%9)) == 0

-- For a nonconstant u, any real paired offsets must both be negatives
-- of actual u-values; the finite test below checks all such possibilities.
def noPairedOffsets (u : Nat → Int) : Bool :=
  (List.range 9).all fun i => (List.range 9).all fun j =>
    !(paired u (-u i) (-u j))

theorem mixed_skew_excluded :
    (List.range 16).all (fun mask => noPairedOffsets (twisted (skew mask))) = true := by decide

theorem mixed_delta_excluded : noPairedOffsets (twisted delta) = true := by decide

theorem uniform_skew_offsets :
    (List.range 16).all (fun mask =>
      (List.range 9).all (fun i => (List.range 9).all (fun j =>
        !(paired (skew mask) (-skew mask i) (-skew mask j)) ||
        ((skew mask i == 1) && (skew mask j == 1))))) = true := by decide

-- 90 times the even mean equals -31, but the odd mean must be ±40.
theorem distinct_coset_means : (-31 : Int) ≠ 40 ∧ (-31 : Int) ≠ -40 := by decide
theorem crt_rank : 20 + 9 - 1 = (28 : Nat) := by decide

#print axioms mixed_skew_excluded
#print axioms mixed_delta_excluded
#print axioms uniform_skew_offsets
#print axioms distinct_coset_means
#print axioms crt_rank

end Order180Agent49
