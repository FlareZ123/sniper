import Std

namespace Agent60.PayloadEight

inductive State where
  | s0 | s1 | s2 | s3 | s4 | s5 | s6 | s7
  deriving DecidableEq, Repr

open State

def alpha : State → State
  | s0 => s1 | s1 => s0 | s2 => s3 | s3 => s2
  | s4 => s5 | s5 => s4 | s6 => s7 | s7 => s6

def p : State → State
  | s0 => s2 | s1 => s1 | s2 => s3 | s3 => s4
  | s4 => s5 | s5 => s6 | s6 => s7 | s7 => s0

def pInv : State → State
  | s0 => s7 | s1 => s1 | s2 => s0 | s3 => s2
  | s4 => s3 | s5 => s4 | s6 => s5 | s7 => s6

def q : State → State
  | s0 => s0 | s1 => s2 | s2 => s4 | s3 => s6
  | s4 => s1 | s5 => s3 | s6 => s5 | s7 => s7

def qInv : State → State
  | s0 => s0 | s1 => s4 | s2 => s1 | s3 => s5
  | s4 => s2 | s5 => s6 | s6 => s3 | s7 => s7

def beta (x : State) : State := p (alpha (pInv x))

theorem alpha_involution (x : State) : alpha (alpha x) = x := by
  cases x <;> rfl

theorem alpha_no_fixed (x : State) : alpha x ≠ x := by
  cases x <;> decide

theorem p_left_inverse (x : State) : pInv (p x) = x := by
  cases x <;> rfl

theorem p_right_inverse (x : State) : p (pInv x) = x := by
  cases x <;> rfl

theorem q_left_inverse (x : State) : qInv (q x) = x := by
  cases x <;> rfl

theorem q_right_inverse (x : State) : q (qInv x) = x := by
  cases x <;> rfl

theorem beta_involution (x : State) : beta (beta x) = x := by
  cases x <;> rfl

def signal (a : Bool) (x : State) : State :=
  if a then alpha x else x

-- Chronological q^{-1}, A, p^{-1}, B, p, A^{-1}, p^{-1}, B^{-1}, p, q.
-- Here A and B are involutions, so their inverses equal themselves.
def andSignal (a b : Bool) (x : State) : State :=
  let x := qInv x
  let x := signal a x
  let x := pInv x
  let x := signal b x
  let x := p x
  let x := signal a x
  let x := pInv x
  let x := signal b x
  let x := p x
  q x

theorem andSignal_correct (a b : Bool) (x : State) :
    andSignal a b x = signal (a && b) x := by
  cases a <;> cases b <;> cases x <;> rfl

def notSignal (a : Bool) (x : State) : State :=
  alpha (signal a x)

theorem notSignal_correct (a : Bool) (x : State) :
    notSignal a x = signal (!a) x := by
  cases a <;> cases x <;> rfl

def orSignal (a b : Bool) (x : State) : State :=
  alpha (andSignal (!a) (!b) x)

theorem orSignal_correct (a b : Bool) (x : State) :
    orSignal a b x = signal (a || b) x := by
  cases a <;> cases b <;> cases x <;> rfl

theorem signal_involution (a : Bool) (x : State) :
    signal a (signal a x) = x := by
  cases a <;> cases x <;> rfl

theorem true_signal_moves_every_state (x : State) :
    signal true x ≠ x := by
  exact alpha_no_fixed x

end Agent60.PayloadEight

#print axioms Agent60.PayloadEight.alpha_involution
#print axioms Agent60.PayloadEight.alpha_no_fixed
#print axioms Agent60.PayloadEight.andSignal_correct
#print axioms Agent60.PayloadEight.notSignal_correct
#print axioms Agent60.PayloadEight.orSignal_correct
#print axioms Agent60.PayloadEight.signal_involution
