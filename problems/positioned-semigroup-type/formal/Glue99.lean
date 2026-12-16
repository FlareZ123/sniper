import Std
namespace Glue99
theorem coprime_shift {a b x y u v : Int} (ha : 0 < a)
    (hc : Int.gcd a b = 1) (he : a*x+b*y = a*u+b*v) :
    ∃ k : Int, y = v+a*k ∧ x = u-b*k := by
  have hd : a ∣ b*(y-v) := ⟨u-x, by grind⟩
  have hd' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=a) (n:=b) (m:=y-v)).mpr hd
  rw [hc] at hd'
  simp at hd'
  obtain ⟨k,hk⟩ := hd'
  refine ⟨k,by omega,?_⟩
  have hh : a*(x-(u-b*k))=0 := by grind
  rcases Int.mul_eq_zero.mp hh with h | h
  · omega
  · omega
theorem small_shift {b m x k : Int} (hb : m < b) (hm : 0 ≤ m)
    (hx : 0 ≤ x) (he : x = m-b*k) : k ≤ 0 := by
  by_cases h : k ≤ 0
  · exact h
  · have hk : 1 ≤ k := by omega
    have hb' : 0 ≤ b := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hk hb'
    simp at hh
    omega
theorem cross_product {a b x y : Int} (ha : 0 < a) (hb : 0 < b)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : Int.gcd a b = 1)
    (he : a*x+b*y=a*b) : (x=b ∧ y=0) ∨ (x=0 ∧ y=a) := by
  obtain ⟨k,h1,h2⟩ := coprime_shift (a:=a) (b:=b) (u:=b) (v:=0) ha hc (by simpa using he)
  have h0 : 0 ≤ k := by
    by_cases h : 0 ≤ k
    · exact h
    · have h' : k < 0 := by omega
      have h'' := Int.mul_lt_mul_of_pos_left h' ha
      simp at h''
      omega
  have h3 : k ≤ 1 := by
    by_cases h : k ≤ 1
    · exact h
    · have h' : 1 < k := by omega
      have h'' := Int.mul_lt_mul_of_pos_left h' hb
      simp at h''
      omega
  have hk : k=0 ∨ k=1 := by omega
  rcases hk with rfl | rfl <;> simp_all
#print axioms coprime_shift
#print axioms small_shift
#print axioms cross_product
end Glue99
