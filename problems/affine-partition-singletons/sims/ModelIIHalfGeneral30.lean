import Std

/-! Supporting algebra and integer arithmetic for the general multirow
parity theorem. The analytic text supplies the polynomial coefficient gap,
trace/Fourier arguments, graph connectivity, and subfield closure. -/
namespace ModelIIHalfGeneral30
open Lean.Grind

/-- The gap interval for a low exponent is incompatible with disjoint
binary supports: either the leading bit is shared or the lower parts exceed L. -/
theorem low_gap_arithmetic (L s i : Nat) (_hs : s<L)
    (hl : L≤i+s) (hi : i<2*L)
    (disjoint : i<L ∧ i+s<L ∨ 2*L≤i) : False := by omega

/-- A power of two cannot lie strictly between a power of two and twice it. -/
theorem power_gap (j k : Nat) (h1 : 2^j<2^k) (h2 : 2^k<2*2^j) : False := by
  have hjk : j<k := by
    by_cases h : j<k
    · exact h
    · have hle : 2^k≤2^j := Nat.pow_le_pow_right (by decide) (by omega)
      omega
  have hh : 2^(j+1)≤2^k := Nat.pow_le_pow_right (by decide) (by omega)
  rw [Nat.pow_succ] at hh
  omega

/-- Lower high-exponent reductions produce no power increment of the target
size, since it is strictly between consecutive powers of two. -/
theorem lower_high_gap (j s r k : Nat) (hs : s<2^j) (hr : r<s)
    (h : r+2^k=2^j+s) : False := by
  have h1 : 2^j<2^k := by omega
  have h2 : 2^k<2*2^j := by omega
  exact power_gap j k h1 h2

/-- The two-power reduction is either at the boundary or its smaller
increment is also above v, ensuring paired ordered terms cancel. -/
theorem upper_high_pair (L s v p : Nat) (hs : s<L) (hv : v<L-s)
    (h : L+p=L+s+1+v) : v<p ∧ p≤L := by omega

/-- The exact total excess and point-mass identity force equality of
all row bounds, here stated for an arbitrary row plus the aggregate rest. -/
theorem excess_equality (row rest capRow capRest : Int)
    (h1 : row≤capRow) (h2 : rest≤capRest)
    (hEq : row+rest=capRow+capRest) : row=capRow ∧ rest=capRest := by omega

/-- The tangent determinant is symmetric upon exchanging the first two
points in characteristic two. -/
theorem determinant_swap {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (x y u v s t : F) :
    (x+u)*(y+t)+(x+s)*(y+v)=
    (u+x)*(v+t)+(u+s)*(v+y) := by
  have h1 := char2 (x*y)
  have h2 := char2 (u*v)
  grind

/-- Same-type points on y=x²+u² have slope equal to their x difference. -/
theorem same_type_slope {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (x y u a : F) (hne : x+y≠0)
    (h : (x*x+u*u)+(y*y+u*u)=a*(x+y)) : a=x+y := by
  have hcross : x*y+y*x=0 := by rw [CommSemiring.mul_comm y x,char2]
  have hu := char2 (u*u)
  have e : (x+y)*a=(x+y)*(x+y) := by grind
  have ee := congrArg (fun z : F => (x+y)⁻¹*z) e
  simpa only [← Semiring.mul_assoc, Field.inv_mul_cancel hne, Semiring.one_mul] using ee

/-- Cleared Hua identity used for the inverse-closed additive subfield
classification; all divisions in the analytic identity have nonzero denominators. -/
theorem hua_cleared {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (a b : F) : (1+a*b)+a*b=1 := by
  have h := char2 (a*b)
  grind

/-- The normalized n=z or n=2z/0 dichotomy follows from average z when
there is no zero multiplicity. -/
theorem uniform_average (z n one two : Nat) (hz : z>0)
    (hcount : one+two=n) (hmass : one*z+two*(2*z)=n*z) : two=0 := by
  have e : one*z+two*z+two*z=(one+two)*z := by
    rw [← hcount] at hmass
    grind
  have e2 : two*z=0 := by rw [Nat.add_mul] at e; omega
  exact (Nat.mul_eq_zero.mp e2).resolve_right (by omega)

#print axioms low_gap_arithmetic
#print axioms power_gap
#print axioms lower_high_gap
#print axioms upper_high_pair
#print axioms excess_equality
#print axioms determinant_swap
#print axioms same_type_slope
#print axioms hua_cleared
#print axioms uniform_average
end ModelIIHalfGeneral30
