import Std

namespace OrderPackets105

/-- A packet of one coarse term and two opposite fine terms has exact
    horizontal displacement and zero vertical displacement. -/
theorem packet_net (a c b d : Rat) (h : b = 2*d) :
    a + (-c) + (-c) = a-2*c ∧ b+(-d)+(-d)=0 := by
  constructor <;> grind

theorem opposite_packet_net (a c b d : Rat) (h : b = 2*d) :
    -a+c+c = -(a-2*c) ∧ -b+d+d=0 := by
  constructor <;> grind

/-- With radix at least four, each coarse positive packet retains at
    least half of its original horizontal size. -/
theorem packet_lower (a c R : Rat) (ha : 0 < a) (hc : 0 < c)
    (hr : 4 <= R) (he : a=R*c) :
    a/2 <= a-2*c ∧ 0 < a-2*c := by
  have hm := Rat.mul_le_mul_of_nonneg_right hr (by grind : 0 <= c)
  grind

/-- The fine level supplies two copies per coarse packet and still
    retains at least half of the fine terms of each sign. -/
theorem leftovers (M R : Nat) (hr : 4 <= R) :
    2*M <= R*M ∧ R*M <= 2*(R*M-2*M) := by
  have hm := Nat.mul_le_mul_right M hr
  omega

/-- All six entries form a zero-sum full packet. -/
theorem balanced_six (a c : Rat) :
    a + (-c) + (-c) + (-a) + c + c = 0 := by grind

/-- A central digit is forbidden when late signed digits are small
    and the normalized remaining error has absolute value at most two. -/
theorem central_digit (R B m e : Rat) (hB : 0 <= B)
    (hr : 2*B+4 < R) (hm0 : -B <= m) (hm1 : m <= B)
    (he0 : -2 <= e) (he1 : e <= 2) :
    0 < R/2-m+e ∧ R/2-m+e < R := by
  constructor <;> grind

theorem central_not_lattice (R B m e : Rat) (z : Int)
    (hB : 0 <= B) (hr : 2*B+4 < R)
    (hm0 : -B <= m) (hm1 : m <= B)
    (he0 : -2 <= e) (he1 : e <= 2) :
    R/2-m+e ≠ (z : Rat)*R := by
  intro h
  have hg := central_digit R B m e hB hr hm0 hm1 he0 he1
  rw [h] at hg
  have hR : 0 <= R := by grind
  by_cases hz : z <= 0
  · have hz' : (z : Rat) <= 0 := by exact_mod_cast hz
    have hh := Rat.mul_le_mul_of_nonneg_right hz' hR
    grind
  · have hz' : 1 <= (z : Rat) := by
      have hzi : (1 : Int) <= z := by omega
      exact_mod_cast hzi
    have hh := Rat.mul_le_mul_of_nonneg_right hz' hR
    grind

#print axioms packet_net
#print axioms opposite_packet_net
#print axioms packet_lower
#print axioms leftovers
#print axioms balanced_six
#print axioms central_digit
#print axioms central_not_lattice

end OrderPackets105
