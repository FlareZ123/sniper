import Std

/-! Integer algebra underlying the adjacent valuation-orbit obstruction.
The Fourier/layer-count formula and binomial domination are proved analytically.
`primeCancel` is explicitly the usual integer prime-divisor property. -/
namespace CyclicPowerSingleton18

set_option maxHeartbeats 0

def zs (p M a r : Int) : Int :=
  (M-1)*((2*M-1)*r*(r-1)-2*a*(p-1)*r)-(p-1)*p*a*(M-a)

def cp (p r : Int) : Int := r*(p-r)

def ze (p M d r X c : Int) : Int :=
  (p-1)*(M*(2*M-1)*r^2+M*(d-2*X)*r+X^2-M*d*X)
    -(M-1)*(2*M-1)*c

def uu (p b r : Int) : Int :=
  -2*p^2*r^2+2*(r+p*b)^2+2*(p+1)*cp p r

def vv (p b r : Int) : Int := 2*(r+p*b-p*r)

def ww (p b r : Int) : Int :=
  2*r^2+p*(r^2-3*r-2*b*r)-p^2*b^2+p^3*b

def w4 (p r z : Int) : Int :=
  8*r^2-8*p*r-p^2*(4*z*r+(r-1)^2)

def v0 (p r z : Int) : Int := 2*r-p*(r+1)+z*p^2

theorem z_expansion (p M d a r c : Int) :
  ze p M d r (d*a+r) c =
    (M-1)*((2*M-1)*((p-1)*r^2-c)-2*a*(p-1)*d*r)
      -(p-1)*d^2*a*(M-a) := by
  simp [ze]; grind

theorem first_z (p M a r : Int) :
  ze p M p r (p*a+r) (cp p r) = p * zs p M a r := by
  simp [ze,zs,cp]; grind

theorem z_endpoint_p (p M a : Int) :
  zs p M a p = p*(p-1)*(M-1-a)*(2*M-1-a) := by
  simp [zs]; grind

theorem z_endpoint_pred (p M a : Int) :
  zs p M a (p-1) = (p-1)*(a-2*M+1)*(p*a-(p-2)*(M-1)) := by
  simp [zs]; grind

theorem z_first_mod (p M b A r : Int) :
  p ∣ zs p (p*M) (p*A+b) r - r*(r-1-2*b) := by
  simp [zs]
  -- Ring normalization sees the factor after expanding the polynomial.
  refine ⟨(A^2-A*M)*p^3+(-A^2-2*A*M*r+A*M+2*A*b-M*b)*p^2+
    (2*A*M*r-2*A*b+2*A*r+2*M^2*r^2-2*M^2*r-2*M*b*r+M*b+b^2)*p+
    (-2*A*r+2*M*b*r-3*M*r^2+3*M*r-b^2+2*b*r), ?_⟩
  grind

theorem z_difference (p M r b X : Int) :
  ze p (p*M) p r X (cp p r) - ze p M (p^2) (r+p*b) X (cp p r) =
    (p-1)*M*(vv p b r*X-uu p b r*M-ww p b r) := by
  simp [ze,cp,vv,uu,ww]; grind

theorem z_cube_mod (p L a r : Int) :
  p^3 ∣ ze p (p^2*L) p r (p*a+r) (cp p r)
    - ((p-1)*(p*a+r)^2-cp p r) := by
  simp [ze,cp]
  refine ⟨L*(2*L*p^2*r^2-2*L*p^2*r-a*p^2-2*a*p*r+a*p+2*a*r-3*r^2+3*r), ?_⟩
  grind

theorem u_factor (p b r z : Int) (h : 2*b=r-1+z*p) :
  uu p b r=2*p^2*(b^2-r^2+r+z*r) := by
  simp [uu,cp]; grind

theorem v_identity (p b r z : Int) (h : 2*b=r-1+z*p) :
  vv p b r=v0 p r z := by
  simp [vv,v0]; grind

theorem w_cube_mod (p b r z : Int) (h : 2*b=r-1+z*p) :
  p^3 ∣ 4*ww p b r-w4 p r z := by
  simp [ww,w4]
  refine ⟨4*b-z*(2*b+r-1), ?_⟩
  grind

theorem obstruction_mod (p r z : Int) :
  p^3 ∣ (p-1)*(w4 p r z)^2-16*cp p r*(v0 p r z)^2
    -32*p^2*r^2*((r-1)^2+4*z*r) := by
  simp [w4,v0,cp]
  refine ⟨(r^4+8*r^3*z-4*r^3+16*r^2*z^2-16*r^2*z+6*r^2-16*r*z^2+8*r*z-4*r+1)*p^2+
    (-r^4-8*r^3*z+20*r^3+112*r^2*z-38*r^2+24*r*z+20*r-1)*p
    -16*r^4-96*r^3*z-160*r^2*z+48*r^2-32*r, ?_⟩
  grind

theorem cubic_digit_mod (p b r c z : Int) (h : 2*b=r-1+z*p) :
  p^3 ∣ 4*((p-1)*(r+p*b+p^2*c)^2-cp p r)
    -p^2*(3*r^2-(2+4*z+8*c)*r-1) := by
  simp [cp]
  refine ⟨(4*c^2+4*c*z+z^2)*p^2+
    (-4*c^2+4*c*r-4*c*z-4*c+2*r*z-z^2-2*z)*p+
    4*c*r+4*c+r^2+2*r*z-2*r+2*z+1, ?_⟩
  grind

theorem cube_cancel (p x : Int) (hp : p ≠ 0) (h : p^3 ∣ p^2*x) : p ∣ x := by
  obtain ⟨q,hq⟩ := h
  have he : p^2*(x-p*q)=0 := by grind
  have hp2 : p^2 ≠ 0 := Int.pow_ne_zero hp
  have hx : x-p*q=0 := (Int.mul_eq_zero.mp he).resolve_left hp2
  exact ⟨q, by omega⟩

theorem square_diff (D a b : Int) (h : D ∣ a-b) : D ∣ a^2-b^2 := by
  obtain ⟨q,hq⟩ := h
  refine ⟨q*(a+b), ?_⟩
  grind

theorem no_small_divisor (p x : Int) (hx : 0 < x) (hxp : x < p) : ¬ p ∣ x := by
  intro h; have := Int.le_of_dvd hx h; omega

theorem cancel_obstruction (p r z : Int) : (p-1)*(w4 p r z)^2-16*cp p r*(v0 p r z)^2 -
      ((p-1)*(w4 p r z)^2-16*cp p r*(v0 p r z)^2-32*p^2*r^2*((r-1)^2+4*z*r))
      = p^2*(32*r^2*((r-1)^2+4*z*r)) := by
    grind

-- The exact prime-divisor property is the usual Euclid lemma.  No hypothesis
-- about the Fourier formulas or asymptotic estimates is hidden in this result.
theorem two_layer_interior (p L a b r z : Int)
    (hp : 3 ≤ p) (hL : 0 < L) (hr : 2 ≤ r ∧ r ≤ p-2)
    (hz : z=0 ∨ z=1) (hb : 2*b=r-1+z*p)
    (primeCancel : ∀ x y : Int, p ∣ x*y → p ∣ x ∨ p ∣ y)
    (h1 : ze p (p^2*L) p r (p*a+r) (cp p r)=0)
    (h2 : ze p (p*L) (p^2) (r+p*b) (p*a+r) (cp p r)=0) : False := by
  let X := p*a+r
  let M := p*L
  have hM : 0 < M := Int.mul_pos (by omega) hL
  have h1' : ze p (p*M) p r X (cp p r)=0 := by
    dsimp [M,X]; have he : p*(p*L)=p^2*L := by grind
    rw [he]; exact h1
  have h2' : ze p M (p^2) (r+p*b) X (cp p r)=0 := h2
  have hdiff := z_difference p M r b X
  rw [h1',h2'] at hdiff
  have hcoef : (p-1)*M ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
  have hprod : (p-1)*M*(vv p b r*X-uu p b r*M-ww p b r)=0 := by omega
  have hz0 := (Int.mul_eq_zero.mp hprod).resolve_left hcoef
  have heq : vv p b r*X=uu p b r*M+ww p b r := by omega
  have hU : p^3 ∣ uu p b r*M := by
    rw [u_factor p b r z hb]; dsimp [M]
    exact ⟨2*(b^2-r^2+r+z*r)*L, by clear primeCancel; grind⟩
  have hVX : p^3 ∣ 4*vv p b r*X-4*ww p b r := by
    obtain ⟨q,hq⟩ := hU
    refine ⟨4*q, ?_⟩; clear primeCancel; grind
  have hW : p^3 ∣ 4*vv p b r*X-w4 p r z := by
    have h := Int.dvd_add hVX (w_cube_mod p b r z hb)
    have he : (4*vv p b r*X-4*ww p b r)+(4*ww p b r-w4 p r z)=4*vv p b r*X-w4 p r z := by omega
    rwa [he] at h
  have hZ0 := z_cube_mod p L a r
  rw [h1] at hZ0
  have hZ : p^3 ∣ (p-1)*X^2-cp p r := by
    dsimp [X]; exact Int.dvd_neg.mp (by simpa using hZ0)
  have hS := square_diff (p^3) (4*vv p b r*X) (w4 p r z) hW
  have hZV := Int.dvd_mul_of_dvd_right (b := 16*(vv p b r)^2) hZ
  have hSS := Int.dvd_mul_of_dvd_right (b := p-1) hS
  have hc := Int.dvd_sub hZV hSS
  have he : 16*(vv p b r)^2*((p-1)*X^2-cp p r)
      -(p-1)*((4*vv p b r*X)^2-(w4 p r z)^2)
      = (p-1)*(w4 p r z)^2-16*cp p r*(vv p b r)^2 := by clear primeCancel; grind
  rw [he, v_identity p b r z hb] at hc
  have hR := Int.dvd_sub hc (obstruction_mod p r z)
  have hR' : p^3 ∣ p^2*(32*r^2*((r-1)^2+4*z*r)) := by rwa [cancel_obstruction p r z] at hR
  have hP := cube_cancel p _ (by omega) hR'
  have hsq : (r-1)^2+4*z*r=(r-1+2*z)^2 := by clear primeCancel; rcases hz with h|h <;> subst z <;> grind
  rw [hsq] at hP
  have hnot2 := no_small_divisor p 2 (by omega) (by omega)
  have hnot32 : ¬ p ∣ (32 : Int) := by
    intro h
    have h' : p ∣ (2 : Int)*16 := by simpa using h
    rcases primeCancel 2 16 h' with hh|hh
    · exact hnot2 hh
    have h' : p ∣ (2 : Int)*8 := by simpa using hh
    rcases primeCancel 2 8 h' with hh|hh
    · exact hnot2 hh
    have h' : p ∣ (2 : Int)*4 := by simpa using hh
    rcases primeCancel 2 4 h' with hh|hh
    · exact hnot2 hh
    have h' : p ∣ (2 : Int)*2 := by simpa using hh
    rcases primeCancel 2 2 h' with hh|hh <;> exact hnot2 hh
  rcases primeCancel (32*r^2) ((r-1+2*z)^2) hP with h|h
  · rcases primeCancel 32 (r^2) h with h|h
    · exact hnot32 h
    have h' : p ∣ r*r := by simpa [Int.pow_succ] using h
    rcases primeCancel r r h' with h|h <;> exact no_small_divisor p r (by omega) (by omega) h
  · have h' : p ∣ (r-1+2*z)*(r-1+2*z) := by simpa [Int.pow_succ] using h
    rcases primeCancel (r-1+2*z) (r-1+2*z) h' with h|h <;>
      exact no_small_divisor p (r-1+2*z) (by omega) (by omega) h

-- Threshold constants in the Vandermonde estimates.
theorem thresholds :
    13^14 > 4*12^12 ∧ 13^7 > 40*7^7 ∧
    3^30 > 4*12^12 ∧ 3^27 > 40*10^10 ∧
    211^14 > 4*20^20 ∧ 211^5 > 24*10^10 := by decide

#print axioms z_expansion
#print axioms first_z
#print axioms z_endpoint_p
#print axioms z_endpoint_pred
#print axioms z_first_mod
#print axioms z_difference
#print axioms z_cube_mod
#print axioms u_factor
#print axioms v_identity
#print axioms w_cube_mod
#print axioms obstruction_mod
#print axioms cubic_digit_mod
#print axioms cube_cancel
#print axioms square_diff
#print axioms no_small_divisor
#print axioms cancel_obstruction
#print axioms two_layer_interior
#print axioms thresholds
end CyclicPowerSingleton18
