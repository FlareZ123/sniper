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
