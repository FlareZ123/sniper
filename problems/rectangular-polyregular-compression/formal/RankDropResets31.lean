import Std

/-! Supporting algebra for finite high-rank orbit and rank-one word resets.
The automata, spectral finiteness, and integrality/growth proof are in the paper.
No claim of a fully formalized decision theorem is made. -/
namespace RankDropResets31

variable {V M : Type}
variable (act : V → M → V)
variable (mul : M → M → M) (one : M)
variable (actMul : ∀ v a b, act (act v a) b = act v (mul a b))
variable (actOne : ∀ v, act v one = v)

-- If a block acts identically on the surviving row direction, it can be
-- deleted under any prefix whose action factors through that direction.
variable (scale : V → Nat → V)
variable (linear : ∀ v n a, act (scale v n) a = scale (act v a) n)
include linear in
theorem erase_neutral_cycle (v : V) (n : Nat) (c : M)
    (h : act v c = v) : act (scale v n) c = scale v n := by
  rw [linear, h]

-- Abstract factorization for the prefix, two rank-one resets and suffix.
variable {F : Type}
variable (times : F → F → F) (unit : F)
variable (assoc : ∀ a b c, times (times a b) c = times a (times b c))
variable (idL : ∀ a, times unit a = a) (idR : ∀ a, times a unit = a)
variable (smul : F → V → V)
variable (smulAssoc : ∀ a b v, smul a (smul b v) = smul (times a b) v)
variable (smulUnit : ∀ v, smul unit v = v)
variable (linearF : ∀ a v m, act (smul a v) m = smul a (act v m))

def prod (xs : List F) : F := match xs with
  | [] => unit
  | a :: ys => times a (prod ys)

def walk (xs : List M) (v : V) : V := match xs with
  | [] => v
  | a :: ys => walk ys (act v a)

include linearF in
theorem walk_linear (xs : List M) (v : V) (a : F) :
    walk act xs (smul a v) = smul a (walk act xs v) := by
  induction xs generalizing v with
  | nil => rfl
  | cons m ys ih =>
    simp only [walk, linearF]
    exact ih (act v m)

theorem walk_append (xs ys : List M) (v : V) :
    walk act (xs ++ ys) v = walk act ys (walk act xs v) := by
  induction xs generalizing v with
  | nil => rfl
  | cons m xs ih => exact ih (act v m)

include linearF in
theorem erase_loop_with_suffix (xs ys : List M) (v : V) (a : F)
    (h : walk act xs v = v) :
    walk act (xs ++ ys) (smul a v) = walk act ys (smul a v) := by
  rw [walk_append, walk_linear act smul linearF, h]

-- The nonnegative-integer output obstruction to a strictly contracting
-- rational cycle, in its cross-multiplied arithmetic form.
-- If a^n * m >= b^n is required for every n, no witness exponent with
-- a^n * m < b^n can coexist with that requirement.
theorem no_contracting_witness (a b m n : Nat)
    (positive : b^n ≤ m * a^n) (contracted : m * a^n < b^n) : False := by
  omega

-- A positive product equal to one is unaffected when regrouped; an anchored
-- neutral scalar can be removed before subsequent processing.
include assoc idL in
theorem erase_unit_product (x y z : F) (h : times x y = unit) :
    times x (times y z) = z := by
  rw [← assoc, h, idL]

#print axioms erase_neutral_cycle
#print axioms walk_linear
#print axioms walk_append
#print axioms erase_loop_with_suffix
#print axioms no_contracting_witness
#print axioms erase_unit_product
end RankDropResets31
