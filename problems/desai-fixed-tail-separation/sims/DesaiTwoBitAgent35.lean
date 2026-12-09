import Std

namespace Agent35TwoBit

-- The coefficient band and total aligned-degree inequalities.
theorem band_degree (P E d : Nat) (hP : 16 ≤ P) (hE : 2 ≤ E)
    (h : E+2*d ≤ P-2) : (P+E-2)/2 < P-1-d := by omega

theorem aligned_degree (P E d : Nat) (hP : 16 ≤ P) (h : E+2*d ≤ P-2) :
    (3*P+E-6)/2+d < 2*P-2 := by omega

theorem consecutive_even (r : Int) : r*(r-1) % 2 = 0 := by
  rw [Int.mul_emod]
  have h : r%2=0 ∨ r%2=1 := by omega
  rcases h with h | h
  · simp [h]
  · have h' : (r-1)%2=0 := by omega
    simp [h,h']

-- Algebraic reduction of the residue plus the central coefficient.
theorem gate_reduction (r q1 q2 p : Int) (hp : p%2 = (1+q1)%2) :
    (r*(2*r+1)-2*(2*r+1)+(2*r-1)*(-q1)+(-q1+q2)+2*p)%4
      = (q2+(2-2*r)*q1-r)%4 := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  have he :
      (r*(2*r+1)-2*(2*r+1)+(2*r-1)*(-q1)+(-q1+q2)+2*p)
        -(q2+(2-2*r)*q1-r)
      = 2*(r*(r-1))+2*(p-q1-1) := by grind
  rw [he]
  have h1 := consecutive_even r
  have h2 : (p-q1-1)%2=0 := by omega
  omega

-- A dyadic length >=8 has first two coefficients 2 mod 4.
theorem dyadic_first (m : Int) : (-(8*m-2))%4=2 := by omega

theorem dyadic_second (m : Int) : ((8*m-3)*(4*m-2))%4=2 := by
  have h : (8*m-3)*(4*m-2)=4*(8*m*m-7*m+1)+2 := by grind
  rw [h]
  omega

-- Quadratic binomial coefficient simplification for even E=2r.
theorem half_binomial (r : Int) : (r*(2*r+1))%4=(-r)%4 := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  have h : r*(2*r+1)-(-r)=2*((r+1)*((r+1)-1)) := by grind
  rw [h]
  have hh := consecutive_even (r+1)
  omega

#print axioms band_degree
#print axioms aligned_degree
#print axioms consecutive_even
#print axioms gate_reduction
#print axioms dyadic_first
#print axioms dyadic_second
#print axioms half_binomial

end Agent35TwoBit
