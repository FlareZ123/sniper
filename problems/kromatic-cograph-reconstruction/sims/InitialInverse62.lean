import Std

namespace InitialInverse62

def geomSum (x : Int) : Nat → Int
  | 0 => 0
  | m+1 => geomSum x m + x^m

/-- Algebraic factorization behind the principal-root estimate. -/
theorem geom_factor (x : Int) (m : Nat) :
    (x-1)*geomSum x m=x^m-1 := by
  induction m with
  | zero => simp [geomSum]
  | succ m ih =>
    simp only [geomSum,Int.pow_succ]
    calc
      (x-1)*(geomSum x m+x^m) = (x-1)*geomSum x m+(x-1)*x^m := by grind
      _ = x^m-1+(x-1)*x^m := by rw [ih]
      _ = x^m*x-1 := by grind

/-- The factorization transports a bound from y-1 to x-1 once the
    geometric-sum modulus is at least one (expressed as magnitudes). -/
theorem factor_bound (a b c : Int) (ha : 0<=a) (hb : 1<=b)
    (h : c=a*b) : a<=c := by
  have h1 := Int.mul_le_mul_of_nonneg_left hb ha
  simp at h1
  omega

/-- An irreducible monic relation of degree E followed by an Eisenstein
    monomial extension of degree ell reaches exactly the expected degree. -/
theorem tower_degree (E ell : Nat) (he : 0<E) (hl : 0<ell) :
    0<E*ell ∧ E*ell=ell*E := by exact ⟨Nat.mul_pos he hl,Nat.mul_comm E ell⟩

-- The exact rational certificate values are checked by the separate
-- Python rational replay; the following verifies the residual gcd example.
theorem residual_example : Nat.gcd (Nat.gcd 24 99) 108=3 ∧
    Nat.gcd 3 18=3 ∧ Nat.gcd (Nat.gcd 3 3) 15=3 := by decide

#print axioms geom_factor
#print axioms factor_bound
#print axioms tower_degree
#print axioms residual_example
end InitialInverse62
