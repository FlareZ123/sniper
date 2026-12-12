import Lean
open Lean.Grind
namespace NormCircle119
variable {R : Type} [CommRing R]
attribute [local instance] Lean.Grind.Semiring.natCast

-- The elementary norm-one square-root construction, without assuming any
-- division operation or an ordered-field library.
theorem square_root_unit (x y u v : R)
    (hu : 2*u*u = 1+x) (hv : 2*u*v = y)
    (hn : x*x+y*y=1) (hcancel : ∀ a : R, 4*u*u*a=0 → a=0) :
    u*u+v*v=1 ∧ u*u-v*v=x ∧ 2*u*v=y := by
  have h₁ : 4*u*u*(u*u+v*v-1)=0 := by grind
  have h₂ := hcancel _ h₁
  have h₃ : 4*u*u*(u*u-v*v-x)=0 := by grind
  have h₄ := hcancel _ h₃
  grind

-- Cayley inverse and forward map as cross-multiplied identities.
theorem cayley_real (z w x i : R) (_hi : i*i = -1)
    (hz : z*w=1) (hx : x*(z-1)=i*(z+1)) :
    x*(w-1)= -i*(w+1) := by grind

theorem cayley_equivalence (x z i : R) :
    (x-i)*z=x+i ↔ (z-1)*x=i*(z+1) := by grind

theorem cayley_injective (x y z i : R)
    (hx : (x-i)*z=x+i) (hy : (y-i)*z=y+i)
    (hcancel : ∀ a : R, (z-1)*a=0 → a=0) : x=y := by
  have h : (z-1)*(x-y)=0 := by grind
  have := hcancel _ h
  grind

theorem phase_normalizer (a abar : R) (h : a*abar=1) :
    1-a = -a*(1-abar) := by grind

-- Formal polynomial jets: product rule defines the second coordinate.
def jp (p q : R × R) : R × R := (p.1*q.1,p.2*q.1+p.1*q.2)
def jpow : Nat → R × R → R × R
  | 0, _ => (1,0)
  | n+1, p => jp (jpow n p) p

#check Lean.Grind.Semiring.pow_succ
#check Lean.Grind.Semiring.natCast_succ

theorem jpow_first (n : Nat) (a b : R) : (jpow n (a,b)).1 = a^n := by
  induction n with
  | zero => simp [jpow, Lean.Grind.Semiring.pow_zero]
  | succ n ih => simp [jpow,jp,ih, Lean.Grind.Semiring.pow_succ]

theorem jpow_derivative (n : Nat) (a b : R) :
    (jpow (n+1) (a,b)).2 = (Nat.cast (n+1) : R)*a^n*b := by
  induction n with
  | zero => simp [jpow,jp]; grind
  | succ n ih =>
    change (jpow (n+1) (a,b)).2*a+(jpow (n+1) (a,b)).1*b = _
    rw [ih,jpow_first,Lean.Grind.Semiring.pow_succ]
    grind

theorem phase_derivative (n : Nat) (x i c a : R) :
    c*((jpow (n+1) (x+i,1)).2-a*(jpow (n+1) (x-i,1)).2) =
      (Nat.cast (n+1) : R)*c*((x+i)^n-a*(x-i)^n) := by
  rw [jpow_derivative,jpow_derivative]
  grind

-- Under the Cayley relation, (X+i)^m-a(X-i)^m factors in the
-- required way at a point; this is not an assumed analytic identity.
theorem cayley_power (n : Nat) (x z i : R)
    (h : (x-i)*z=x+i) : (x-i)^n*z^n=(x+i)^n := by
  induction n with
  | zero => grind
  | succ n ih =>
    simp only [Lean.Grind.Semiring.pow_succ]
    calc
      _ = ((x-i)^n*z^n)*((x-i)*z) := by grind
      _ = (x+i)^n*(x+i) := by rw [ih,h]

theorem cayley_root_iff (n : Nat) (x z i a : R)
    (h : (x-i)*z=x+i) (hcancel : ∀ a : R, (x-i)^n*a=0 → a=0) :
    (x+i)^n-a*(x-i)^n=0 ↔ z^n=a := by
  have hp := cayley_power n x z i h
  constructor
  · intro hh
    have hz : (x-i)^n*(z^n-a)=0 := by grind
    have := hcancel _ hz
    grind
  · intro hz
    grind

#print axioms square_root_unit
#print axioms cayley_real
#print axioms cayley_equivalence
#print axioms cayley_injective
#print axioms phase_normalizer
#print axioms jpow_first
#print axioms jpow_derivative
#print axioms phase_derivative
#print axioms cayley_power
#print axioms cayley_root_iff
end NormCircle119
