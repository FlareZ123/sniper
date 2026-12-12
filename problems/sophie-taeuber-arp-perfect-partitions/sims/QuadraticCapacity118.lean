import Lean

namespace QuadraticCapacity118

def profileGcd : List Int → Int
  | [] => 0
  | f :: fs => (Int.gcd f (profileGcd fs) : Int)

-- Signed entries and zeros are permitted. Squaring preserves the gcd
-- by the exact gcd-of-powers identity, for a list of any length.
theorem profileGcd_square (fs : List Int) :
    profileGcd (fs.map (fun x => x^2)) = (profileGcd fs)^2 := by
  induction fs with
  | nil => decide
  | cons f fs ih =>
    simp only [List.map_cons, profileGcd, ih]
    rw [Int.pow_gcd_pow]
    simp

-- A common divisor of A times each list entry divides A times the gcd.
theorem dvd_scaled_profileGcd (fs : List Int) (A b : Int) (hA : 0 ≤ A)
    (h : ∀ f ∈ fs, b ∣ A*f) : b ∣ A*profileGcd fs := by
  induction fs with
  | nil => simp [profileGcd]
  | cons f fs ih =>
    have hf := h f (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    have hg := Int.dvd_coe_gcd hf ht
    rw [Int.gcd_mul_left] at hg
    simpa [profileGcd, Int.natAbs_of_nonneg hA] using hg

-- Exact Gram determinant identity, with the original doubled pencil.
theorem gram_det (r n m g h k t f K L P : Int)
    (hK : r*K=6*n*n+g*f) (hL : r*L=6*m*m+h*f)
    (hP : 2*r*P=12*n*m+k*f)
    (ht : g*m*m+h*n*n-r*t=k*n*m) :
    4*r*r*(K*L-P*P)=24*r*t*f-(k*k-4*g*h)*f*f := by
  have h1 : 4*r*r*(K*L-P*P)=4*(r*K)*(r*L)-(2*r*P)^2 := by grind
  rw [h1,hK,hL,hP]
  have h2 : g*m*m+h*n*n-k*n*m=r*t := by omega
  calc
    _ = 24*(g*m*m+h*n*n-k*n*m)*f-(k*k-4*g*h)*f*f := by grind
    _ = _ := by rw [h2]; grind

-- The exact divisor is 4*r*b for ANY common divisor b of r and 6*t.
theorem det_entry_dvd (r t delta f N b : Int)
    (h : 4*r*r*N=24*r*t*f-delta*f*f)
    (hb : b ∣ r) (ht : b ∣ 6*t) : 4*r*b ∣ delta*(f^2) := by
  rcases hb with ⟨u,hu⟩
  rcases ht with ⟨v,hv⟩
  refine ⟨v*f-u*N, ?_⟩
  grind

-- The primitive finite signed profile is the ONLY cancellation hypothesis.
-- No per-entry modular invertibility is assumed, even at composite moduli.
theorem primitive_det_divisor (fs : List Int) (r t delta b : Int)
    (hd : 0 ≤ delta) (hp : profileGcd fs=1)
    (h : ∀ f ∈ fs, ∃ N : Int, 4*r*r*N=24*r*t*f-delta*f*f)
    (hb : b ∣ r) (ht : b ∣ 6*t) : 4*r*b ∣ delta := by
  have hm : ∀ x ∈ fs.map (fun f => f^2), 4*r*b ∣ delta*x := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨f,hf,rfl⟩
    rcases h f hf with ⟨N,hN⟩
    exact det_entry_dvd r t delta f N b hN hb ht
  have H := dvd_scaled_profileGcd (fs.map (fun f => f^2)) delta (4*r*b) hd hm
  rw [profileGcd_square,hp] at H
  simpa using H

-- Consequence at the maximal common divisor; no primality of r.
theorem primitive_gcd_det (fs : List Int) (r t delta : Int)
    (hd : 0 ≤ delta) (hp : profileGcd fs=1)
    (h : ∀ f ∈ fs, ∃ N : Int, 4*r*r*N=24*r*t*f-delta*f*f) :
    4*r*(Int.gcd r (6*t) : Int) ∣ delta :=
  primitive_det_divisor fs r t delta _ hd hp h (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

-- A positive discriminant divisible by four times r gives an explicit
-- bound, once the relative discriminant estimate 4*delta<=25*g^2 is supplied.
theorem quadratic_bound (r delta g D : Int)
    (_hr : 0 < r) (hd : 0 < delta) (hdiv : 4*r ∣ delta)
    (hg : 0 ≤ g) (hD : g ≤ 6*D) (hrel : 4*delta ≤ 25*g*g) :
    4*r ≤ 225*D*D := by
  have h1 := Int.le_of_dvd hd hdiv
  have h2 := Int.mul_nonneg (show 0 ≤ 6*D-g by omega) (show 0 ≤ 6*D+g by omega)
  have h3 : (6*D-g)*(6*D+g)=36*D*D-g*g := by grind
  have h4 : 36*D*D=36*(D*D) := by grind
  have h5 : 25*g*g=25*(g*g) := by grind
  have h6 : 225*D*D=225*(D*D) := by grind
  omega

-- The normalized pencil has integer entries after dividing by d0.
-- Here c=6/d0, R=r/d0, and l=k/(2*d0).
theorem normalized_gram_det (R n m c g h l t f K L P : Int)
    (hK : R*K=c*n*n+g*f) (hL : R*L=c*m*m+h*f)
    (hP : R*P=c*n*m+l*f)
    (ht : g*m*m+h*n*n-2*l*n*m=R*t) :
    R*R*(K*L-P*P)=c*R*t*f-(l*l-g*h)*f*f := by
  have h1 : R*R*(K*L-P*P)=(R*K)*(R*L)-(R*P)^2 := by grind
  rw [h1,hK,hL,hP]
  calc
    _ = c*(g*m*m+h*n*n-2*l*n*m)*f-(l*l-g*h)*f*f := by grind
    _ = _ := by rw [ht]; grind

theorem normalized_entry_dvd (R c t delta f N b : Int)
    (h : R*R*N=c*R*t*f-delta*f*f)
    (hb : b ∣ R) (ht : b ∣ c*t) : R*b ∣ delta*(f^2) := by
  rcases hb with ⟨u,hu⟩
  rcases ht with ⟨v,hv⟩
  refine ⟨v*f-u*N, ?_⟩
  grind

theorem normalized_primitive_dvd (fs : List Int) (R c t delta b : Int)
    (hd : 0 ≤ delta) (hp : profileGcd fs=1)
    (h : ∀ f ∈ fs, ∃ N : Int, R*R*N=c*R*t*f-delta*f*f)
    (hb : b ∣ R) (ht : b ∣ c*t) : R*b ∣ delta := by
  have hm : ∀ x ∈ fs.map (fun f => f^2), R*b ∣ delta*x := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨f,hf,rfl⟩
    rcases h f hf with ⟨N,hN⟩
    exact normalized_entry_dvd R c t delta f N b hN hb ht
  have H := dvd_scaled_profileGcd (fs.map (fun f => f^2)) delta (R*b) hd hm
  rw [profileGcd_square,hp] at H
  simpa using H

theorem normalized_gcd_dvd (fs : List Int) (R c t delta : Int)
    (hd : 0 ≤ delta) (hp : profileGcd fs=1)
    (h : ∀ f ∈ fs, ∃ N : Int, R*R*N=c*R*t*f-delta*f*f) :
    R*(Int.gcd R (c*t) : Int) ∣ delta :=
  normalized_primitive_dvd fs R c t delta _ hd hp h (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

-- If the profile spacing is R and g>0, a nonzero signed area difference
-- bounds the normalized multiplier by the width of the area band.
theorem normalized_multiplier_bound (R g diff A D : Int)
    (hR : 0 < R) (hg : 0 < g) (hdiff : diff ≠ 0)
    (hs : R ∣ diff) (harea : R*A=g*diff)
    (hlo : -D ≤ A) (hhi : A ≤ D) : g ≤ D := by
  rcases hs with ⟨z,hz⟩
  have hz0 : z ≠ 0 := by intro H; simp [H] at hz; contradiction
  have hmul : R*(A-g*z)=0 := by rw [hz] at harea; grind
  have hAz : A=g*z := by
    rcases Int.mul_eq_zero.mp hmul with h | h
    · omega
    · omega
  by_cases hpos : 0 < z
  · have H := Int.mul_nonneg (show 0 ≤ g by omega) (show 0 ≤ z-1 by omega)
    have H' : g*(z-1)=A-g := by rw [hAz]; grind
    omega
  · have H := Int.mul_nonneg (show 0 ≤ g by omega) (show 0 ≤ -z-1 by omega)
    have H' : g*(-z-1)=-A-g := by rw [hAz]; grind
    omega

-- Final bound, retaining the gcd factor b if desired.
theorem normalized_quadratic_bound (r R d b delta g D : Int)
    (hr : r=d*R) (hR : 0 < R) (hd : 0 < d) (hd6 : d ≤ 6)
    (hb : 1 ≤ b) (hdelta : 0 < delta) (hdiv : R*b ∣ delta)
    (hg : 0 ≤ g) (hgD : g ≤ D) (hrel : 16*delta ≤ 25*g*g) :
    16*R*b ≤ 25*D*D ∧ 8*r ≤ 75*D*D := by
  have h1 := Int.le_of_dvd hdelta hdiv
  have h2 := Int.mul_nonneg (show 0 ≤ D-g by omega) (show 0 ≤ D+g by omega)
  have h3 : (D-g)*(D+g)=D*D-g*g := by grind
  have h4 := Int.mul_nonneg (show 0 ≤ R by omega) (show 0 ≤ b-1 by omega)
  have h5 : R*(b-1)=R*b-R := by grind
  have h6 := Int.mul_nonneg (show 0 ≤ R by omega) (show 0 ≤ 6-d by omega)
  have h7 : R*(6-d)=6*R-r := by rw [hr]; grind
  have h8 : 16*R*b=16*(R*b) := by grind
  have h9 : 25*g*g=25*(g*g) := by grind
  have h10 : 25*D*D=25*(D*D) := by grind
  have h11 : 75*D*D=75*(D*D) := by grind
  omega

-- The D=1 reduced pencil has g=1 and h=±1. A tiny perturbation
-- of the dyadic ratio forces l=1 or l=0 respectively; the resulting
-- discriminant is zero or square. The ratio argument is in prose.
theorem unit_multiplier_discriminants (h l : Int)
    (hh : h=1 ∨ h= -1)
    (hl : (h=1 → l=1) ∧ (h= -1 → l=0)) :
    l*l-h=0 ∨ l*l-h=1 := by
  rcases hh with hh | hh
  · left; rw [hl.1 hh,hh]; decide
  · right; rw [hl.2 hh,hh]; decide

#print axioms profileGcd_square
#print axioms dvd_scaled_profileGcd
#print axioms gram_det
#print axioms det_entry_dvd
#print axioms primitive_det_divisor
#print axioms primitive_gcd_det
#print axioms quadratic_bound
#print axioms normalized_gram_det
#print axioms normalized_entry_dvd
#print axioms normalized_primitive_dvd
#print axioms normalized_gcd_dvd
#print axioms normalized_multiplier_bound
#print axioms normalized_quadratic_bound
#print axioms unit_multiplier_discriminants

end QuadraticCapacity118
