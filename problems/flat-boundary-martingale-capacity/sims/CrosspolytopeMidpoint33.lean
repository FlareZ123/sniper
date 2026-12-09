import Std
namespace CrosspolytopeMidpoint33
theorem square_positive (u v R : Int) (hu : 0 ≤ u) (huR : u ≤ R)
    (hv : 0 ≤ v) (hvR : v ≤ R) :
    -R ≤ 2*u-R ∧ 2*u-R ≤ R ∧ -R ≤ 2*v-R ∧ 2*v-R ≤ R ∧
    R+(2*u-R)=2*u ∧ (2*v-R)+R=2*v := by omega
theorem square_mixed (u v R : Int) (hu : 0 ≤ u) (huR : u ≤ R)
    (hv : -R ≤ v) (hv0 : v ≤ 0) :
    -R ≤ 2*u-R ∧ 2*u-R ≤ R ∧ -R ≤ 2*v+R ∧ 2*v+R ≤ R ∧
    R+(2*u-R)=2*u ∧ (2*v+R)-R=2*v := by omega
def pairMass : List Int → Int
  | [] => 0
  | a::xs => (xs.length : Int)*a + xs.sum + pairMass xs
theorem pairMass_formula (xs : List Int) :
    pairMass xs = ((xs.length : Int)-1)*xs.sum := by
  induction xs with
  | nil => simp [pairMass]
  | cons a xs ih =>
    simp only [pairMass, List.length_cons, List.sum_cons, ih]
    rw [show (↑(xs.length+1) : Int) - 1 = ↑xs.length by omega]
    rw [Int.mul_add, Int.sub_mul, Int.one_mul]
    omega
theorem pairMass_unit (xs : List Int) (h : xs.sum=1) :
    pairMass xs = (xs.length : Int)-1 := by
  rw [pairMass_formula, h, Int.mul_one]
#print axioms square_positive
#print axioms square_mixed
#print axioms pairMass_formula
#print axioms pairMass_unit
end CrosspolytopeMidpoint33
