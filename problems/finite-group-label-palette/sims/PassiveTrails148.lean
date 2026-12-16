import Std
namespace PassiveTrails148

def bit (b : Bool) : Nat := if b then 1 else 0
def parity : List Bool -> Bool
  | [] => false
  | x::xs => Bool.xor x (parity xs)
def stepAll (b : Bool) : List Bool -> Bool
  | [] => b
  | x::xs => stepAll (Bool.xor b x) xs

theorem stepAll_parity (b : Bool) (xs : List Bool) :
    stepAll b xs = Bool.xor b (parity xs) := by
  induction xs generalizing b with
  | nil => cases b <;> decide
  | cons x xs ih =>
    simp only [stepAll, parity, ih]
    generalize parity xs = z
    cases b <;> cases x <;> cases z <;> decide

theorem closed_consistent (b : Bool) (xs : List Bool) :
    (stepAll b xs == b) = !parity xs := by
  rw [stepAll_parity]
  generalize parity xs = z
  cases b <;> cases z <;> decide

theorem parity_append (xs ys : List Bool) :
    parity (xs++ys) = Bool.xor (parity xs) (parity ys) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    simp only [List.cons_append, parity, ih]
    generalize parity xs = a
    generalize parity ys = b
    cases x <;> cases a <;> cases b <;> decide

theorem open_sign_preserved (edgeSign internalSign : Bool) :
    Bool.xor (Bool.xor edgeSign internalSign) internalSign = edgeSign := by
  cases edgeSign <;> cases internalSign <;> decide

theorem opposite_count (b : Bool) : bit b+bit (!b)=1 := by cases b <;> decide

def loopWeight (s b : Bool) : Nat := 2+2*(bit b+bit (Bool.xor b s))

theorem neg_loop (b : Bool) : loopWeight true b=4 := by cases b <;> decide
theorem same_pos_cancel : (loopWeight false false+loopWeight false true)%8=0 := by decide
theorem same_neg_cancel (a b : Bool) : (loopWeight true a+loopWeight true b)%8=0 := by
  cases a <;> cases b <;> decide

theorem mixed_loop_compensation (a b : Bool) :
    (loopWeight false (!a)+loopWeight true b)%8 = loopWeight false a%8 := by
  cases a <;> cases b <;> decide

theorem count_bound (n m l : Nat) (hm : 2*m <= n) (hl : l <= n+1) :
    m+l <= n+n/2+1 := by omega

#print axioms stepAll_parity
#print axioms closed_consistent
#print axioms parity_append
#print axioms open_sign_preserved
#print axioms opposite_count
#print axioms neg_loop
#print axioms same_pos_cancel
#print axioms same_neg_cancel
#print axioms mixed_loop_compensation
#print axioms count_bound
end PassiveTrails148
