import Std

namespace TernaryDegree54

/-- The nonnegative even excess of the signed mod-4 bound. -/
theorem even_excess (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hpar : (a+b)%2=1) (h0 : a=0 → 3≤b) :
    0 ≤ 3*a+b-3 ∧ (3*a+b-3)%2=0 := by
  by_cases h : a=0
  · have := h0 h; omega
  · omega

/-- Arithmetic envelopes of the graph-theoretic low-profile bounds.
Here x0=2*a, x1=b, x2=c and s=3*a+b-3. -/
theorem degree_envelopes (r a b c s : Int)
    (hr : 4≤r) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hs : 0≤s)
    (heq : s+3=3*a+b) (heven : s%2=0)
    (h0 : s=0 → 2*r-2+2*a≤c)
    (h2 : s=2 → 2*r-4≤c)
    (h4 : s=4 → r-2≤c) :
    4*c+(6*r-8)*a+2*r*b ≥ 14*r-8 ∧
    6*c+6*(r-1)*a+2*(r-1)*b ≥ 18*(r-1) := by
  have hA : 2*c+r*s ≥ 4*r-4+4*a := by
    by_cases h : s=0
    · have h' := h0 h; simp [h]; omega
    by_cases h' : s=2
    · have hh := h2 h'; simp [h', Int.mul_comm r] at *; omega
    by_cases h'' : s=4
    · have hh := h4 h''; simp [h'', Int.mul_comm r] at *; omega
    have hs6 : 6≤s := by omega
    have hp := Int.mul_nonneg (show 0≤r-4 by omega) (show 0≤s-6 by omega)
    simp only [Int.sub_mul, Int.mul_sub] at hp
    omega
  have hB : 3*c+(r-1)*s ≥ 6*(r-1) := by
    by_cases h : s=0
    · have h' := h0 h; simp [h]; omega
    by_cases h' : s=2
    · have hh := h2 h'; simp [h', Int.sub_mul, Int.mul_comm r] at *; omega
    by_cases h'' : s=4
    · have hh := h4 h''; simp [h'', Int.sub_mul, Int.mul_comm r] at *; omega
    have hs6 : 6≤s := by omega
    have hp := Int.mul_nonneg (show 0≤r-1 by omega) (show 0≤s-6 by omega)
    simp only [Int.mul_sub] at hp
    omega
  have hC := congrArg (fun t : Int => r*t) heq
  change r*(s+3)=r*(3*a+b) at hC
  rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc, Int.mul_comm r 3, Int.mul_assoc] at hC
  simp only [Int.sub_mul, Int.mul_assoc] at hB ⊢
  omega


#print axioms even_excess
#print axioms degree_envelopes
end TernaryDegree54
