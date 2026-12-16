import Std

namespace HigherDivisibility

-- The strict-incidence induction has enough slack for the polar cross term.
theorem crossStrict (n r m p : Int) (hr : r < n)
    (h : n * (p - 1) < (n-m)*r) :
    n*(p-2) < (n-m-1)*r := by
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one] at h ⊢
  omega

-- Removing a universally selected chart coordinate contributes d free bits.
-- d=1 is the elementary affine-linear base, so only d>=2 is needed.
theorem removeColumn (d r m p : Int) (hd : 2 ≤ d) (hp : d < p)
    (hm : 1 ≤ m) (hr : 1 ≤ r)
    (h : m*r < (d+r)*(r-p+1)) :
    m*(r-1) < (d+r-1)*(r-p+d) := by
  have hh : 0 ≤ (d+r-1)*(d-1) - (r-p+1) := by
    have ht : 0 ≤ (d+r-1)*(d-2) := Int.mul_nonneg (by omega) (by omega)
    have he : (d+r-1)*(d-1)-(r-p+1) = (d+r-1)*(d-2)+(d+p-2) := by
      simp only [Int.mul_sub, Int.mul_one, Int.sub_mul, Int.add_mul]
      omega
    omega
  have he : (d+r-1)*(r-p+d)-m*(r-1) =
      (d+r)*(r-p+1)-m*r + ((d+r-1)*(d-1)-(r-p+1)) + m := by
    simp only [Int.mul_sub, Int.mul_add, Int.mul_one, Int.sub_mul, Int.add_mul]
    omega
  omega

-- When chart degree is critical, every term except the top XOR correction
-- is divisible by 2^p by missing variables alone.
theorem lowerCorrection (t p j : Int) (ht : 2 ≤ t) (hj : j ≤ p-2) :
    p ≤ j + t*(p-1-j) := by
  have hz : 0 ≤ (t-2)*(p-1-j) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one] at hz ⊢
  omega

theorem topCorrectionWithoutFullMinor (t p : Int) (hp : 2 ≤ p) :
    t*(t-p+1)+(p-1)*(t-1) < t*t := by
  have he : t*(t-p+1)+(p-1)*(t-1) = t*t-(p-1) := by
    simp only [Int.mul_sub, Int.mul_add, Int.mul_one, Int.sub_mul, Int.one_mul]
    have hc : t*p=p*t := Int.mul_comm _ _
    omega
  omega

-- Graph counting: only a spanning matching can attain deficit minus one.
theorem graphBound (n e z trees cycles treeEdges : Int)
    (hz : 0 ≤ z) (hc : 0 ≤ cycles) (ht : trees ≤ treeEdges)
    (hd : n-e ≤ z+trees) :
    n-e-1 ≤ 2*z+treeEdges+cycles-1 := by omega

theorem graphEquality (n e z trees cycles treeEdges : Int)
    (hz : 0 ≤ z) (hc : 0 ≤ cycles) (ht : trees ≤ treeEdges)
    (hd : n-e ≤ z+trees)
    (he : n-e-1 = 2*z+treeEdges+cycles-1) :
    z=0 ∧ cycles=0 ∧ treeEdges=trees ∧ n-e=trees := by omega

-- Exact lower exponent from the span of m decomposable two-forms.
theorem twoRowExponent (n m h : Int) (hh : h ≤ 2*m) :
    2*n-3*m-1 ≤ 2*(n-h)+max (h-m) 0-1 := by omega

-- A square Grassmannian chart has GL_t size divisible by 2^t for t>=3.
theorem fullSquareExponent (t : Int) (ht : 3 ≤ t) :
    2*t ≤ t*(t-1) := by
  have h : 0 ≤ t*(t-3) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.mul_sub, Int.mul_one] at h ⊢
  omega

-- No change to divisibility under the quotient-polar identity.
theorem polarMultiple (a b c s q u v w : Int)
    (ha : a=q*u) (hb : b=q*v) (hc : c=q*w)
    (hs : s=a+b-2*c) : s=q*(u+v-2*w) := by
  rw [hs,ha,hb,hc]
  simp only [Int.mul_add, Int.mul_sub]
  have he : 2*(q*w)=q*(2*w) := by
    rw [← Int.mul_assoc, Int.mul_comm 2 q, Int.mul_assoc]
  omega

#print axioms crossStrict
#print axioms removeColumn
#print axioms lowerCorrection
#print axioms topCorrectionWithoutFullMinor
#print axioms graphBound
#print axioms graphEquality
#print axioms twoRowExponent
#print axioms fullSquareExponent
#print axioms polarMultiple
end HigherDivisibility
