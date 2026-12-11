import Std

/- Scalar checks for the sharp second term of the power-ratio mixed
   degree--Kirchhoff index. The general graph and real-power analysis is
   in the accompanying manuscript, not asserted as a Lean theorem.
   No axioms, sorry, or native_decide. -/
namespace MixedPowerSecondOrder

-- A threshold-free pointwise degree-mass comparison for p=2.
theorem square_mass (n a d e : Rat) (hd : 0 <= d) (he : 0 <= e)
    (hdn : d <= n) (hde : d <= a+e) : d^2 <= a*d+n*e := by
  have h1 := Rat.mul_nonneg hd (show 0 <= a+e-d by grind)
  have h2 := Rat.mul_nonneg he (show 0 <= n-d by grind)
  grind

-- Rooted geodesic quadratic before and after the square completion.
theorem rooted_square (n a l c : Rat) :
    4*c*(l*(n-a)-c*l^2-(1-c)*l) =
      (n-a)^2-(2*c*l-(n-a))^2-4*c*(1-c)*l := by grind

-- Contracted geodesic charge and terminal support loss, for t=2^(-p-1).
theorem contracted_charge (L l t : Rat) :
    l*(L-l)+l+t*l*(l-1) = l*L-(1-t)*l^2+(1-t)*l := by grind

theorem terminal_loss (l j t e r : Rat) (ht : 0 <= t)
    (hj : l-e <= j) (hr : r <= e) :
    2*t*l-(2*t+1)*e <= 2*t*j-r := by
  have h := Rat.mul_nonneg (show 0 <= 2*t by grind)
    (show 0 <= j-l+e by grind)
  grind

-- Exact lower-tail sum for the broom: b=path vertices, f=terminal leaves,
-- L=b+f, l=b+1. The contribution from the hub as target is omitted.
theorem broom_tail (L l b f t : Rat) (hL : L=b+f) (hl : l=b+1) :
    t*b*(b-1)+f*(b+1) =
      l*L-(1-t)*l^2+(1-3*t)*l+2*t := by grind

-- The first two powers of the clique's degree-square mass.
theorem square_core (h : Rat) : h*(h-1)^2 = h^3-2*h^2+h := by grind

-- Exact leading optimization for p=2, with no division by n.
theorem leading_gap (h L : Rat) :
    216/21875*(h+L)^5-(2/7)*h^3*L^2 =
      (2/21875)*(2*h-3*L)^2*
        (12*L^3+76*L^2*h+216*L*h^2+27*h^3) := by grind

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  . have hm := Rat.mul_nonneg hx hx
    grind
  . have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem leading_max (h L : Rat) (hh : 0 <= h) (hL : 0 <= L) :
    (2/7)*h^3*L^2 <= 216/21875*(h+L)^5 := by
  have hh2 := sq_nonneg h
  have hL2 := sq_nonneg L
  have hh3 : 0 <= h^3 := by
    have hm := Rat.mul_nonneg hh2 hh
    grind
  have hL3 : 0 <= L^3 := by
    have hm := Rat.mul_nonneg hL2 hL
    grind
  have hL2h := Rat.mul_nonneg hL2 hh
  have hLh2 := Rat.mul_nonneg hL hh2
  have hs : 0 <= 12*L^3+76*L^2*h+216*L*h^2+27*h^3 := by grind
  have hq := sq_nonneg (2*h-3*L)
  have ht := Rat.mul_nonneg (show (0:Rat) <= 2/21875 by grind) hq
  have hp := Rat.mul_nonneg ht hs
  have he := leading_gap h L
  grind

-- Convex concentration: for any finite list of nonnegative leaf loads,
-- the sum of their squares is at most the square of the total load.
theorem hub_concentration (xs : List Nat) :
    (xs.map (fun x => x*x)).sum <= xs.sum*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
    omega

-- At the stationary proportions for p=2 the leading and second-order
-- constants follow from exact rational arithmetic.
theorem balanced_leading (n h L l : Rat)
    (hh : h=3*n/5) (hL : L=2*n/5) (hl : l=8*n/35) :
    h^3*(l*L-(7/8)*l^2) = 216*n^5/21875 := by grind

theorem balanced_second (n h L l f : Rat)
    (hh : h=3*n/5) (hL : L=2*n/5) (hl : l=8*n/35)
    (hf : f=6*n/35) :
    -2*h^2*(l*L-(7/8)*l^2)+(5/8)*h^3*l+(1/8)*f^2*l^2 =
      -2799*n^4/1500625 := by grind

#print axioms square_mass
#print axioms rooted_square
#print axioms contracted_charge
#print axioms terminal_loss
#print axioms broom_tail
#print axioms square_core
#print axioms leading_gap
#print axioms leading_max
#print axioms hub_concentration
#print axioms balanced_leading
#print axioms balanced_second
end MixedPowerSecondOrder
