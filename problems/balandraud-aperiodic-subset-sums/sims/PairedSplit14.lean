import Std
namespace PairedSplit14

def F (m : Int) : Int := 1 + (m+1)*(m+1)/4

/-- Floor-square lower and upper bounds, valid over all integer inputs. -/
theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  have he : (m+1)*(m+1) = m*m+2*m+1 := by grind
  have hdiv : 4*((m+1)*(m+1)/4) + (m+1)*(m+1)%4 = (m+1)*(m+1) := by omega
  let n := (m+1)/2
  have hr : m+1=2*n ∨ m+1=2*n+1 := by omega
  have hmod : (m+1)*(m+1)%4 <= 1 := by
    rcases hr with h | h
    · have hsq : (m+1)*(m+1)=4*(n*n) := by grind
      omega
    · have hsq : (m+1)*(m+1)=4*(n*n+n)+1 := by grind
      omega
  have hm0 : 0 <= (m+1)*(m+1)%4 := by omega
  unfold F
  omega

/-- A full-weight orbit is forced by the paired and antipodal defect
    bounds: otherwise m <= 3 sqrt(2m-7). -/
theorem core_exists (m r j s b : Int) (hm : 14 <= m)
    (hr : 0 <= r) (_hj : 0 <= j) (hs : 0 <= s) (hb : 0 <= b)
    (hcount : m=4*r+3*j+2*s+b)
    (hdefect : (j+2*s+b)*(j+2*s+b) <= 2*m-7) : 0 < r := by
  by_cases hr0 : r=0
  · exfalso
    have h1 := Int.mul_nonneg (show 0 <= 3*(j+2*s+b)-m by omega)
      (show 0 <= 3*(j+2*s+b)+m by omega)
    have he : (3*(j+2*s+b)-m)*(3*(j+2*s+b)+m) =
        9*((j+2*s+b)*(j+2*s+b))-m*m := by grind
    have h2 := Int.mul_nonneg (show 0 <= m-14 by omega) (show 0 <= m-4 by omega)
    have he2 : (m-14)*(m-4)=m*m-18*m+56 := by grind
    omega
  · omega

/-- The merged distinct-set layer pays the entire conjectured bound.
    The added unit is the quotient-saturation credit. -/
theorem merged_bound (m t k Y : Int) (hm : 12 <= m)
    (hcount : m=2*t+k) (hy : t*(t+1)+F k-4 <= Y) : F m <= 2*Y+1 := by
  have hk := (F_bounds k).1
  have hf := (F_bounds m).2
  have hsq : 0 <= (2*t-k)*(2*t-k) := by
    by_cases h : 0 <= 2*t-k
    · exact Int.mul_nonneg h h
    · have h' : 0 <= -(2*t-k) := by omega
      have hp := Int.mul_nonneg h' h'
      grind
  have he : 8*(t*(t+1))+2*(k*k+2*k+4)-32+4 - (m*m+4*m-20) = (2*t-k)*(2*t-k) := by grind
  omega

#print axioms F_bounds
#print axioms core_exists
#print axioms merged_bound
end PairedSplit14
