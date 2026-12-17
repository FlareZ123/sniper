inductive F2 where
  | zero
  | one
  deriving DecidableEq, Repr

namespace F2

def add : F2 -> F2 -> F2
  | zero, b => b
  | one, zero => one
  | one, one => zero

def mul : F2 -> F2 -> F2
  | zero, _ => zero
  | one, b => b

def sub (a b : F2) : F2 := add a b

def pow (a : F2) : Nat -> F2
  | 0 => one
  | n + 1 => mul (pow a n) a

def delta (x y : F2) : F2 := add one (pow (sub x y) 1)

theorem delta_eq (x y : F2) : delta x y = (if x = y then one else zero) := by
  cases x <;> cases y <;> rfl

theorem mul_eq_one_iff (a b : F2) : mul a b = one ↔ a = one ∧ b = one := by
  cases a <;> cases b <;> rfl

def deltaProduct : List F2 -> List F2 -> F2
  | [], [] => one
  | x :: xs, y :: ys => mul (delta x y) (deltaProduct xs ys)
  | _, _ => zero

theorem deltaProduct_eq_one_iff : ∀ xs ys : List F2,
    deltaProduct xs ys = one ↔ xs = ys := by
  intro xs
  induction xs with
  | nil =>
      intro ys
      cases ys <;> simp [deltaProduct]
  | cons x xs ih =>
      intro ys
      cases ys with
      | nil => simp [deltaProduct]
      | cons y ys =>
          simp [deltaProduct, delta_eq, ih, mul_eq_one_iff]

end F2
