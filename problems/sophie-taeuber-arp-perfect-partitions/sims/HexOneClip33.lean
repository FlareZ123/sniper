import Std
import Std.Tactic

namespace HexOneClip33

-- The two index-13 projections for the star in diagonal coordinates.
def star : List (Int × Int) := [(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(2,0),(-2,0),(0,2),(0,-2),(2,2),(-2,-2)]
def proj (m : Int) : List Int := (star.map fun (x,y) => (x + m*y) % 13).eraseDups

theorem slopes : ((List.range 13).filter fun m => (proj (Int.ofNat m)).length == 13) = [3,9] := by decide

theorem star_size : star.eraseDups.length = 13 := by decide

def area (X Y C E : Int) : Int := 2*X*Y-C*C-E*E

theorem ring_1 (a b p : Int) : area (a+b-p) a (a-p) a = 2*a*b-p*p := by
  unfold area
  grind

theorem ring_4 (a c q : Int) : area a (a+c-q) a (a-q) = 2*a*c-q*q := by
  unfold area
  grind

theorem ring_3 (b c r : Int) : area b c 0 r = 2*b*c-r*r := by
  unfold area
  grind

theorem symmetric_mass (a p : Int) : area (4*a-6*p) (2*a-2*p) (a-p) (2*a-3*p) - (2*a*a-p*p) = 9*a*a-26*a*p+15*p*p := by
  unfold area
  grind

theorem radial_pos (a b p : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : 0 < 2*a*b-p*p) : 0 < a ∧ 0 < b := by
  have hp : 0 ≤ p*p := by
    by_cases hpos : 0 ≤ p
    · exact Int.mul_nonneg hpos hpos
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  constructor <;> grind

theorem rounding (x y : Int) (h1 : x-y < 1) (h2 : y-x < 1) : x=y := by omega

end HexOneClip33

#print axioms HexOneClip33.slopes
#print axioms HexOneClip33.star_size
#print axioms HexOneClip33.ring_1
#print axioms HexOneClip33.ring_4
#print axioms HexOneClip33.ring_3
#print axioms HexOneClip33.symmetric_mass
#print axioms HexOneClip33.radial_pos
#print axioms HexOneClip33.rounding
