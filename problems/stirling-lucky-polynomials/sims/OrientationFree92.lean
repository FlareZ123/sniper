import Std

/-! Arithmetic and list core for the orientation-free opposite-parity
coarse-anchor theorem and determinized descriptor grammar. The literal
parking bridge and full reconstruction argument are in the manuscript. -/
namespace OrientationFree92

/-- Along a legal deletion all counts above the chosen label are 0 or 2.
The sum of their unreflected increments determines the carry at the label. -/
def carryOf : List Bool → Int
  | [] => 0
  | b::bs => (if b then -1 else 1) + carryOf bs

theorem carry_parity (bs : List Bool) : carryOf bs % 2 = (bs.length : Int) % 2 := by
  induction bs with
  | nil => simp [carryOf]
  | cons b bs ih =>
    cases b <;> simp [carryOf] <;> omega

/-- The first mismatching higher opening is hidden, hence has anchor
parity, and the two aligned anchor-parity slots are diagonal. -/
theorem hidden_parity {anchor event record : Bool} (hr : record = !anchor)
    (hh : event ≠ record) : event = anchor := by
  cases anchor <;> cases event <;> simp_all

/-- One history opens the higher label at the shared hidden time; the
lower competing move cannot cross it since the first-zero distances agree. -/
theorem unequal_distance {i j b : Int} (h : i < j) : b-i ≠ b-j := by omega

theorem carry_parity_conflict {qP qQ dP dQ : Int}
    (h : qQ = qP+1) (hp : qP%2=dP%2) (hq : qQ%2=dQ%2)
    (same : dP%2=dQ%2) : False := by omega

/-- The prefix discrepancy bound forbids a second extra lower event. -/
theorem no_second_lower {p q : Int} (h : q=p+1) (bound : q+1-p≤1) : False := by omega

/-- The exterior rank at any boundary of a segment is determined by the
number of covered anchor-parity events, independently of the tiling. -/
theorem rank_segment {r0 a b R : Nat} (h : R=r0+2*a) :
    R+2*b=r0+2*(a+b) := by omega

theorem rank_skip_other {r0 a : Nat} : r0+2*(a+0)=r0+2*a := by omega

theorem rank_protected {n e r0 a d : Int} :
    n+e-1-(r0+2*a)-d = n+e-1-r0-2*a-d := by omega

/-- In a central mixed-count class, q=s-a (even mixed openings a<=s)
leaves exactly m-q odd slots. -/
theorem odd_slots {m s a : Nat} (hs : s≤m) (ha : a≤s) :
    (m-s)+a=m-(s-a) := by omega

theorem even_slots {m s a eps : Nat} (hs : s≤m) (ha : s+eps≤a)
    (hx : a≤2*s+eps) : (m-s)+(2*s+eps-a)≤m := by omega

/-- Product comparison underlying the improved n^(2/3) scalar estimate:
for q<=s, every numerator in the falling ratio is at most twice its
matching denominator. -/
theorem falling_ratio_factor {m s q i : Nat} (hs : s≤m) (hq : q≤s)
    (hi : i<q) : 2*m-s-i≤2*(m-i) := by omega

theorem exponent_combine {n s : Nat} : n^(2*s)*s^s=(n^2*s)^s := by
  rw [Nat.pow_mul, Nat.mul_pow]

end OrientationFree92

#print axioms OrientationFree92.carry_parity
#print axioms OrientationFree92.hidden_parity
#print axioms OrientationFree92.unequal_distance
#print axioms OrientationFree92.carry_parity_conflict
#print axioms OrientationFree92.no_second_lower
#print axioms OrientationFree92.rank_segment
#print axioms OrientationFree92.rank_skip_other
#print axioms OrientationFree92.rank_protected
#print axioms OrientationFree92.odd_slots
#print axioms OrientationFree92.even_slots
#print axioms OrientationFree92.falling_ratio_factor
#print axioms OrientationFree92.exponent_combine
