import Std

set_option warningAsError true
namespace FourEigenvalueOdd100

-- Three independently varying integer coordinates cost at least three units
-- of rank, contradicting the rank-two Fourier multiplicity budget.
theorem three_range_budget (t e x ru rv rw : Int)
    (ht : 0 <= t) (he : 0 <= e) (hx : 0 <= x)
    (hu : 1 <= ru) (hv : 1 <= rv) (hw : 1 <= rw)
    (h : t+e+x=2-ru-rv-rw) : False := by omega

-- The exact endpoint conclusion in the Fourier Parseval singleton argument.
theorem parseval_endpoints (B m : Int) (hm : 0 < m) (hmB : m < B)
    (h : m*(B-m) <= B-1) : m=1 ∨ m=B-1 := by
  by_cases h1 : m=1
  · exact Or.inl h1
  · by_cases h2 : m=B-1
    · exact Or.inr h2
    · have hpos : 0 < m-1 := by omega
      have hpos' : 0 < B-m-1 := by omega
      have hp := Int.mul_pos hpos hpos'
      have hid : (m-1)*(B-m-1)=m*(B-m)-(B-1) := by grind
      omega

-- A difference of binary digits cannot be a nonzero multiple of an odd prime.
theorem binary_difference (p z : Int) (hp : 3 <= p)
    (hz : -1 <= z ∧ z <= 1) (hd : p ∣ z) : z=0 := by
  obtain ⟨q,hq⟩ := hd
  by_cases hq0 : q=0
  · simp [hq0] at hq; exact hq
  · by_cases hpos : 0 < q
    · have hh : p*1 <= p*q := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
    · have hh : p*q <= p*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega

-- The analogous ternary trace-digit step also works for p=3.
theorem ternary_difference (p z : Int) (hp : 3 <= p)
    (hz : -2 <= z ∧ z <= 2) (hd : p ∣ z) : z=0 := by
  obtain ⟨q,hq⟩ := hd
  by_cases hq0 : q=0
  · simp [hq0] at hq; exact hq
  · by_cases hpos : 0 < q
    · have hh : p*1 <= p*q := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
    · have hh : p*q <= p*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega

-- Exact Bezout cancellation used when a Fourier inversion denominator is
-- coprime to p. This is stated with the explicit Bezout witness.
theorem coprime_cancel (p Q z u v : Int) (hBez : u*Q+v*p=1)
    (h : p ∣ Q*z) : p ∣ z := by
  obtain ⟨l,hl⟩ := h
  refine ⟨u*l+v*z, ?_⟩
  calc
    z = (u*Q+v*p)*z := by rw [hBez,Int.one_mul]
    _ = p*(u*l+v*z) := by grind

-- A constant even slab trace is 0 or -2; complement negates and shifts it.
theorem even_slab_trace (middle c : Int) (hc : 0 <= c ∧ c <= 2)
    (h : c = -2*middle) : middle=0 ∨ middle=(-1) := by omega

-- In the two-group trace decomposition, a unit coefficient follows from
-- any nonzero integer Fourier sum with absolute product <= 1.
theorem unit_product (q f : Int) (hq : q ≠ 0) (hf : f ≠ 0)
    (h : -1 <= q*f ∧ q*f <= 1) : q=1 ∨ q=(-1) := by
  by_cases hqpos : 0 < q
  · by_cases hfpos : 0 < f
    · have hp : q*1 <= q*f := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
    · have hp : q*f <= q*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
  · have hqn : 0 < -q := by omega
    have hh : -1 <= (-q)*f ∧ (-q)*f <= 1 := by
      rw [Int.neg_mul]; omega
    by_cases hfpos : 0 < f
    · have hp : (-q)*1 <= (-q)*f := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
    · have hp : (-q)*f <= (-q)*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega

#print axioms three_range_budget
#print axioms parseval_endpoints
#print axioms binary_difference
#print axioms ternary_difference
#print axioms coprime_cancel
#print axioms even_slab_trace
#print axioms unit_product
end FourEigenvalueOdd100
