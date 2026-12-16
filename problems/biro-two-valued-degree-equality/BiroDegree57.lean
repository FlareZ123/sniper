import Std

/-! Scalar and local-order certificates for the exact near-boundary degree lemma.
The field-polynomial identities to which these apply are proved in the manuscript. -/
namespace BiroDegree57

/-- The nonzero integer multipliers of the two differential remainder constants. -/
theorem remainder_ranges (e w k t u b v p : Int)
    (hw : 0 ≤ w) (he : e > 11*w+14)
    (hklo : e-w ≤ k) (hkhi : 2*k ≤ 2*e+w)
    (ht : t = 9*e-4*w) (hu : u = e+k-w)
    (hb : 2*b = t-u) (hv : 2*v = t+u)
    (hp : p > t) :
    0 < b ∧ b < p ∧ 0 < 4*u-v ∧ 4*u-v < p ∧
    0 < u ∧ u < p ∧ p > 6*e := by omega

/-- Solving the two constant-coefficient equations, expressed without division. -/
theorem solve_constants (a r au av : Int)
    (h1 : a-r=au) (h2 : 2*a+r=av-2*au) :
    3*a=av-au ∧ 3*r=av-4*au := by omega

/-- The underlying scalar equations hold over arbitrary additive commutative
    groups; this version verifies their mod-p form for actual residues. -/
theorem solve_constants_mod (p a r au av : Int)
    (h1 : (a-r-au) % p = 0) (h2 : (2*a+r-av+2*au) % p = 0) :
    (3*a-av+au) % p = 0 ∧ (3*r-av+4*au) % p = 0 := by
  have hA : 3*a-av+au = (a-r-au)+(2*a+r-av+2*au) := by omega
  have hR : 3*r-av+4*au = (2*a+r-av+2*au)-2*(a-r-au) := by omega
  constructor
  · rw [hA, Int.add_emod, h1, h2]
    simp
  · rw [hR, Int.sub_emod, h2, Int.mul_emod, h1]
    simp

/-- Exact degrees and nonzero leading Wronskian multiplier. -/
theorem degree_ranges (e w k p q5 q6 dw eps d5 d6 dz : Int)
    (hw : 0 ≤ w) (he : e > 11*w+14)
    (hklo : e-w ≤ k) (hkhi : 2*k ≤ 2*e+w)
    (hp : p > 9*e-4*w)
    (hq5 : 2*q5=4*e+w-3*k) (hq6 : 2*q6=2*e+w-k)
    (hdw : 2*dw=5*k-4*e+w) (heps : 0 ≤ eps ∧ eps ≤ 1)
    (hd5 : d5=k-e+2*w) (hd6 : d6=2*(k-e+w))
    (hdz : dz=2*e+w-2*k) :
    0 < q5 ∧ q5 < e ∧ 0 < q6 ∧ q6 < e ∧
    w+eps < dw ∧ dw < e-w ∧
    q5+w+eps < e-w ∧ q6+w+eps < e-w ∧
    dw+q5=e-w+d5 ∧ dw+q6=e-w+d6 ∧
    q5+q6=e+dz ∧ 0 ≤ d5 ∧ 0 ≤ d6 ∧ 0 ≤ dz ∧ dz ≤ 3*w ∧
    0 < 6*q5-5*q6 ∧ 6*q5-5*q6 < 2*e ∧ 2*e < p := by omega

/-- On the surviving branch, s=b-m is strictly between 0 and m. -/
theorem low_residual_precision (e w k t u b v p eps m s : Int)
    (hw : 0 ≤ w) (he : e > 11*w+14)
    (hklo : e-w ≤ k) (hkhi : 2*k ≤ 2*e+w)
    (ht : t=9*e-4*w) (hu : u=e+k-w)
    (hb : 2*b=t-u) (hv : 2*v=t+u)
    (hp : p>t) (hpstep : p=t+1 ∨ p≥2*t+1)
    (heps : 0≤eps ∧ eps≤1) (hm : m=u-eps) (hs : s=b-m) :
    0 < s ∧ s < m ∧ b>u ∧ u>1 ∧
    (0 < 2*v ∧ 2*v < p ∨ p < 2*v ∧ 2*v < 2*p) := by omega

/-- Integer root multipliers cannot vanish modulo the characteristic except
    through literal equality. -/
theorem root_multiplier_range (e p a b : Int)
    (_he : 0 < e) (hp : p > 6*e)
    (ha : 0 ≤ a ∧ a < e) (hb : 0 ≤ b ∧ b < e) :
    -p < 5*b-6*a ∧ 5*b-6*a < p := by omega

/-- A nonzero integer within one period is not zero modulo p. -/
theorem mod_zero_iff_of_small (p z : Int) (_hp : p>0)
    (hl : -p<z) (hu : z<p) : z % p=0 ↔ z=0 := by
  by_cases hn : 0 ≤ z
  · rw [Int.emod_eq_of_lt hn hu]
  · have hzp : 0 ≤ z+p := by omega
    have hzlt : z+p<p := by omega
    have hrem : (z+p)%p=z%p := by
      simp
    have hval : (z+p)%p=z+p := Int.emod_eq_of_lt hzp hzlt
    omega

/-- An abstract local-order row: total multiplicities and order of W. -/
structure RootRow where
  m5 : Nat
  m6 : Nat
  ordW : Nat

def multiplicity (r : RootRow) : Nat := r.m5+r.m6

def sumMult (rs : List RootRow) : Nat := (rs.map multiplicity).sum

def sumOrd (rs : List RootRow) : Nat := (rs.map RootRow.ordW).sum

theorem total_root_bound (rs : List RootRow)
    (h : ∀ r ∈ rs, multiplicity r ≤ r.ordW+1) :
    sumMult rs ≤ sumOrd rs + rs.length := by
  induction rs with
  | nil => simp [sumMult, sumOrd]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [sumMult, sumOrd, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem distinct_root_lower_bound (rs : List RootRow) (e z : Nat)
    (ht : sumMult rs=e+z) (ho : sumOrd rs≤z)
    (hl : ∀ r ∈ rs, multiplicity r≤r.ordW+1) : e≤rs.length := by
  have h := total_root_bound rs hl
  omega

/-- With no Wronskian defect, every root is simple in the product. -/
theorem zero_defect_simple (r : RootRow) (hp : 0 < multiplicity r)
    (hl : multiplicity r ≤ r.ordW+1) (hz : r.ordW=0) :
    multiplicity r=1 := by omega

/-- At a common root the smaller multiplicity is paid for by the Wronskian. -/
theorem gcd_local_charge (a b z : Nat) (ha : a>0) (hb : b>0)
    (h : a+b≤z+1) : min a b ≤ z := by omega

/-- Residual constant case: the local multiplicity and common-root budget. -/
theorem constant_residual_root (a n z : Nat) (ha : a>0)
    (h : a + min n 1 ≤ z+1) (hz : z=0) : a=1 ∧ n=0 := by omega

/-- Exact-degree tightness on the extreme k endpoint. -/
theorem endpoint_defects (e w k d5 d6 dz : Int)
    (hd5 : d5=k-e+2*w) (hd6 : d6=2*(k-e+w))
    (hdz : dz=2*e+w-2*k) :
    (k=e-w → d5=w ∧ d6=0 ∧ dz=3*w) ∧
    (2*k=2*e+w → 2*d5=5*w ∧ d6=3*w ∧ dz=0) := by omega

#print axioms remainder_ranges
#print axioms solve_constants
#print axioms solve_constants_mod
#print axioms degree_ranges
#print axioms low_residual_precision
#print axioms root_multiplier_range
#print axioms mod_zero_iff_of_small
#print axioms total_root_bound
#print axioms distinct_root_lower_bound
#print axioms zero_defect_simple
#print axioms gcd_local_charge
#print axioms constant_residual_root
#print axioms endpoint_defects
end BiroDegree57
