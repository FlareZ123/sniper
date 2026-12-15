import Std
namespace OddD3Newton15

theorem cleared_gap (t : Int) :
  let b := (t+1)*(t+2)
  3*b*(b+2)*(b+4) - 2*b^2*(t+3)^2 - 72*(3*t+1) =
    t*(t-1)*(t^4+4*t^3+5*t^2+14*t+84) := by
  grind

theorem gap_positive (t : Int) (ht : 2 ≤ t) :
  let b := (t+1)*(t+2)
  0 < 3*b*(b+2)*(b+4) - 2*b^2*(t+3)^2 - 72*(3*t+1) := by
  dsimp
  rw [cleared_gap]
  have hp : 0 < t := by omega
  have hq : 0 < t-1 := by omega
  have h1 : 0 < t*t := Int.mul_pos hp hp
  have h2 : 0 < t*t*t := Int.mul_pos h1 hp
  have h3 : 0 < t*t*t*t := Int.mul_pos h2 hp
  have hpoly : 0 < t^4+4*t^3+5*t^2+14*t+84 := by grind
  exact Int.mul_pos (Int.mul_pos hp hq) hpoly

theorem degree_count (t : Nat) (ht : 63 ≤ t) :
  (9 + (t-10)) + (8 + (t-10)) + 2 = 2*t-1 := by omega

#print axioms cleared_gap
#print axioms gap_positive
#print axioms degree_count
end OddD3Newton15
