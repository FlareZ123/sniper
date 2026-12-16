import Std

set_option warningAsError true

namespace QuadraticPresburger56

theorem lower_period_representative (l y P : Int) (hP : 0 < P) (hly : l ≤ y) :
    ∃ z : Int, l ≤ z ∧ z < l+P ∧ z ≤ y ∧ P ∣ y-z := by
  let r := (y-l)%P
  have hr0 : 0 ≤ r := Int.emod_nonneg _ (by omega)
  have hrP : r < P := Int.emod_lt_of_pos _ hP
  have hq : 0 ≤ (y-l)/P := Int.ediv_nonneg (by omega) (by omega)
  have hpq : 0 ≤ P*((y-l)/P) := Int.mul_nonneg (by omega) hq
  have hdiv : r+P*((y-l)/P)=y-l := Int.emod_add_mul_ediv _ _
  refine ⟨l+r, by omega, by omega, by omega, ?_⟩
  exact ⟨(y-l)/P, by omega⟩

theorem upper_period_representative (u y P : Int) (hP : 0 < P) (hyu : y ≤ u) :
    ∃ z : Int, u-P < z ∧ z ≤ u ∧ y ≤ z ∧ P ∣ z-y := by
  let r := (u-y)%P
  have hr0 : 0 ≤ r := Int.emod_nonneg _ (by omega)
  have hrP : r < P := Int.emod_lt_of_pos _ hP
  have hq : 0 ≤ (u-y)/P := Int.ediv_nonneg (by omega) (by omega)
  have hpq : 0 ≤ P*((u-y)/P) := Int.mul_nonneg (by omega) hq
  have hdiv : r+P*((u-y)/P)=u-y := Int.emod_add_mul_ediv _ _
  refine ⟨u-r, by omega, by omega, by omega, ?_⟩
  exact ⟨(u-y)/P, by omega⟩

theorem scale_divisibility (f d v : Int) (hf : f ≠ 0) :
    (f*d ∣ f*v) ↔ (d ∣ v) := Int.mul_dvd_mul_iff_left hf

theorem period_preserves_mod (d P y z : Int) (hdP : d ∣ P) (h : P ∣ y-z) :
    y%d=z%d := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  exact Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans hdP h)

def poly (a b c x : Int) : Int := a*x*x+b*x+c

theorem forward_difference (a b c x : Int) :
    poly a b c (x+1)-poly a b c x=2*a*x+a+b := by
  simp only [poly, Int.mul_add, Int.add_mul, Int.mul_one]
  have h : 2*a*x = a*x+a*x := by
    rw [show (2:Int)=1+1 by decide, Int.add_mul, Int.add_mul, Int.one_mul]
  omega

theorem square_difference (x y : Int) :
    x*x-y*y=(x-y)*(x+y) := by
  simp only [Int.sub_mul, Int.mul_add]
  have h : x*y=y*x := Int.mul_comm _ _
  omega

theorem polynomial_difference (a b c x y : Int) :
    poly a b c x-poly a b c y=(x-y)*(a*(x+y)+b) := by
  unfold poly
  have h1 : a*x*x-a*y*y=a*(x*x-y*y) := by
    simp only [Int.mul_sub, Int.mul_assoc]
  have h2 : b*x-b*y=b*(x-y) := by rw [Int.mul_sub]
  have h3 : a*(x*x-y*y)=a*((x-y)*(x+y)) := by rw [square_difference]
  calc
    a*x*x+b*x+c-(a*y*y+b*y+c) = (a*x*x-a*y*y)+(b*x-b*y) := by omega
    _ = a*((x-y)*(x+y))+b*(x-y) := by rw [h1,h2,h3]
    _ = (x-y)*(a*(x+y)+b) := by
      have e1 : a*((x-y)*(x+y))=(x-y)*(a*(x+y)) := by ac_rfl
      have e2 : b*(x-y)=(x-y)*b := Int.mul_comm _ _
      rw [e1,e2]
      exact (Int.mul_add _ _ _).symm

theorem polynomial_period (a b c x y d : Int) (h : d ∣ x-y) :
    poly a b c x%d=poly a b c y%d := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  apply Int.dvd_iff_emod_eq_zero.mp
  rw [polynomial_difference]
  exact Int.dvd_trans h (Int.dvd_mul_right _ _)

-- Monotonicity directly from the two-endpoint difference factor.
theorem increasing_on (a b c x y : Int) (ha : 0 ≤ a) (hxy : x ≤ y)
    (h : 0 ≤ 2*a*x+b) : poly a b c x ≤ poly a b c y := by
  have h1 : 0 ≤ a*(y-x) := Int.mul_nonneg ha (by omega)
  have h2 : a*(y+x)+b=2*a*x+b+a*(y-x) := by
    simp only [Int.mul_add, Int.mul_sub]
    have he : 2*a*x=a*x+a*x := by
      rw [show (2:Int)=1+1 by decide, Int.add_mul, Int.add_mul, Int.one_mul]
    omega
  have h3 : 0 ≤ (y-x)*(a*(y+x)+b) := Int.mul_nonneg (by omega) (by omega)
  have h4 := polynomial_difference a b c y x
  omega

end QuadraticPresburger56

#print axioms QuadraticPresburger56.lower_period_representative
#print axioms QuadraticPresburger56.upper_period_representative
#print axioms QuadraticPresburger56.scale_divisibility
#print axioms QuadraticPresburger56.period_preserves_mod
#print axioms QuadraticPresburger56.forward_difference
#print axioms QuadraticPresburger56.square_difference
#print axioms QuadraticPresburger56.polynomial_difference
#print axioms QuadraticPresburger56.polynomial_period
#print axioms QuadraticPresburger56.increasing_on
