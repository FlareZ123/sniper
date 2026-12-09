import Std

def cls (n a : Nat) : Nat := let r := a % n; min r (n-r)
def values (n : Nat) : List Nat → List Nat
  | [] => []
  | a::as => cls n a :: cls n (2*a) ::
      (as.flatMap fun b => [cls n (a+b), cls n (a+n-b)]) ++ values n as

def check (n : Nat) (xs : List Nat) : Bool :=
  let rec go : List Nat → UInt64 → Bool
    | [], _ => true
    | a::as, mask =>
      let b := (1 : UInt64) <<< a.toUInt64
      if mask &&& b != 0 then false else go as (mask ||| b)
  go (values n xs) 1

def extend (n : Nat) (xs : List Nat) : List (List Nat) :=
  ((List.range (n/2 + 1)).filter fun a => a > xs.getLast!).filterMap fun a =>
    let ys := xs ++ [a]
    if check n ys then some ys else none

def existsExtension (n : Nat) (xs : List Nat) : Nat → Bool
  | 0 => true
  | k+1 => (extend n xs).any (fun ys => existsExtension n ys k)

set_option maxRecDepth 100000
set_option maxHeartbeats 0
example : check 71 [1,4,11,17,31] = true := by decide
example : check 73 [1,4,10,17] = true := by decide
theorem second_choices : extend 73 [1] = [[1,4],[1,5],[1,6],[1,7],[1,8],[1,9],[1,10],[1,11],[1,12],[1,13],[1,14],[1,15],[1,16],[1,17],[1,18],[1,19],[1,20],[1,21],[1,22],[1,23],[1,25],[1,26],[1,27],[1,28],[1,29],[1,30],[1,31],[1,32],[1,33],[1,34],[1,35]] := by decide
theorem branch_4 : existsExtension 73 [1,4] 3 = false := by decide
theorem branch_5 : existsExtension 73 [1,5] 3 = false := by decide
theorem branch_6 : existsExtension 73 [1,6] 3 = false := by decide
theorem branch_7 : existsExtension 73 [1,7] 3 = false := by decide
theorem branch_8 : existsExtension 73 [1,8] 3 = false := by decide
theorem branch_9 : existsExtension 73 [1,9] 3 = false := by decide
theorem branch_10 : existsExtension 73 [1,10] 3 = false := by decide
theorem branch_11 : existsExtension 73 [1,11] 3 = false := by decide
theorem branch_12 : existsExtension 73 [1,12] 3 = false := by decide
theorem branch_13 : existsExtension 73 [1,13] 3 = false := by decide
theorem branch_14 : existsExtension 73 [1,14] 3 = false := by decide
theorem branch_15 : existsExtension 73 [1,15] 3 = false := by decide
theorem branch_16 : existsExtension 73 [1,16] 3 = false := by decide
theorem branch_17 : existsExtension 73 [1,17] 3 = false := by decide
theorem branch_18 : existsExtension 73 [1,18] 3 = false := by decide
theorem branch_19 : existsExtension 73 [1,19] 3 = false := by decide
theorem branch_20 : existsExtension 73 [1,20] 3 = false := by decide
theorem branch_21 : existsExtension 73 [1,21] 3 = false := by decide
theorem branch_22 : existsExtension 73 [1,22] 3 = false := by decide
theorem branch_23 : existsExtension 73 [1,23] 3 = false := by decide
theorem branch_25 : existsExtension 73 [1,25] 3 = false := by decide
theorem branch_26 : existsExtension 73 [1,26] 3 = false := by decide
theorem branch_27 : existsExtension 73 [1,27] 3 = false := by decide
theorem branch_28 : existsExtension 73 [1,28] 3 = false := by decide
theorem branch_29 : existsExtension 73 [1,29] 3 = false := by decide
theorem branch_30 : existsExtension 73 [1,30] 3 = false := by decide
theorem branch_31 : existsExtension 73 [1,31] 3 = false := by decide
theorem branch_32 : existsExtension 73 [1,32] 3 = false := by decide
theorem branch_33 : existsExtension 73 [1,33] 3 = false := by decide
theorem branch_34 : existsExtension 73 [1,34] 3 = false := by decide
theorem branch_35 : existsExtension 73 [1,35] 3 = false := by decide
theorem no_five : existsExtension 73 [1] 4 = false := by
  rw [existsExtension, second_choices]
  simp only [List.any_cons, List.any_nil, branch_4, branch_5, branch_6, branch_7, branch_8, branch_9, branch_10, branch_11, branch_12, branch_13, branch_14, branch_15, branch_16, branch_17, branch_18, branch_19, branch_20, branch_21, branch_22, branch_23, branch_25, branch_26, branch_27, branch_28, branch_29, branch_30, branch_31, branch_32, branch_33, branch_34, branch_35, Bool.or_false]
