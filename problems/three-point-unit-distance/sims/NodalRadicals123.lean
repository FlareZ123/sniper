import Std

set_option warningAsError true
set_option autoImplicit false

namespace NodalRadicals123

/-- The three roots of a monic cubic give a line in the parametrized nodal
cubic (t,t^2,t^3-1) when their product is one. This identity is scalar; the
projective and field-theoretic arguments are in the manuscript. -/
theorem nodal_line_identity (a b c t : Int) :
    (t-a)*(t-b)*(t-c) = t^3-(a+b+c)*t^2+(a*b+a*c+b*c)*t-a*b*c := by
  grind

theorem nodal_root_identity (a b c : Int) (h : a*b*c=1) :
    a^3-(a+b+c)*a^2+(a*b+a*c+b*c)*a-1=0 := by
  have h0 := nodal_line_identity a b c a
  simp at h0
  grind

/-- Twice the triangular count, written recursively so no division lemmas
or assumptions about primality are needed. -/
def twiceTri : Nat → Nat
  | 0 => 0
  | n+1 => twiceTri n + 2*(n+1)

theorem twiceTri_closed (h : Nat) : twiceTri h = h*(h+1) := by
  induction h with
  | zero => rfl
  | succ h ih =>
    simp only [twiceTri, ih]
    grind

theorem box_count (h : Nat) :
    (2*h+1)^2 = (3*h^2+3*h+1) + twiceTri h := by
  rw [twiceTri_closed]
  grind

theorem box_count_p (h : Nat) :
    4*(3*h^2+3*h+1)=3*(2*h+1)^2+1 := by
  grind

/-- No different positive integer slopes i,j below m have equal projective
lines modulo a modulus p>2m: their difference cannot equal a nonzero
multiple of p. -/
theorem slope_injective (p m i j : Nat) (hp : 2*m < p)
    (hi : i < m) (hj : j < m) (h : i % p = j % p) : i=j := by
  have hi' : i < p := by omega
  have hj' : j < p := by omega
  simpa [Nat.mod_eq_of_lt hi', Nat.mod_eq_of_lt hj'] using h

/-- The two slope families are disjoint: s is odd, both s and 2i lie below
p, and equality modulo p would force equality in Z. -/
theorem odd_sum_slope_disjoint (p i s : Nat) (hi : 2*i<p)
    (hs : s<p) (ho : s%2=1) : (2*i)%p ≠ s%p := by
  rw [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hs]
  omega

/-- The balanced even/odd index count is floor(m^2/4). -/
theorem parity_product_even (k : Nat) : (2*k)^2=4*(k*k) := by
  grind

theorem parity_product_odd (k : Nat) : (2*k+1)^2=4*(k*(k+1))+1 := by
  grind

/-- An elementary complex-null-line calculation can be reduced to the
following transverse coordinate identity; r is orthogonal to the real unit
vector (a,b), so its squared transverse norm equals its other component
squared. This verifies the polynomial identity over an integral model. -/
theorem transverse_identity (a b x y : Int) :
    (a*x+b*y)^2+(a*y-b*x)^2=(a*a+b*b)*(x*x+y*y) := by
  grind

#print axioms nodal_line_identity
#print axioms nodal_root_identity
#print axioms twiceTri_closed
#print axioms box_count
#print axioms box_count_p
#print axioms slope_injective
#print axioms odd_sum_slope_disjoint
#print axioms parity_product_even
#print axioms parity_product_odd
#print axioms transverse_identity
end NodalRadicals123
