import Lean
import Std

/- Arithmetic only. Group-theoretic proof is in involution-free-triangle-agent17.md. -/
namespace InvolutionFreeTriangle17

-- b0 = T(s), a = s-1, R = floor(s/2)+1.
theorem even_radius (r : Int) :
    r*(2*r+1) - (r+1)*(2*r-1) = 1 := by
  grind

theorem odd_radius (r : Int) :
    (2*r+1)*(r+1) - (r+1)*(2*r) = r+1 := by
  grind

theorem radius_for_smaller_support (b hi lo R : Int)
    (hR : 1 <= R) (hb : b <= hi)
    (h : R*(hi-lo) < hi) : R*(b-lo) < b := by
  have p : 0 <= (R-1)*(hi-b) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Exact margins in the local Olson boundary count.
theorem even_margin (r : Int) :
    let b := r*(2*r+1)
    let t := r*(4*r+2)-2
    let D := (2*r+1)*r*(r+1)-2
    b*(t-b+1) - (2*r-1)*D = 2*(2*r-1) := by
  dsimp
  grind

theorem odd_margin (r : Int) :
    let b := (2*r+1)*(r+1)
    let t := 4*r*r+7*r-1
    let D := (2*r+2)*r*(r+1)-2+(r+1)*(3*r+1)
    b*(t-b+1) - 2*r*D = 3*r-1 := by
  dsimp
  grind

-- Extend the endpoint contradiction to all smaller permissible b.
theorem margin_monotone (b hi lo t D : Int)
    (hb : 0 < b) (hhi : b <= hi) (hD : t <= D)
    (hm : 0 < hi*(t-hi+1)-(hi-lo)*D) :
    0 < b*(t-b+1)-(b-lo)*D := by
  have p : 0 <= (hi-b)*(D-t-1+b+hi) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Odd terminal ball has room even when the quotient reaches all but one coset.
theorem odd_terminal_room (r h M : Int)
    (hh : h <= r) (hM : (r+1)*(4*r+4)-2 <= M) :
    4*r*r+7*r <= M-h := by
  grind

-- Disjoint translates from the two complementary word radii.
theorem even_ambient_room (r : Int) :
    (r+1)*(4*r+2)-2 = 4*r*r+6*r := by
  grind
theorem odd_ambient_room (r : Int) :
    (r+1)*(4*r+4)-2 = 4*r*r+8*r+2 := by
  grind

end InvolutionFreeTriangle17
#print axioms InvolutionFreeTriangle17.even_radius
#print axioms InvolutionFreeTriangle17.odd_radius
#print axioms InvolutionFreeTriangle17.radius_for_smaller_support
#print axioms InvolutionFreeTriangle17.even_margin
#print axioms InvolutionFreeTriangle17.odd_margin
#print axioms InvolutionFreeTriangle17.margin_monotone
#print axioms InvolutionFreeTriangle17.odd_terminal_room
#print axioms InvolutionFreeTriangle17.even_ambient_room
#print axioms InvolutionFreeTriangle17.odd_ambient_room
