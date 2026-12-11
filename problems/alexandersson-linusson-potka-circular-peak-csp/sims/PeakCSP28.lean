import Std

namespace PeakCSP28
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

/-- F_w, F_(w-1), with F_0=1 and F_(-1)=0. -/
def cheb (x : K) : Nat -> K × K
  | 0 => (1, 0)
  | n+1 => let p := cheb x n; (x*p.1-p.2,p.1)

/-- Binet formula without any division or genericity assumptions. -/
theorem cheb_binet (a b : K) (hab : a*b=1) (w : Nat) :
    (a-b)*(cheb (a+b) w).1 = a^(w+1)-b^(w+1) ∧
    (a-b)*(cheb (a+b) w).2 = a^w-b^w := by
  induction w with
  | zero => simp [cheb, Semiring.pow_zero, Semiring.pow_one, Semiring.mul_zero, Semiring.mul_one]; grind
  | succ w ih =>
    obtain ⟨h1,h2⟩ := ih
    simp only [cheb, Semiring.pow_succ] at *
    constructor <;> grind

/-- Unnormalised left-eigenvector numerator. Common column denominators
    are independent of the spectral variable. -/
def rowNumer (s : Nat → K) (y yi : K) : Nat → K
  | 0 => 1
  | i+1 => rowNumer s y yi i * (y-s i)*(yi-s i)

/-- Explicit proportionality of shifted rows, valid even without inverses.
    Taking i=0 fixes the multiplier and multiplying over a root orbit gives
    the exact boundary norm ratio. -/
theorem shifted_row_cross (s : Nat → K) (q y yi z zi : K)
    (hs : ∀ i, s (i+1)=q*s i) (hy : y=q*z) (hyi : zi=q*yi)
    (i : Nat) :
    rowNumer s y yi i*(y-s i)*(zi-s 0) =
      rowNumer s z zi i*(zi-s i)*(y-s 0) := by
  induction i with
  | zero => simp only [rowNumer]; grind
  | succ i ih =>
    simp only [rowNumer,hs]
    calc
      rowNumer s y yi i * (y-s i) * (yi-s i) * (y-q*s i) * (zi-s 0) =
        (rowNumer s y yi i*(y-s i)*(zi-s 0))*((yi-s i)*(y-q*s i)) := by grind
      _ = (rowNumer s z zi i*(zi-s i)*(y-s 0))*((z-s i)*(zi-q*s i)) := by
        rw [ih]
        congr 1
        grind
      _ = _ := by grind

/-- Division-free boundary norm algebra after multiplying the orbit ratios.
    This identity works for any w and commutative ring; over a field with
    A≠B it identifies the quotient of the two cyclic determinants. -/
theorem boundary_cross (A B v : K) (hAB : A*B=1) (w : Nat) :
    (A-B)*((cheb (A+B) w).1-v*(cheb (A+B) w).2) =
      A^w*(A-v)-B^w*(B-v) := by
  obtain ⟨h1,h2⟩ := cheb_binet A B hAB w
  simp only [Semiring.pow_succ] at h1
  grind

end Ring

section Field
variable {K : Type} [Field K]

/-- Direct ratio form of the boundary identity, rather than a recurrence
    plus initial conditions. B=A^-1 in the application. -/
theorem boundary_ratio (A B v : K) (hAB : A*B=1) (h : A≠B)
    (hv : B≠v) (w : Nat) :
    B^w * (1-(A-v)/(B-v)*A^(2*w))/(1-(A-v)/(B-v)) =
      (cheb (A+B) w).1-v*(cheb (A+B) w).2 := by
  have hw : A^w*B^w=1 := by
    induction w with
    | zero => simp [Semiring.pow_zero, Semiring.mul_one]
    | succ w ih => simp only [Semiring.pow_succ]; grind
  have hp : A^(2*w)=A^w*A^w := by
    rw [show 2*w=w+w by omega, Semiring.pow_add]
  have hz : B-v ≠ 0 := by grind
  have hd : 1-(A-v)/(B-v) ≠ 0 := by
    intro he
    rw [Field.div_eq_mul_inv] at he
    have hi := Field.mul_inv_cancel hz
    grind
  have hn := Field.mul_inv_cancel hd
  have hi := Field.mul_inv_cancel hz
  have hc := boundary_cross A B v hAB w
  rw [hp, Field.div_eq_mul_inv, Field.div_eq_mul_inv]
  grind

end Field

#print axioms cheb_binet
#print axioms shifted_row_cross
#print axioms boundary_cross
#print axioms boundary_ratio

end PeakCSP28
