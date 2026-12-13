import Std

namespace QuarticSaturation46

def cofactor (a b c d e f : Rat) : Rat × Rat × Rat :=
  (b*f-c*e, c*d-a*f, a*e-b*d)
def determinant (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem cofactors (a b c d e f g h i : Rat) :
  a*(cofactor a b c d e f).1+b*(cofactor a b c d e f).2.1+
    c*(cofactor a b c d e f).2.2 = 0 ∧
  d*(cofactor a b c d e f).1+e*(cofactor a b c d e f).2.1+
    f*(cofactor a b c d e f).2.2 = 0 ∧
  g*(cofactor a b c d e f).1+h*(cofactor a b c d e f).2.1+
    i*(cofactor a b c d e f).2.2 = determinant g h i a b c d e f := by
  simp [cofactor, determinant]
  grind

theorem determinant_cycle (a b c d e f g h i : Rat) :
    determinant a b c d e f g h i = determinant g h i a b c d e f := by
  simp [determinant]
  grind

theorem quartic_perturbation_negative (a b c x : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hpos : 0 < a ∨ 0 < b ∨ 0 < c) (hx : 0 < x) :
    a*(-x)^3-b*(-x)^2+c*(-x) < 0 := by
  have hx2 := Rat.mul_pos hx hx
  have hx3 := Rat.mul_pos hx2 hx
  have ha3 := Rat.mul_nonneg ha (Rat.le_of_lt hx3)
  have hb2 := Rat.mul_nonneg hb (Rat.le_of_lt hx2)
  have hc1 := Rat.mul_nonneg hc (Rat.le_of_lt hx)
  rcases hpos with h | h | h
  · have hh := Rat.mul_pos h hx3; grind
  · have hh := Rat.mul_pos h hx2; grind
  · have hh := Rat.mul_pos h hx; grind

theorem interval_identity (b a c p : Rat) (h : p = a*c) :
    b*(a+c)-b*b-p = -(b-a)*(b-c) := by grind

def chosen (m : Nat) : List Nat :=
  [1,2,3,4,5,6].filter (fun i => (m / 2^(i-1)) % 2 == 1)
def alt : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::t => (a%2 != b%2) && alt (b::t)
def checkMask (m : Nat) : Bool :=
  if (chosen m).length == 4 && alt (chosen m) then
    let miss := ([1,2,3,4,5,6].filter fun i => !(chosen m).contains i)
    match miss with
      | [a,b] => b == a+1 || (a == 1 && b == 6)
      | _ => false
  else true

theorem septic_mask : (List.range 64).all checkMask = true := by decide

#print axioms cofactors
#print axioms determinant_cycle
#print axioms quartic_perturbation_negative
#print axioms interval_identity
#print axioms septic_mask
end QuarticSaturation46
