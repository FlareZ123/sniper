import Lean

-- Exact scalar inequalities used in the singular-vector separation proof.
theorem c16_bound : 16 * 4^8 < 3 * 5^8 := by decide

theorem sqrt5_lower : 11^2 < 5 * 5^2 := by decide

theorem separation_cross (a b : Nat) (h : 16*a < 3*b) :
    26*a + 10*b < 13*b + 10*a := by omega

-- Number of nonconstant canonical factors, counting the rational exceptions.
theorem even_factor_count (r : Nat) (h : 2 <= r) :
    3 + r + (r-2) = 2*r+1 := by omega

theorem odd_factor_count (r : Nat) (h : 2 <= r) :
    2 + r + (r-2) = (2*r-1)+1 := by omega

-- The coefficient of x^(m+1-1) is minus trace; this captures the
-- arithmetic difference of the two trace sequences when F jumps.
theorem plus_trace_increase (m f g k l : Nat) (hf : f <= g)
    (hk : k <= 1) : m+1+f+k < m+3+g+l := by omega

theorem minus_trace_decrease (m f g k l : Int) (hf : f+4 <= g)
    (hk : -1 <= k) (hl : l <= 0) :
    m+3-g+l < m+1-f+k := by omega

#print axioms c16_bound
#print axioms sqrt5_lower
#print axioms separation_cross
#print axioms even_factor_count
#print axioms odd_factor_count
#print axioms plus_trace_increase
#print axioms minus_trace_decrease
