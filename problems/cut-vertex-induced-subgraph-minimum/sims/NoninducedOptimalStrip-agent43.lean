import Lean
import Std

/- Integer (doubled or quadrupled) arithmetic underlying the optimal uniform
   multiplier strip. The graph-theoretic estimates remain manuscript proofs. -/
namespace NoninducedOptimalStrip43

/-- The extra root surplus at fixed total mass A and t children:
    the concave quadratic is minimized at A=r (compare A=t). -/
theorem top_mass (r A t : Int) (ht : t <= A) (hr : A <= r) :
    (r-A+t-1)*A >= (t-1)*r := by
  have h : 0 <= (r-A)*(A-t+1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Two-child pair payment; the product lower bound is at A=2. -/
theorem two_child_pair (r A : Int) (ha : 2 <= A) (hr : A <= r) :
    (r-A+3)*(A-1) >= r+1 := by
  have h : 0 <= (A-2)*(r-A+2) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Two-child constant payment with the extra spanning subgraphs, scaled by 2. -/
theorem two_child_constant (r : Int) (hr : 6 <= r) :
    (r-2)*(4*r+4)+2*(r+4) >= 3*(r*(r+1)+2) := by
  have h : 0 <= (r-6)*(r+1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- One-child constant payment for child mass at least two. -/
theorem one_child_constant (r : Int) (hr : 6 <= r) :
    (r-2)*(4*r-2)+2*(r+3) > 2*(r*(r+1)+2) := by
  have h : 0 <= (r-6)*(r+1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Twice the t>=3 lower-bound slack after adding at least 12 root choices.
    We double once more to avoid fractions in T_t. -/
theorem many_child_constant (r t : Int) (hr : 6 <= r) (ht : 3 <= t) :
    (r-2)*(2*(2*t-1)*r+t*(t+1)+24) > 2*(t+1)*(r*(r+1)+2) := by
  let x := r-6
  let y := t-3
  have hx : 0 <= x := by dsimp [x]; omega
  have hy : 0 <= y := by dsimp [y]; omega
  have hxx : 0 <= x*x := Int.mul_nonneg hx hx
  have hyy : 0 <= y*y := Int.mul_nonneg hy hy
  have hxy : 0 <= x*y := Int.mul_nonneg hx hy
  have hxxy : 0 <= x*x*y := Int.mul_nonneg hxx hy
  have hxyy : 0 <= x*y*y := Int.mul_nonneg hxy hy
  have hpos : 0 <= 2*x*x + 2*x*x*y + x*y*y + 21*x*y + 32*x + 4*y*y + 36*y := by grind
  have hid : (r-2)*(2*(2*t-1)*r+t*(t+1)+24) - 2*(t+1)*(r*(r+1)+2)
    = 2*x*x + 2*x*x*y + x*y*y + 21*x*y + 32*x + 4*y*y + 36*y + 32 := by
    dsimp [x,y]
    grind
  omega

/-- A delayed root fork is strictly worse than the chord connecting the
    immediate fork and the fully delayed terminal split: exact polynomial. -/
theorem delayed_split (q j u g C d l : Int) :
    (q-j)*((l+1)*C-d+(l*u-g)*q) + j*((l+q+1)*C-d)
      -q*((l+j+1)*C-d+((l+j)*u-g)*(q-j)) = -q*u*j*(q-j) := by grind

/-- The fixed-size crossover enters the optimal strip at k=1+T_(r-2).
    Multiplying the phase difference by 4 and substituting B=T_(r-1). -/
theorem quadratic_crossover (r k : Int) :
    r*r*(r-1)-4*(r-1)-2*(r+2)*(k-1)
      = (r+2)*((r-1)*(r-2)-2*(k-1)) := by grind

end NoninducedOptimalStrip43

#print axioms NoninducedOptimalStrip43.top_mass
#print axioms NoninducedOptimalStrip43.two_child_pair
#print axioms NoninducedOptimalStrip43.two_child_constant
#print axioms NoninducedOptimalStrip43.one_child_constant
#print axioms NoninducedOptimalStrip43.many_child_constant
#print axioms NoninducedOptimalStrip43.delayed_split
#print axioms NoninducedOptimalStrip43.quadratic_crossover
