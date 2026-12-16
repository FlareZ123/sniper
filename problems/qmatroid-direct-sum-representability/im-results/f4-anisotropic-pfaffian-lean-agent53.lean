import Lean

namespace F4Kernel

-- Elements are encoded as 0, 1, zeta, 1+zeta.
def add (x y : Fin 4) : Fin 4 :=
  match x.val, y.val with
  | 0, _ => y
  | 1, 0 => 1
  | 1, 1 => 0
  | 1, 2 => 3
  | 1, 3 => 2
  | 2, 0 => 2
  | 2, 1 => 3
  | 2, 2 => 0
  | 2, 3 => 1
  | 3, 0 => 3
  | 3, 1 => 2
  | 3, 2 => 1
  | 3, 3 => 0
  | _, _ => 0

def mul (x y : Fin 4) : Fin 4 :=
  match x.val, y.val with
  | 0, _ => 0
  | _, 0 => 0
  | 1, _ => y
  | 2, 1 => 2
  | 2, 2 => 3
  | 2, 3 => 1
  | 3, 1 => 3
  | 3, 2 => 1
  | 3, 3 => 2
  | _, _ => 0

def zeta : Fin 4 := 2

-- The finite tables above satisfy the field axioms for F_4.
theorem add_comm : ∀ a b : Fin 4, add a b = add b a := by decide
theorem add_assoc : ∀ a b c : Fin 4, add (add a b) c = add a (add b c) := by decide
theorem add_zero : ∀ a : Fin 4, add a 0 = a ∧ add 0 a = a := by decide
theorem add_self : ∀ a : Fin 4, add a a = 0 := by decide
theorem zero_ne_one : (0 : Fin 4) ≠ 1 := by decide
theorem zero_ne_one : (0 : Fin 4) ≠ 1 := by decide
theorem mul_comm : ∀ a b : Fin 4, mul a b = mul b a := by decide
theorem mul_assoc : ∀ a b c : Fin 4, mul (mul a b) c = mul a (mul b c) := by decide
theorem mul_one : ∀ a : Fin 4, mul a 1 = a ∧ mul 1 a = a := by decide
theorem mul_zero : ∀ a : Fin 4, mul a 0 = 0 ∧ mul 0 a = 0 := by decide
theorem left_distrib : ∀ a b c : Fin 4,
    mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem right_distrib : ∀ a b c : Fin 4,
    mul (add a b) c = add (mul a c) (mul b c) := by decide
theorem right_distrib : ∀ a b c : Fin 4,
    mul (add a b) c = add (mul a c) (mul b c) := by decide
theorem nonzero_inverse : ∀ a : Fin 4, a ≠ 0 → ∃ b : Fin 4, mul a b = 1 := by decide

-- Pfaffian of lambda*omega_0 + mu*omega_1, with
-- omega_0=e12+e34 and omega_1=e13+zeta*e24+e34.
def pfaffian (lambda mu : Fin 4) : Fin 4 :=
  add (add (mul lambda lambda) (mul lambda mu))
      (mul zeta (mul mu mu))

theorem zeta_minimal_polynomial :
    add (add (mul zeta zeta) zeta) 1 = 0 := by
  decide

-- The anisotropic binary quadratic form has no nonzero zero over F_4.
theorem pfaffian_ne_zero :
    ∀ lambda mu : Fin 4,
      (lambda ≠ 0 ∨ mu ≠ 0) → pfaffian lambda mu ≠ 0 := by
  decide

end F4Kernel

#print axioms pfaffian_ne_zero
