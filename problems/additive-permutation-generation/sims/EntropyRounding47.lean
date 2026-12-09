import Std

namespace Entropy47

/-- Lower triangle: increments (0,0), (1,0), (0,1). -/
theorem lower_mass (d a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a+b ≤ d) :
    0 ≤ d-a-b ∧ 0 ≤ a ∧ 0 ≤ b ∧ (d-a-b)+a+b=d := by omega

theorem lower_moments (d a b i j : Int) :
    (d-a-b)*i+a*(i+1)+b*i=d*i+a ∧
    (d-a-b)*j+a*j+b*(j+1)=d*j+b ∧
    (d-a-b)*(-i-j)+a*(-i-j-1)+b*(-i-j-1) = -(d*i+a)-(d*j+b) := by grind

/-- Upper triangle: increments (1,0), (0,1), (1,1). -/
theorem upper_mass (d a b : Int) (ha : a ≤ d) (hb : b ≤ d) (h : d ≤ a+b) :
    0 ≤ d-b ∧ 0 ≤ d-a ∧ 0 ≤ a+b-d ∧ (d-b)+(d-a)+(a+b-d)=d := by omega

theorem upper_moments (d a b i j : Int) :
    (d-b)*(i+1)+(d-a)*i+(a+b-d)*(i+1)=d*i+a ∧
    (d-b)*j+(d-a)*(j+1)+(a+b-d)*(j+1)=d*j+b ∧
    (d-b)*(-i-j-1)+(d-a)*(-i-j-1)+(a+b-d)*(-i-j-2) = -(d*i+a)-(d*j+b) := by grind

/-- Positive increments in each coordinate have exactly the linear rounding masses. -/
theorem lower_marginal (d a b : Int) :
    (d-a-b)+b=d-a ∧ (d-a-b)+a=d-b ∧ a+b=a+b := by omega

theorem upper_marginal (d a b : Int) :
    (d-b)+(a+b-d)=a ∧ (d-a)+(a+b-d)=b ∧ (d-b)+(d-a)=2*d-a-b := by omega

/-- General floor/ceil support: a point in the closed interval has its positive
    rounding choices inside the same interval. -/
theorem floor_support (d lo hi i a : Int) (hd : 0 < d) (ha : 0 ≤ a) (ha' : a < d)
    (hl : d*lo ≤ d*i+a) (hh : d*i+a ≤ d*hi) :
    lo ≤ i ∧ i ≤ hi ∧ (0 < a → i+1 ≤ hi) := by
  constructor
  · by_cases h : lo ≤ i
    · exact h
    · have h' : i+1 ≤ lo := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hd)
      have he : d*(i+1)=d*i+d := by grind
      omega
  constructor
  · by_cases h : i ≤ hi
    · exact h
    · have h' : hi+1 ≤ i := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hd)
      have he : d*(hi+1)=d*hi+d := by grind
      omega
  · intro hp
    by_cases h : i+1 ≤ hi
    · exact h
    · have h' : hi ≤ i := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hd)
      omega

#print axioms lower_mass
#print axioms lower_moments
#print axioms upper_mass
#print axioms upper_moments
#print axioms lower_marginal
#print axioms upper_marginal
#print axioms floor_support
end Entropy47
