import Lean
import Std
namespace RankTwoWord17

-- At most three parity losses at layer 3, plus two terminal slots.
-- Four extra slots at layer 2 are impossible.
theorem even_extra_four (r : Int) (hr : 2 <= r) :
    let b := r*(2*r+1)
    let T := (r+1)*(4*r+2)-2
    let D := (2*r+1)*(r+1)*(r+2)-2
    0 < b*(T-1-b+1)-(2*r-1)*(D-1-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

theorem odd_extra_four (r : Int) (hr : 2 <= r) :
    let b := (2*r+1)*(r+1)
    let T := (r+1)*(4*r+4)-2
    let D := (2*r+2)*(r+1)*(r+2)-2
    0 < b*(T-1-b+1)-2*r*(D-1-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

-- Without any extra doubling slots, b <= triangular value minus one
-- already contradicts the local boundary count.
theorem even_one_less (r : Int) (hr : 2 <= r) :
    let b := r*(2*r+1)-1
    let T := (r+1)*(4*r+2)-2
    let D := (2*r+1)*(r+1)*(r+2)-2
    0 < b*(T-5-b+1)-(2*r-2)*(D-9-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r*r) (by omega) p
  grind

theorem odd_one_less (r : Int) (hr : 2 <= r) :
    let b := (2*r+1)*(r+1)-1
    let T := (r+1)*(4*r+4)-2
    let D := (2*r+2)*(r+1)*(r+2)-2
    0 < b*(T-5-b+1)-(2*r-1)*(D-9-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r*r) (by omega) p
  grind

-- With two extra slots, even two early parity losses cannot survive.
theorem even_two_loss (r : Int) (hr : 2 <= r) :
    let b := r*(2*r+1)
    let T := (r+1)*(4*r+2)-2
    let D := (2*r+1)*(r+1)*(r+2)-2
    0 < b*(T-2-b+1)-(2*r-1)*(D-2-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

theorem odd_two_loss (r : Int) (hr : 2 <= r) :
    let b := (2*r+1)*(r+1)
    let T := (r+1)*(4*r+4)-2
    let D := (2*r+2)*(r+1)*(r+2)-2
    0 < b*(T-2-b+1)-2*r*(D-2-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

-- With two extra doubling slots and three parity losses, use their actual radii.
theorem even_three_loss (r d : Int) (hr : 2 <= r) (hd : r+1 <= d) :
    let b := r*(2*r+1)
    let T := (r+1)*(4*r+2)-2
    let D := (2*r+1)*(r+1)*(r+2)-2
    0 < b*(T-3-b+1)-(2*r-1)*(D+4-d-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := 2*r-1) (b := d-r-1) (by omega) (by omega)
  grind

theorem odd_three_loss (r d : Int) (hr : 2 <= r) (hd : r+7 <= 2*d) :
    let b := (2*r+1)*(r+1)
    let T := (r+1)*(4*r+4)-2
    let D := (2*r+2)*(r+1)*(r+2)-2
    0 < b*(T-3-b+1)-2*r*(D+4-d-2*(r+1)) := by
  dsimp
  have p := Int.mul_nonneg (a := r) (b := 2*d-r-7) (by omega) (by omega)
  grind

end RankTwoWord17
#print axioms RankTwoWord17.even_extra_four
#print axioms RankTwoWord17.odd_extra_four
#print axioms RankTwoWord17.even_one_less
#print axioms RankTwoWord17.odd_one_less
#print axioms RankTwoWord17.even_two_loss
#print axioms RankTwoWord17.odd_two_loss
#print axioms RankTwoWord17.even_three_loss
#print axioms RankTwoWord17.odd_three_loss
