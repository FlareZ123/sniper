import Std

namespace DunklComponent94
open Lean.Grind

/-- The oriented bracket, evaluated on any coordinate function. -/
def br {R : Type} [CommRing R] (x : Nat → R) (i j : Nat) : R := x i - x j

theorem plucker {R : Type} [CommRing R] (x : Nat → R) (a b c d : Nat) :
    br x a b * br x c d = br x a c * br x b d + br x a d * br x c b := by
  unfold br
  grind

theorem swap_slot {R : Type} [CommRing R] (x : Nat → R) (a b u v : Nat) :
    br x a u * br x b v - br x b u * br x a v = br x a b * br x u v := by
  unfold br
  grind

theorem odd_path_resolution {R : Type} [CommRing R] (x : Nat → R)
    (ai aj am bj : Nat) (tail : R) :
    br x ai aj * br x am bj * tail =
      br x ai am * br x aj bj * tail + br x ai bj * br x am aj * tail := by
  unfold br
  grind

#print axioms plucker
#print axioms swap_slot
#print axioms odd_path_resolution
end DunklComponent94
