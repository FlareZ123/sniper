import Lean

namespace Agent122

/-- The algebraic laws needed for positive-power stability. -/
structure MonoidOps (M : Type) where
  mul : M → M → M
  one : M
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)

/-- Right-recursive monoid powers, avoiding any external algebra dependency. -/
def pow (m : MonoidOps M) (a : M) : Nat → M
  | 0 => m.one
  | n + 1 => m.mul (pow m a n) a

theorem pow_eq_self_of_idempotent (m : MonoidOps M) (e : M)
    (idem : m.mul e e = e) :
    ∀ n : Nat, 0 < n → pow m e n = e := by
  intro n hn
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp [pow, m.one_mul]
    | succ k =>
      have hk : 0 < k + 1 := by omega
      change m.mul (pow m e (k + 1)) e = e
      rw [ih hk]
      exact idem

theorem right_translation_injective_forces_identity (m : MonoidOps M) (e : M)
    (idem : m.mul e e = e)
    (inj : ∀ x y, m.mul x e = m.mul y e → x = y) :
    e = m.one := by
  have hfix : ∀ x, m.mul x e = x := by
    intro x
    apply inj (m.mul x e) x
    rw [m.assoc, idem]
  have h := hfix m.one
  simpa [m.one_mul] using h

theorem global_absorption_forces_identity (m : MonoidOps M) (e : M)
    (absorb : ∀ x y, m.mul (m.mul x e) y = m.mul x y) :
    e = m.one := by
  have h := absorb m.one m.one
  simpa [m.one_mul, m.mul_one] using h

theorem guarded_fragment_product (m : MonoidOps M) (e : M)
    (idem : m.mul e e = e) (r s : Nat)
    (hr : 0 < r) (hs : 0 < s) :
    m.mul (pow m e r) (pow m e s) = e := by
  rw [pow_eq_self_of_idempotent m e idem r hr,
      pow_eq_self_of_idempotent m e idem s hs]
  exact idem

/-- Inserting any positive number of copies into either side of a guarded
    idempotent run leaves both side-products equal to the same idempotent. -/
theorem guarded_run_stable (m : MonoidOps M) (e : M)
    (idem : m.mul e e = e) (r r' s s' : Nat)
    (hr : 0 < r) (hr' : 0 < r') (hs : 0 < s) (hs' : 0 < s') :
    pow m e r = pow m e r' ∧ pow m e s = pow m e s' := by
  constructor
  · rw [pow_eq_self_of_idempotent m e idem r hr,
        pow_eq_self_of_idempotent m e idem r' hr']
  · rw [pow_eq_self_of_idempotent m e idem s hs,
        pow_eq_self_of_idempotent m e idem s' hs']

inductive Two where
  | one | e
  deriving DecidableEq, Repr

def twoMul : Two → Two → Two
  | .one, x => x
  | .e, _ => .e

def twoMonoid : MonoidOps Two where
  mul := twoMul
  one := .one
  one_mul := by intro a; cases a <;> rfl
  mul_one := by intro a; cases a <;> rfl
  assoc := by intro a b c; cases a <;> cases b <;> cases c <;> rfl

theorem nontrivial_idempotent_collapses_contexts :
    twoMul Two.one Two.e = twoMul Two.e Two.e ∧ Two.one ≠ Two.e := by
  decide

end Agent122
