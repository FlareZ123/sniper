import Init
import Init.Data.Rat

/-- Minimal field-like laws needed for the successor-to-addition argument. -/
class ScalarDivision (K : Type) where
  add : K → K → K
  mul : K → K → K
  div : K → K → K
  one : K
  zero : K
  add_zero : ∀ a, add a zero = a
  add_comm : ∀ a b, add a b = add b a
  mul_one : ∀ a, mul a one = a
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  div_cancel : ∀ a b, a ≠ zero → mul a (div b a) = b

namespace ScalarDivision

variable {K : Type} [ScalarDivision K]

/-- A zero-preserving multiplicative map preserving successor is additive. -/
theorem successor_mul_map_add
    (f : K → K)
    (hzero : f ScalarDivision.zero = ScalarDivision.zero)
    (hmul : ∀ a b, f (ScalarDivision.mul a b) = ScalarDivision.mul (f a) (f b))
    (hsucc : ∀ a, f (ScalarDivision.add a ScalarDivision.one) =
      ScalarDivision.add (f a) ScalarDivision.one)
    (a b : K) :
    f (ScalarDivision.add a b) = ScalarDivision.add (f a) (f b) := by
  by_cases ha : a = ScalarDivision.zero
  · subst a
    calc
      f (ScalarDivision.add ScalarDivision.zero b) = f (ScalarDivision.add b ScalarDivision.zero) :=
        congrArg f (ScalarDivision.add_comm ScalarDivision.zero b)
      _ = f b := congrArg f (ScalarDivision.add_zero b)
      _ = ScalarDivision.add (f ScalarDivision.zero) (f b) := by
        rw [hzero, ScalarDivision.add_comm, ScalarDivision.add_zero]
  · have hrepr : ScalarDivision.add a b =
        ScalarDivision.mul a (ScalarDivision.add (ScalarDivision.div b a) ScalarDivision.one) := by
      calc
        ScalarDivision.add a b = ScalarDivision.add b a := ScalarDivision.add_comm a b
        _ = ScalarDivision.add (ScalarDivision.mul a (ScalarDivision.div b a)) a :=
          congrArg (fun z => ScalarDivision.add z a) (ScalarDivision.div_cancel a b ha).symm
        _ = ScalarDivision.mul a (ScalarDivision.add (ScalarDivision.div b a) ScalarDivision.one) := by
          rw [ScalarDivision.mul_add, ScalarDivision.mul_one]
    calc
      f (ScalarDivision.add a b) =
          f (ScalarDivision.mul a (ScalarDivision.add (ScalarDivision.div b a) ScalarDivision.one)) :=
        congrArg f hrepr
      _ = ScalarDivision.mul (f a)
          (f (ScalarDivision.add (ScalarDivision.div b a) ScalarDivision.one)) := hmul a _
      _ = ScalarDivision.mul (f a)
          (ScalarDivision.add (f (ScalarDivision.div b a)) ScalarDivision.one) :=
        congrArg (ScalarDivision.mul (f a)) (hsucc _)
      _ = ScalarDivision.add
          (ScalarDivision.mul (f a) (f (ScalarDivision.div b a)))
          (ScalarDivision.mul (f a) ScalarDivision.one) := ScalarDivision.mul_add _ _ _
      _ = ScalarDivision.add
          (f (ScalarDivision.mul a (ScalarDivision.div b a))) (f a) := by
        rw [ScalarDivision.mul_one, ← hmul]
      _ = ScalarDivision.add (f b) (f a) := by
        rw [ScalarDivision.div_cancel a b ha]
      _ = ScalarDivision.add (f a) (f b) := ScalarDivision.add_comm _ _

end ScalarDivision

instance : ScalarDivision Rat where
  add := Rat.add
  mul := Rat.mul
  div := Rat.div
  one := 1
  zero := 0
  add_zero := Rat.add_zero
  add_comm := Rat.add_comm
  mul_one := Rat.mul_one
  mul_add := Rat.mul_add
  div_cancel := by
    intro a b ha
    exact (Rat.mul_comm a (b / a)).trans (Rat.div_mul_cancel ha)

theorem rat_successor_mul_map_add
    (f : Rat → Rat)
    (hzero : f 0 = 0)
    (hmul : ∀ a b, f (a * b) = f a * f b)
    (hsucc : ∀ a, f (a + 1) = f a + 1)
    (a b : Rat) :
    f (a + b) = f a + f b := by
  exact ScalarDivision.successor_mul_map_add f hzero hmul hsucc a b
