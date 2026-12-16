import Std
namespace MultiplierCover15
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

-- Polynomial evaluation on ascending coefficient lists.
def ev (cs : List K) (x : K) : K :=
  match cs with
  | [] => 0
  | a::as => a+x*ev as x

def diag : List K → List K → List K
  | a::as,b::bs => a*b::diag as bs
  | _,_ => []

def mulLinear (cs : List K) (t : K) : List K :=
  match cs with
  | [] => [0]
  | a::as => (-t*a)::(List.zipWith (·+·) cs (mulLinear as t))

-- A more direct formulation of the two terms in D((x-t)q), using
-- coefficient lists padded by zero at opposite ends.
def pencil (as bs : List K) (t : K) : List K :=
  match as,bs with
  | a::as,b::bs => (a-t*b)::pencil as bs t
  | a::as,[] => a::pencil as [] t
  | [],b::bs => (-t*b)::pencil [] bs t
  | [],[] => []

theorem ev_pencil (as bs : List K) (t x : K) :
    ev (pencil as bs t) x = ev as x-t*ev bs x := by
  induction as generalizing bs with
  | nil =>
    induction bs with
    | nil => simp [ev,pencil]; grind
    | cons b bs ih => simp only [pencil,ev,ih]; grind
  | cons a as ih =>
    cases bs with
    | nil => simp only [pencil,ev,ih]; grind
    | cons b bs => simp only [pencil,ev,ih]; grind

theorem shifted_pencil_eval (q g gs : List K) (t x : K) :
    ev (pencil (0::diag gs q) (diag g q) t) x =
      x*ev (diag gs q) x-t*ev (diag g q) x := by
  rw [ev_pencil]
  simp only [ev]
  grind

-- The coefficient-column determinant for the generic coprime pencil.
theorem two_column_minor (a b c d X Y : K) :
    (a*X)*(d*Y)-(b*Y)*(c*X) = (a*d-b*c)*X*Y := by grind

end Ring

section Field
variable {K : Type} [Field K]

theorem nonzero_minor (a b c d X Y : K)
    (h : a*d-b*c≠0) (hx : X≠0) (hy : Y≠0) :
    (a*X)*(d*Y)-(b*Y)*(c*X)≠0 := by
  rw [two_column_minor]
  have hi := Field.mul_inv_cancel h
  have hj := Field.mul_inv_cancel hx
  have hk := Field.mul_inv_cancel hy
  grind

theorem ratios_nonconstant (a b c : K) (ha : a≠0) (hb : b≠0)
    (h : b*b≠a*c) : b/a≠c/b := by
  intro he
  have hi := Field.mul_inv_cancel ha
  have hj := Field.mul_inv_cancel hb
  grind

end Field

-- Positive even valuation exponents do not change parity on crossing a real point.
theorem even_difference (a b : Int) (ha : a % 2 = 0) (hb : b % 2=0) :
    (a-b)%2=0 := by omega

end MultiplierCover15
#print axioms MultiplierCover15.ev_pencil
#print axioms MultiplierCover15.shifted_pencil_eval
#print axioms MultiplierCover15.two_column_minor
#print axioms MultiplierCover15.nonzero_minor
#print axioms MultiplierCover15.ratios_nonconstant
#print axioms MultiplierCover15.even_difference
