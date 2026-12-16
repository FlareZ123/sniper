import Std

namespace OverlapPrivate3

-- A nonzero common residue shift on exactly two shared coordinates has
-- complementary components. If the total residual strictly rises, neither
-- coordinate can wrap. The ideal proof supplies the strict-rise hypothesis.
theorem no_wrap_of_rise (d x y p q : Int)
    (hd : 0<d) (hx : 0≤x ∧ x<d) (hy : 0≤y ∧ y<d)
    (hp : 0<p ∧ p<d) (hq : 0<q ∧ q<d) (hs : p+q=d)
    (hr : (x+p)%d+(y+q)%d>x+y) : x+p<d ∧ y+q<d := by
  have mod_eq (a : Int) (ha : 0≤a) (hb : a<2*d) :
      a%d = if a<d then a else a-d := by
    by_cases h : a<d
    · simp [h,Int.emod_eq_of_lt ha h]
    · have h' : (a-d)%d=a-d := Int.emod_eq_of_lt (by omega) (by omega)
      rw [Int.sub_emod,Int.emod_self,Int.sub_zero] at h'
      rw [Int.emod_emod] at h'
      simpa [h] using h'
  rw [mod_eq (x+p) (by omega) (by omega),mod_eq (y+q) (by omega) (by omega)] at hr
  split at hr <;> split at hr <;> omega

-- Both intervals of deletable block indices cover the group if lambda is
-- at most half the group order. Regardless of lambda, g-1 is accessible.
theorem two_interval_cover (g l a0 z : Nat)
    (ha : a0+l+1=g) (hl : 2*l≤g) (hz : z<g) :
    z≤a0 ∨ (∃ j≤a0, z=l+j) := by
  by_cases h : z≤a0
  · exact Or.inl h
  · exact Or.inr ⟨z-l, by omega, by omega⟩

theorem minus_one_access (g l a0 : Nat) (ha : a0+l+1=g) :
    a0+l=g-1 := by omega

-- If the v-arm has a positive integral extra on a shared row, the u-arm
-- has none there. When X>=Q, the difference v-u is at least d/Q.
theorem extra_gap (d X Q w u v B : Int)
    (hd : 0≤d) (hu : 0≤u) (hX : Q≤X) (hB : 1≤B)
    (hw : X*u=w) (hv : Q*v=w+B*d) : d≤Q*(v-u) := by
  have h1 := Int.mul_nonneg (show 0≤X-Q by omega) hu
  have h2 := Int.mul_nonneg (show 0≤B-1 by omega) hd
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at h1 h2 ⊢
  rw [Int.mul_comm Q v, Int.mul_comm v Q, hv, ←hw]
  omega

-- When lambda exceeds g/2>=Q, accessible -U excludes that extra, even
-- without full cyclic coverage at the left endpoint.
theorem extra_large_phase (d Q l P u rho : Int)
    (hd : 0<d) (hQ : 0<Q) (hl : Q≤l) (hPu : 0≤P*u)
    (hw : l*(P*u)<d) (hgap : d≤Q*rho) (hr : rho<P*u) : False := by
  have h1 := Int.mul_nonneg (show 0≤l-Q by omega) hPu
  have h2 := Int.mul_pos hQ (show 0<P*u-rho by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h1 h2
  omega

-- Fixed gain fixes the total residual. A shared hit uses d-1; the
-- opposite private residual cannot exceed its minimum by one full step m
-- when the original shared residual sum is smaller than m.
theorem forced_private_min (d m C rprivate rrest : Int)
    (hm : 0<m) (hC : C<m) (hr : 0≤rrest)
    (hs : d-1+rprivate+rrest=d+m-2+C)
    (hmin : m-1≤rprivate)
    (hstep : rprivate=m-1 ∨ 2*m-1≤rprivate) : rprivate=m-1 := by
  omega

-- Deletion at a positive hit lowers at least one cap, so ordinary gain
-- cannot fall. Combined with the ordinary capacity upper bound, equality.
theorem deletion_gain (len oldsum newsum gamma : Int)
    (hG : len-oldsum=gamma) (hdrop : newsum≤oldsum-1)
    (hcap : len-1-newsum≤gamma) : len-1-newsum=gamma := by omega

-- For Q>=4, a gap of Q-1 factors of the private exponent (Q-1)d/Q
-- drops at least two pure caps.
theorem private_gap (Q : Int) (hQ : 4≤Q) : 2*Q≤(Q-1)*(Q-1) := by
  have h := Int.mul_nonneg (show 0≤Q-4 by omega) (show 0≤Q by omega)
  simp only [Int.sub_mul,Int.mul_sub,Int.mul_one,Int.one_mul] at h ⊢
  omega

-- Replacing the high-t private witness by the deletion witness makes a
-- common pure factor available when every other witness is at least two
-- ordinary caps below the high-t witness.
theorem corrected_common_pure (q cTop cOther cReplacement : Int)
    (htop : cTop=q+1) (hOther : cOther≤cTop-2)
    (hRep : cReplacement≤cTop-1) : cOther<q ∧ cReplacement-1<q := by omega

-- Stronger phase restriction from the same accessible -U shift:
-- a positive v-extra implies 2*lambda <= Q (assuming P>=Q).
theorem extra_phase_half (d P Q l u v rho B : Int)
    (hd : 0≤d) (hu : 0≤u) (hPQ : Q≤P) (hQ : 0<Q)
    (hB : 1≤B) (hw : l*(P*u)<d) (hv : Q*v=l*(P*u)+B*d)
    (hrho : v-u≤rho) (hr : rho<P*u) (h2l : Q+1≤2*l) : False := by
  have h1 := Int.mul_nonneg (show 0≤P-Q by omega) hu
  have h2 := Int.mul_nonneg (show 0≤B-1 by omega) hd
  have h3 := Int.mul_le_mul_of_nonneg_left hrho (show 0≤Q by omega)
  have h4 := Int.mul_pos hQ (show 0<P*u-rho by omega)
  have hPu : 0≤P*u := Int.mul_nonneg (by omega) hu
  have h5 := Int.mul_nonneg (show 0≤2*l-Q-1 by omega) hPu
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.mul_assoc] at h1 h2 h3 h4 h5 hv hw
  omega

-- The integer shift interval has length at least 2m. Since L<=m,
-- at least two multiples of L can be used, avoiding the one missing block.
theorem grid_width (d m A B x : Int)
    (h : A+B=d-2*m) (hx : x<B) (hx0 : 0≤x) (hA : 0≤A) :
    2*m-1≤d-1-max A x-(B-x) := by omega

theorem two_grid_points (L lo hi : Int) (hL : 0<L)
    (hwidth : 2*L-1≤hi-lo) :
    ∃ z : Int, lo≤z*L ∧ (z+1)*L≤hi := by
  have hmod := Int.emod_nonneg lo (show L≠0 by omega)
  have hlt := Int.emod_lt_of_pos lo hL
  have hdiv := Int.ediv_mul_add_emod lo L
  by_cases h : lo%L=0
  · refine ⟨lo/L, by omega, ?_⟩
    rw [Int.add_mul, Int.one_mul]
    omega
  · refine ⟨lo/L+1, ?_, ?_⟩
    · rw [Int.add_mul, Int.one_mul]
      omega
    · simp only [Int.add_mul, Int.one_mul]
      omega

-- For opposite phase with an interior corner, the two shared overlap
-- contributions are a*y and b*y, in units d/g; equality to g forces y=1.
theorem opposite_shared_unit (a b g y : Int) (hg : 0<g)
    (hab : a+b=g) (h : a*y+b*y=g) : y=1 := by
  rw [←Int.add_mul, hab] at h
  have hh : g*y=g*1 := by simpa using h
  exact Int.eq_of_mul_eq_mul_left (by omega) hh

theorem opposite_private (g P h : Int) (hg : P≤g) (hP : 4≤P)
    (hh : 1≤h) (hbound : g*h<P+2) : h=1 := by
  by_cases hn : h=1
  · exact hn
  · have ht := Int.mul_le_mul_of_nonneg_left (show 2≤h by omega) (show 0≤g by omega)
    rw [Int.mul_comm g 2] at ht
    omega

end OverlapPrivate3

#print axioms OverlapPrivate3.no_wrap_of_rise
#print axioms OverlapPrivate3.two_interval_cover
#print axioms OverlapPrivate3.minus_one_access
#print axioms OverlapPrivate3.extra_gap
#print axioms OverlapPrivate3.extra_large_phase
#print axioms OverlapPrivate3.forced_private_min
#print axioms OverlapPrivate3.deletion_gain
#print axioms OverlapPrivate3.private_gap
#print axioms OverlapPrivate3.corrected_common_pure

#print axioms OverlapPrivate3.extra_phase_half
#print axioms OverlapPrivate3.grid_width
#print axioms OverlapPrivate3.two_grid_points
#print axioms OverlapPrivate3.opposite_shared_unit
#print axioms OverlapPrivate3.opposite_private
