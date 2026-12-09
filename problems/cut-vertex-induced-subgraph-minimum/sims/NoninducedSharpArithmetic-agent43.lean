import Lean
import Std

/- Arithmetic only. No graph combinatorics is formalized here. Variables are
   integers; the multiplier identity is polynomial and therefore also holds
   for real multipliers by ordinary algebra. -/
namespace NoninducedSharp43

def twiceT (x : Int) : Int := x * (x + 1)

/-- Twice the joint-objective difference after gluing two canonical rooted
    chains with marked-cut counts x+1,y+1. The target root increment is u+w+g. -/
theorem split_identity (x y u w g dA dB dR lam : Int) :
    twiceT x + 2*x*u + 2*dA + twiceT y + 2*y*w + 2*dB
      + 2*(lam+1)*(x+1+u)*(y+1+w)
      - (twiceT (x+y+1) + 2*(x+y+1)*(u+w+g) + 2*dR
         + 2*lam*(x+y+1+u+w+g))
    = 2*((lam+1)*(u*w-g)+(lam*w-g)*x+(lam*u-g)*y
        +lam*x*y+dA+dB-dR) := by
  unfold twiceT
  grind

/-- The nonterminal one-child top block is strictly paid for at r-1. -/
theorem one_child_pay (r : Int) (hr : 5 <= r) :
    2*r*(r-1) >= r*(r+1)+2 := by
  have h : 0 <= (r-5)*(r+2) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Twice the constant-term payment for t>=2 top-block children. -/
theorem multi_child_pay (r t : Int) (hr : 5 <= r) (ht : 2 <= t) :
    (r-1)*(2*t*r+3*t*t-t) >= (t+1)*(r*(r+1)+2) := by
  let x := r-5
  let y := t-2
  have hx : 0 <= x := by dsimp [x]; omega
  have hy : 0 <= y := by dsimp [y]; omega
  have hxx : 0 <= x*x := Int.mul_nonneg hx hx
  have hyy : 0 <= y*y := Int.mul_nonneg hy hy
  have hxy : 0 <= x*y := Int.mul_nonneg hx hy
  have hxxy : 0 <= x*x*y := Int.mul_nonneg hxx hy
  have hxyy : 0 <= x*y*y := Int.mul_nonneg hxy hy
  have hpoly : 0 <= x*x*y + x*x + 3*x*y*y + 18*x*y + 13*x + 12*y*y + 52*y + 24 := by grind
  have hid : (r-1)*(2*t*r+3*t*t-t)-(t+1)*(r*(r+1)+2)
      = x*x*y + x*x + 3*x*y*y + 18*x*y + 13*x + 12*y*y + 52*y + 24 := by
    dsimp [x,y]
    grind
  omega

/-- The strengthened linear coefficient in the top-block polynomial. -/
theorem top_linear_pay (r h : Int) (hr : 5 <= r) (hh : 1 <= h) :
    (r-1)*(2*h+2) >= r*h+r+1 := by
  have hpos : 0 <= (r-2)*h := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Fixed-k splitting of the two rooted branches with one mass equal to one. -/
theorem fork_difference (x y w r lam : Int) :
    (lam*w-r)*x+(lam-r)*y+lam*x*y - (lam-r)*(x+y)
      = lam*(w-1)*x+lam*x*y := by grind

/-- Numerator of the finite-k crossover relative to r. -/
theorem crossover_numerator (r B d k : Int) :
    r*(k-1+B) - (r*(k-1)-B+d) = (r+1)*B-d := by grind

/-- At the lower edge r-1 of the strip, the fork can win iff k reaches K. -/
theorem crossover_enters_strip (r B d k : Int) :
    (r-1+1)*B+((r-1)-r)*(k-1)-d <= 0 ↔ 1+r*B-d <= k := by grind

end NoninducedSharp43

#print axioms NoninducedSharp43.split_identity
#print axioms NoninducedSharp43.one_child_pay
#print axioms NoninducedSharp43.multi_child_pay
#print axioms NoninducedSharp43.top_linear_pay
#print axioms NoninducedSharp43.fork_difference
#print axioms NoninducedSharp43.crossover_numerator
#print axioms NoninducedSharp43.crossover_enters_strip
