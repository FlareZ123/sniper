import Std

namespace ConditionalTwin67

theorem five_rows (r la ua lc uc : Int)
    (h1 : -6*r-4*ua-3*lc = 0)
    (h2 : -6*r-4*ua-2*uc = 0)
    (h3 : -2*ua+lc = 0)
    (h4 : 6*r+2*lc = 0)
    (h5 : -6*r-2*la-4*lc = 0) :
    r = 0 ∧ la = 0 ∧ ua = 0 ∧ lc = 0 ∧ uc = 0 := by
  omega

theorem equal_slopes (c123 c132 c213 c231 c312 c321 : Int)
    (h1 : c231-c132 = c312-c213)
    (h2 : c132-c123 = c321-c312) :
    c231 = c123+(c231-c132)+(c132-c123) ∧
    c132 = c123+(c132-c123) ∧
    c312 = c213+(c231-c132) ∧
    c321 = c213+(c231-c132)+(c132-c123) := by
  omega

theorem swap_defects (r s p h : Int) (hp : p ≠ 0) (hh : h ≠ 0)
    (h1 : (r+s)*p = 0) (h2 : s*p+r*(p+h) = 0) : r = 0 ∧ s = 0 := by
  have hrs : r+s = 0 := (Int.mul_eq_zero.mp h1).resolve_right hp
  have heq : s*p+r*(p+h) = (r+s)*p+r*h := by
    rw [Int.mul_add, Int.add_mul]
    omega
  rw [heq, h1, Int.zero_add] at h2
  have hr : r = 0 := (Int.mul_eq_zero.mp h2).resolve_right hh
  exact ⟨hr, by omega⟩

end ConditionalTwin67
#print axioms ConditionalTwin67.five_rows
#print axioms ConditionalTwin67.equal_slopes
#print axioms ConditionalTwin67.swap_defects
