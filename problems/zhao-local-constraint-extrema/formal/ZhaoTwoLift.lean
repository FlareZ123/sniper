import Std

namespace ZhaoTwoLift

def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)

@[simp] theorem bxor_false_left (b : Bool) : bxor false b = b := by
  cases b <;> rfl

@[simp] theorem bxor_false_right (a : Bool) : bxor a false = a := by
  cases a <;> rfl

@[simp] theorem bxor_true_right (a : Bool) : bxor a true = !a := by
  cases a <;> rfl

theorem bxor_assoc (a b c : Bool) : bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem bxor_comm (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> rfl

def twist (sheet crossed : Bool) : Bool := !(bxor sheet crossed)

def parity : List Bool -> Bool
  | [] => false
  | b :: bs => bxor b (parity bs)

def oddLen : List Bool -> Bool
  | [] => false
  | _ :: bs => !oddLen bs

def walk (sheet : Bool) : List Bool -> Bool
  | [] => sheet
  | crossed :: rest => walk (twist sheet crossed) rest

theorem walk_formula (sheet : Bool) (crossings : List Bool) :
    walk sheet crossings = bxor sheet (bxor (parity crossings) (oddLen crossings)) := by
  induction crossings generalizing sheet with
  | nil =>
      cases sheet <;> rfl
  | cons crossed rest ih =>
      simp only [walk, twist, parity, oddLen]
      rw [ih]
      cases sheet <;> cases crossed <;> cases hp : parity rest <;> cases ho : oddLen rest <;> rfl

/-- An even base cycle with even crossing-sign parity closes in either sheet. -/
theorem balanced_even_cycle_closes (sheet : Bool) (crossings : List Bool)
    (heven : oddLen crossings = false) (hbalanced : parity crossings = false) :
    walk sheet crossings = sheet := by
  rw [walk_formula]
  simp [heven, hbalanced, bxor]

/-- An even base cycle with odd crossing-sign parity has no consistent
    alternating sheet assignment. -/
theorem unbalanced_even_cycle_no_lift (sheet : Bool) (crossings : List Bool)
    (heven : oddLen crossings = false) (hunbalanced : parity crossings = true) :
    walk sheet crossings != sheet := by
  rw [walk_formula]
  simp [heven, hunbalanced, bxor]

end ZhaoTwoLift
