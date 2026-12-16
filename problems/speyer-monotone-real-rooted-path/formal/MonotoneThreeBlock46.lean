import Std

namespace MonotoneThreeBlock46

theorem lower_nested (vi vl vk vj : Rat) (hil : vi > vl)
    (hkj : vk > vj) (hkl : vk = vl) : vi > vj := by grind
theorem upper_nested (vl vi vj vk : Rat) (hil : vi > vl)
    (hkj : vk > vj) (hij : vi = vj) : vk > vl := by grind
theorem split_gap (vi vh vh1 vj : Rat) (h1 : vi > vh)
    (h2 : vh1 > vj) (htie : vh = vh1) : vi > vj := by grind

theorem ordered_means (m1 m2 z : Rat) (h1 : m1 < z) (h2 : z < m2) :
    m1 < m2 := by grind
theorem append_weighted_mean (x y a b : Rat) (hxy : x < y)
    (ha : 0 < a) (hb : 0 < b) :
    x * (a+b) < a*x+b*y ∧ a*x+b*y < y*(a+b) := by
  have h1 := Rat.mul_lt_mul_of_pos_left hxy ha
  have h2 := Rat.mul_lt_mul_of_pos_left hxy hb
  grind

theorem cubic_move (x y z t d : Rat) :
    (t+x)*(t+y)*(t+z) + d*t =
      t^3 + (x+y+z)*t^2 + (x*y+x*z+y*z+d)*t + x*y*z := by grind
theorem double_root_split (x z d : Rat) (hx : 0 < x) (hd : 0 < d) :
    (-x+x)*(-x+x)*(-x+z)+d*(-x) < 0 := by
  have hn : -x < 0 := by grind
  have h := Rat.mul_lt_mul_of_pos_left hn hd
  grind
theorem one_small_product_derivative (u v : Rat) (h : u < v) : 0 < v-u := by grind

def signs (m : Nat) : List Bool :=
  ([1,2,3,4,5].filter (fun i => (m / 2^(i-1)) % 2 == 1)).map (fun i => i%2 == 0)
def alt : List Bool → Bool
  | [] => true
  | [_] => true
  | a::b::t => (a != b) && alt (b::t)
def checkMask (m : Nat) : Bool :=
  if (signs m).length == 4 && alt (signs m) then m == 15 || m == 30 else true
theorem sextic_mask : (List.range 32).all checkMask = true := by decide

#print axioms lower_nested
#print axioms upper_nested
#print axioms split_gap
#print axioms append_weighted_mean
#print axioms cubic_move
#print axioms double_root_split
#print axioms sextic_mask
end MonotoneThreeBlock46
