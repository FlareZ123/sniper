import Std
namespace BLLConstant62

/-- Algebra of the complex two-block compression determinant. The real
    diagonal factors are A,D and B,B, and the imaginary off-diagonals
    have opposite signs in the two blocks. -/
theorem first_block (a d u : Rat) (h : u*u*d=225*(1-a)) :
    a*d+(u*d/15)*(u*d/15)=d := by
  have h' := congrArg (fun z : Rat => z*d) h
  grind

theorem compression_det (a b d e u : Rat)
    (h : u*u*d=225*(1-a)) (he : e=u*d/15) :
    (a*d+e*e)*(b*b+e*e)=d*(b*b+e*e) := by
  have h1 := first_block a d u h
  rw [← he] at h1
  rw [h1]

theorem gaussian_covariance_determinant :
    (1:Rat)/192*(1/960)*(1/960)*(1/4800)=(1/921600)*(1/921600) := by grind

theorem normalization : (230400:Nat)*6=1382400 := by decide

theorem volume_exponent : 4*5+2*2=2*(11+1) := by decide

/-- Tail comparison for one positive spectral pair, before division. -/
theorem tail_factor (t u mu : Rat) (htu : u≤t) (hu : 0≤u) (hm : 0≤mu)
    (hmu : 1≤u*mu) :
    (1+u*u*mu*mu)*t ≤ (1+t*t*mu*mu)*u := by
  have ht : 0≤t := by grind
  have ha := Rat.mul_le_mul_of_nonneg_right htu hm
  have htm : 1≤t*mu := by grind
  have hb := Rat.mul_le_mul_of_nonneg_left htm (show 0≤u*mu by grind)
  have hc : 1≤u*mu*(t*mu) := by grind
  have hd : 0≤(t-u)*(u*mu*(t*mu)-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- The rational scalar inequality underlying the hyperbolic-cotangent
    series tail bracket. Both inequalities are cross-multiplied. -/
theorem coth_tail (x : Rat) (hx : 0≤x) :
    (x-x*x)*(1+x) ≤ x ∧ x ≤ x*(1+x) := by
  have h1 : 0≤x*x := Rat.mul_nonneg hx hx
  have h2 : 0≤x*x*x := Rat.mul_nonneg h1 hx
  constructor <;> grind

/-- At least twenty positive full eigenvalues are >=1/(5*pi^2), since
    each positive integer pair m,l contributes two real eigenfunctions. -/
def productPairs : List (Nat × Nat) :=
    ((List.range 5).flatMap fun m => (List.range 5).map fun l => (m+1,l+1)).filter
      (fun p => p.1*p.2≤5)
theorem positive_eigen_count : 2*productPairs.length=20 := by decide

theorem compression_codim : 20-4=16 := by decide

theorem certified_interval_decimal :
    (293015230408:Rat)/1000000 > 293000 ∧ (293238871624:Rat)/1000000 < 293250 := by grind

#print axioms first_block
#print axioms compression_det
#print axioms gaussian_covariance_determinant
#print axioms normalization
#print axioms volume_exponent
#print axioms tail_factor
#print axioms coth_tail
#print axioms positive_eigen_count
#print axioms compression_codim
#print axioms certified_interval_decimal
end BLLConstant62
