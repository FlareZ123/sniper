import Std

namespace Agent107Hensel
open Lean.Grind
open Std

section Additive
variable {G : Type} [AddCommGroup G]

def times (n : Nat) (x : G) : G :=
  match n with
  | 0 => 0
  | n+1 => times n x + x

theorem times_add (m n : Nat) (x : G) :
    times (m+n) x = times m x + times n x := by
  induction n with
  | zero => change times m x = times m x + 0; rw [AddCommMonoid.add_zero]
  | succ n ih =>
    change times (m+n) x + x = times m x + (times n x + x)
    rw [ih, AddCommMonoid.add_assoc]

/-- The odd-index extension of a 2-divisible ordered value group is again
    2-divisible. Here the odd multiple is represented by 2*n+1, and its
    supplied half u is used to construct the half of x explicitly. -/
theorem half_from_odd_multiple (n : Nat) (x u : G)
    (hu : u+u=times (n+n+1) x) :
    ∃ y : G, y+y=x := by
  refine ⟨u - times n x, ?_⟩
  have he : times (n+n+1) x=times n x+times n x+x := by
    simp only [times,times_add]
  rw [AddCommGroup.sub_eq_add_neg]
  calc
    (u + -times n x) + (u + -times n x) = (u+u) + (-times n x + -times n x) := by
      rw [AddCommMonoid.add_assoc, AddCommMonoid.add_left_comm (-times n x), ← AddCommMonoid.add_assoc u u]
    _ = x := by
      rw [hu, he, ← AddCommGroup.neg_add]
      rw [AddCommMonoid.add_comm (times n x + times n x) x, AddCommMonoid.add_assoc, AddCommGroup.add_neg_cancel, AddCommMonoid.add_zero]

end Additive

section Order
variable {A : Type} [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A]

def iter (f : A → A) (n : Nat) (x : A) : A :=
  match n with
  | 0 => x
  | n+1 => f (iter f n x)

omit [LE A] [LawfulOrderLT A] [IsLinearOrder A] in
theorem iter_step_up (f : A → A)
    (hf : ∀ x y, x < y → f x < f y) (x : A) (hx : x < f x) (n : Nat) :
    iter f n x < iter f (n+1) x := by
  induction n with
  | zero => exact hx
  | succ n ih => exact hf _ _ ih

omit [LE A] [LawfulOrderLT A] [IsLinearOrder A] in
theorem iter_step_down (f : A → A)
    (hf : ∀ x y, x < y → f x < f y) (x : A) (hx : f x < x) (n : Nat) :
    iter f (n+1) x < iter f n x := by
  induction n with
  | zero => exact hx
  | succ n ih => exact hf _ _ ih

theorem iter_above (f : A → A)
    (hf : ∀ x y, x < y → f x < f y) (x : A) (hx : x < f x) (n : Nat) :
    x < iter f (n+1) x := by
  induction n with
  | zero => exact hx
  | succ n ih => exact Std.lt_trans ih (iter_step_up f hf x hx (n+1))

theorem iter_below (f : A → A)
    (hf : ∀ x y, x < y → f x < f y) (x : A) (hx : f x < x) (n : Nat) :
    iter f (n+1) x < x := by
  induction n with
  | zero => exact hx
  | succ n ih => exact Std.lt_trans (iter_step_down f hf x hx (n+1)) ih

/-- A strictly increasing finite-order field automorphism fixes every point.
    This is purely order-theoretic and does not assume an archimedean order. -/
theorem finite_orbit_fixed (f : A → A)
    (hf : ∀ x y, x < y → f x < f y) (x : A) (n : Nat)
    (hn : iter f (n+1) x=x) : f x=x := by
  rcases Std.lt_trichotomy (f x) x with hlt | heq | hgt
  · have hh := iter_below f hf x hlt n
    rw [hn] at hh
    exact False.elim (Std.lt_irrefl hh)
  · exact heq
  · have hh := iter_above f hf x hgt n
    rw [hn] at hh
    exact False.elim (Std.lt_irrefl hh)

end Order

#print axioms times_add
#print axioms half_from_odd_multiple
#print axioms iter_step_up
#print axioms iter_step_down
#print axioms iter_above
#print axioms iter_below
#print axioms finite_orbit_fixed

end Agent107Hensel
