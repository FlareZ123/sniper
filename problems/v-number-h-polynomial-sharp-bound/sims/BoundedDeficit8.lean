import Std

/- Arithmetic consequences of the Hall-pruned graph bounds. The graph-to-
   arithmetic implications and the real asymptotic interpretation are analytic.
   No axioms beyond Lean's standard foundations; no native_decide or sorry. -/
namespace BoundedDeficit8

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    grind

-- A full block contributes at most one extra charged vertex. The q remaining
-- vertices satisfy 2 w ≤ δ-q+2. The charge and pruning costs are linear.
theorem unweighted_capacity (n d q : Int)
    (h : n ≤ q*(d-q+2)+9*d) : 4*n ≤ (d+20)^2-396 := by
  have hs := sq_nonneg (2*q-(d+2))
  have he : (2*q-(d+2))*(2*q-(d+2)) + 4*(q*(d-q+2)+9*d) = (d+20)^2-396 := by grind
  omega

-- λ=L/T with L>T>0. f=2T F, where F is the weighted deficit.
-- This is the exact scaled weighted discriminant inequality, not a
-- finite-instance test. The two graph capacity estimates share the same q.
theorem weighted_discriminant (n d k q L T f : Int)
    (hq : 0 ≤ q) (hT : 0 ≤ T) (hL : T ≤ L)
    (hf : (L-T)*d+2*T*k ≤ f)
    (h1 : n-14*d ≤ q*(d-q+2))
    (h2 : n-14*d ≤ 2*q*(k-q+1)) :
    4*L*(L+T)*(n-14*d) ≤ (f+2*L)^2 := by
  have hLT : 0 ≤ L-T := by omega
  have hsum : 0 ≤ L+T := by omega
  have a := Int.mul_le_mul_of_nonneg_left h1 hLT
  have b := Int.mul_le_mul_of_nonneg_left h2 hT
  have c := Int.mul_le_mul_of_nonneg_left hf hq
  have hcomb : L*(n-14*d) ≤ q*(f+2*L-(L+T)*q) := by grind
  have hs4 : 0 ≤ 4*(L+T) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hcomb hs4
  have hs := sq_nonneg (f+2*L-2*(L+T)*q)
  have he : (f+2*L-2*(L+T)*q)*(f+2*L-2*(L+T)*q) +
      (4*(L+T))*(q*(f+2*L-(L+T)*q)) = (f+2*L)^2 := by grind
  grind

-- Concrete λ=2:  F2=2F. Uniform bound with no square root in the statement.
theorem lambda_two (n d k q f : Int)
    (hq : 0 ≤ q) (hd : 0 ≤ d) (hk : 0 ≤ k)
    (hf : d+2*k ≤ f)
    (h1 : n-14*d ≤ q*(d-q+2))
    (h2 : n-14*d ≤ 2*q*(k-q+1)) :
    24*n ≤ (f+172)^2 := by
  have h := weighted_discriminant n d k q 2 1 f hq (by decide) (by decide) (by omega) h1 h2
  have hdf : d ≤ f := by omega
  have hf0 : 0 ≤ f := by omega
  have hh : 24*(n-14*d) ≤ (f+4)^2 := by simpa using h
  have hlin : 24*n ≤ (f+4)^2+336*f := by omega
  have he : (f+172)^2 = (f+4)^2+336*f+29568 := by grind
  omega

#print axioms sq_nonneg
#print axioms unweighted_capacity
#print axioms weighted_discriminant
#print axioms lambda_two
end BoundedDeficit8
