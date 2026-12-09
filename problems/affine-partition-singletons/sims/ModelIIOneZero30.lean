import Std

/-! Supporting arithmetic for the reciprocal-color obstruction. -/
namespace ModelIIOneZero30
open Lean.Grind

theorem adjacent_exponents {F : Type} [Field F] (r s : F) (hr : r≠0)
    (n : Nat) (he : r^n=s^n) (hf : r^(n+1)=s^(n+1)) : r=s := by
  have hp : ∀ k : Nat, r^k≠0 := by
    intro k
    induction k with
    | zero => rw [Semiring.pow_zero]; grind
    | succ k ih => rw [Semiring.pow_succ]; grind
  have hn := hp n
  have h : r^n*r=r^n*s := by
    rw [Semiring.pow_succ, Semiring.pow_succ, ← he] at hf
    exact hf
  grind

/-- The selected middle-weight exponent has coprime residues modulo M±1. -/
theorem unit_residues (m : Nat) (hm : m≥8) :
    5*m-3=5*(m-1)+2 ∧ 5*m-3+8=5*(m+1) := by omega

theorem dual_column_saturation (n j1 j2 : Nat) (hn : 1≤n) (hn2 : n≤2)
    (h : j1+j2=n-1) : j1≤1 ∧ j2≤1 := by omega

theorem reciprocal_type {F : Type} [Field F] (_char2 : ∀ x : F, x+x=0)
    (a b : F) (hr : a+b≠0) : (a+b)⁻¹ ≠ 0 := by
  have h := Field.inv_mul_cancel hr
  intro h0
  rw [h0] at h
  grind

#print axioms adjacent_exponents
#print axioms unit_residues
#print axioms dual_column_saturation
#print axioms reciprocal_type
end ModelIIOneZero30
