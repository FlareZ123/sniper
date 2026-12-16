import Std
open Lean.Grind Std
namespace Weighted39Scalar5
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
section Scalar
variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def D (x : R) : R := 15-4*x
def P (x : R) : R := 15+4*x
def r (x : R) : R := 240*x/(D x*D x)
def p (x : R) : R := P x/D x

theorem div_le_cross (a b d : R) (hd : 0<d) : a/d≤b ↔ a≤b*d := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd,Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem dpos (x : R) (hx : x≤1) : 0<D x := by unfold D; grind

theorem dsqpos (x : R) (hx : x≤1) : 0<D x*D x := OrderedRing.mul_pos (dpos x hx) (dpos x hx)

theorem r_times (x : R) (hx : x≤1) : r x*(D x*D x)=240*x := by
  unfold r
  exact Field.div_mul_cancel (Preorder.ne_of_gt (dsqpos x hx))

theorem p_times (x : R) (hx : x≤1) : p x*D x=P x := by
  unfold p
  exact Field.div_mul_cancel (Preorder.ne_of_gt (dpos x hx))

theorem r_zero : r (0:R)=0 := by unfold r; rw [Semiring.mul_zero,Field.div_eq_mul_inv,Semiring.zero_mul]

theorem r_nonneg (x : R) (hx : 0≤x) (hx1 : x≤1) : 0≤r x := by
  have h := r_times x hx1
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (dsqpos x hx1)).1
  grind

theorem r_bounds (x : R) (hx : 0≤x) (hx1 : x≤1) : 16*x≤15*r x ∧ r x≤2*x := by
  have hd := dsqpos x hx1
  have h := r_times x hx1
  have hD1 : 0≤15-D x := by unfold D; grind
  have hD2 : 0≤D x-11 := by unfold D; grind
  have hn1 := OrderedRing.mul_nonneg hD1 (show 0≤15+D x by have := dpos x hx1; grind)
  have hn2 := OrderedRing.mul_nonneg hD2 (show 0≤D x+11 by have := dpos x hx1; grind)
  have h1 : D x*D x≤225 := by grind
  have h2 : 121≤D x*D x := by grind
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).1
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h1 hx
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).1
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h2 hx
    grind

theorem r_mono (a b : R) (ha : 0≤a) (hab : a≤b) (hb : b≤1) : r a≤r b := by
  have hda := dsqpos a (by grind)
  have hdb := dsqpos b hb
  have hden := OrderedRing.mul_pos hda hdb
  have h1 := r_times a (by grind)
  have h2 := r_times b hb
  have hab1 : a*b≤1 := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right (show a≤1 by grind) (show 0≤b by grind)
    grind
  have hpos : 0≤(b-a)*(225-16*a*b) := OrderedRing.mul_nonneg (by grind) (by grind)
  have he : (r b-r a)*((D a*D a)*(D b*D b))=240*(b-a)*(225-16*a*b) := by
    unfold D at *
    grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  grind

theorem p_nonneg (x : R) (hx : 0≤x) (hx1 : x≤1) : 0≤p x := by
  have h := p_times x hx1
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (dpos x hx1)).1
  unfold P at h
  grind

theorem p_square (x : R) (hx : x≤1) : p x*p x=1+r x := by
  have h1 := p_times x hx
  have h2 := r_times x hx
  have h3 : (p x*p x)*(D x*D x)=P x*P x := by grind
  apply le_antisymm
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (dsqpos x hx)).1
    unfold P D at *
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (dsqpos x hx)).1
    unfold P D at *
    grind

theorem p_parallel (a b : R) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤1) : p a*p b≤p (a+b) := by
  have hda := dpos a (by grind)
  have hdb := dpos b (by grind)
  have hdc := dpos (a+b) hab
  have hden := OrderedRing.mul_pos (OrderedRing.mul_pos hda hdb) hdc
  have h1 := p_times a (by grind)
  have h2 := p_times b (by grind)
  have h3 := p_times (a+b) hab
  have hprod : 0≤a*b*(a+b) := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha hb) (by grind)
  have he : (p (a+b)-p a*p b)*(D a*D b*D (a+b))=128*a*b*(a+b) := by
    unfold D P at *
    grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  grind

theorem r_parallel (a b : R) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤1) : r a+r b+r a*r b≤r (a+b) := by
  have h1 := p_parallel a b ha hb hab
  have h2 := p_nonneg a ha (by grind)
  have h3 := p_nonneg b hb (by grind)
  have h4 := p_nonneg (a+b) (by grind) hab
  have h5 := OrderedRing.mul_nonneg h2 h3
  have h6 := OrderedRing.mul_le_mul_of_nonneg_right h1 h5
  have h7 := OrderedRing.mul_le_mul_of_nonneg_left h1 h4
  have ha' := p_square a (by grind)
  have hb' := p_square b (by grind)
  have hc' := p_square (a+b) hab
  have he : p a*p b*(p a*p b)=(p a*p a)*(p b*p b) := by grind
  rw [ha',hb'] at he
  have h8 := le_trans h6 h7
  rw [he,hc'] at h8
  grind

-- Convexity, proved by the exact cleared secant difference (no calculus).
theorem r_chord (a t b : R) (ha : 0≤a) (hat : a≤t) (htb : t≤b) (hb : b≤1) :
    (b-a)*r t≤(b-t)*r a+(t-a)*r b := by
  have hda := dsqpos a (by grind)
  have hdt := dsqpos t (by grind)
  have hdb := dsqpos b hb
  have hden := OrderedRing.mul_pos (OrderedRing.mul_pos hda hdt) hdb
  have h1 := r_times a (by grind)
  have h2 := r_times t (by grind)
  have h3 := r_times b hb
  have hnon := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha (show 0≤b by grind)) (show 0≤t by grind)
  have hpoly : 0≤32*a*b*t-450*a-450*b-450*t+3375 := by grind
  have hprod := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (show 0≤t-a by grind) (show 0≤b-a by grind)) (show 0≤b-t by grind)) hpoly
  have he : (((b-t)*r a+(t-a)*r b)-(b-a)*r t)*((D a*D a)*(D t*D t)*(D b*D b)) =
    1920*(t-a)*(b-a)*(b-t)*(32*a*b*t-450*a-450*b-450*t+3375) := by
    unfold D at *
    grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  have hpos : 0≤1920*(t-a)*(b-a)*(b-t)*(32*a*b*t-450*a-450*b-450*t+3375) := by
    have hh := OrderedRing.mul_nonneg (show (0:R)≤1920 by grind) hprod
    grind
  grind

-- A uniform 3.9 threshold: y=1-2/M for M>=2.
theorem threshold (y : R) (hy : 0≤y) (hy1 : y≤1) : 10*(31-16*y)*(2+r y)≤624 := by
  have h := r_times y hy1
  have hden := dsqpos y hy1
  -- the cleared cubic 1280*y^3+16*y^2-720*y+225 is positive:
  -- 1280*(y-7/16)^2*(y+7/8)+16*y^2+15*y+85/8.
  have hsq : 0≤(16*y-7)*(16*y-7) := by
    by_cases hsg : 0≤16*y-7
    · exact OrderedRing.mul_nonneg hsg hsg
    · have hneg : 0≤-(16*y-7) := by grind
      have hn := OrderedRing.mul_nonneg hneg hneg
      grind
  have hpoly : 0≤(16*y-7)*(16*y-7)*(8*y+7) := OrderedRing.mul_nonneg hsq (by grind)
  have he : 8*(1280*y*y*y+16*y*y-720*y+225)=5*(16*y-7)*(16*y-7)*(8*y+7)+128*y*y+120*y+85 := by grind
  have hysq : 0≤y*y := OrderedRing.mul_nonneg hy hy
  have hnon : 0≤1280*y*y*y+16*y*y-720*y+225 := by grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  have hdif : 624*(D y*D y)-(10*(31-16*y)*(2+r y))*(D y*D y)=4*(1280*y*y*y+16*y*y-720*y+225) := by
    unfold D at *
    grind
  grind

-- Rescale the dimensionless radius to the global capacity parameter.
noncomputable def scale (M : R) : R := by classical exact if M≤2 then 2 else M
noncomputable def bound (M : R) : R := by classical exact if M≤2 then M else 2+r ((M-2)/M)
def rad (S t : R) : R := r (t/S)

theorem scale_spec (M : R) (hM : 0<M) : 0<scale M ∧ M≤scale M ∧ 2≤scale M := by
  unfold scale
  split <;> grind

theorem normalize (S t : R) (hS : 0<S) (ht : 0≤t) (htS : t≤S) :
    (t/S)*S=t ∧ 0≤t/S ∧ t/S≤1 := by
  have he : (t/S)*S=t := Field.div_mul_cancel (Preorder.ne_of_gt hS)
  have h0 : 0≤t/S := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hS).1
    grind
  have h1 : t/S≤1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hS).1
    grind
  exact ⟨he,h0,h1⟩

theorem rad_zero (S : R) : rad S 0=0 := by
  unfold rad
  rw [Field.div_eq_mul_inv,Semiring.zero_mul,r_zero]

theorem rad_nonneg (S t : R) (hS : 0<S) (ht : 0≤t) (htS : t≤S) : 0≤rad S t := by
  obtain ⟨_,h0,h1⟩ := normalize S t hS ht htS
  exact r_nonneg _ h0 h1

theorem rad_bounds (S t : R) (hS : 0<S) (hS2 : 2≤S) (ht : 0≤t) (htS : t≤S) :
    16*t≤15*S*rad S t ∧ rad S t≤t := by
  obtain ⟨he,h0,h1⟩ := normalize S t hS ht htS
  obtain ⟨hl,hu⟩ := r_bounds (t/S) h0 h1
  have hl' := OrderedRing.mul_le_mul_of_nonneg_right hl (Preorder.le_of_lt hS)
  have hu' := OrderedRing.mul_le_mul_of_nonneg_right hu (Preorder.le_of_lt hS)
  have hn := rad_nonneg S t hS ht htS
  have hh := OrderedRing.mul_le_mul_of_nonneg_right hS2 hn
  unfold rad at *
  grind

theorem rad_mono (S a b : R) (hS : 0<S) (ha : 0≤a) (hab : a≤b) (hb : b≤S) : rad S a≤rad S b := by
  obtain ⟨hae,ha0,ha1⟩ := normalize S a hS ha (by grind)
  obtain ⟨hbe,hb0,hb1⟩ := normalize S b hS (by grind) hb
  have h : a/S≤b/S := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hS).1
    grind
  exact r_mono _ _ ha0 h hb1

theorem rad_parallel (S a b : R) (hS : 0<S) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤S) :
    rad S a+rad S b+rad S a*rad S b≤rad S (a+b) := by
  obtain ⟨hae,ha0,ha1⟩ := normalize S a hS ha (by grind)
  obtain ⟨hbe,hb0,hb1⟩ := normalize S b hS hb (by grind)
  obtain ⟨hce,hc0,hc1⟩ := normalize S (a+b) hS (by grind) hab
  have he : (a+b)/S=a/S+b/S := by
    apply le_antisymm
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hS).1; grind
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hS).1; grind
  unfold rad
  rw [he]
  exact r_parallel _ _ ha0 hb0 (by rw [←he]; exact hc1)

-- Endpoint convexity and exact normalized capacity accounting.
theorem large_cap (M t d u : R) (hM : 2≤M) (ht : t≤M) (hd : 0≤d) (hdt : d≤t) (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) :
    u+rad M (t-d)≤t ∧ u+rad M (t-d)≤2+r ((M-2)/M) := by
  have hM0 : 0<M := by grind
  have hb := (rad_bounds M (t-d) hM0 hM (by grind) (by grind)).2
  constructor
  · grind
  · have hm := rad_mono M (t-d) (M-d) hM0 (by grind) (by grind) (by grind)
    by_cases h2 : 2≤d
    · have hmono := rad_mono M (M-d) (M-2) hM0 (by grind) (by grind) (by grind)
      unfold rad at *
      grind
    · let a := (M-2)/M
      let z := (M-d)/M
      obtain ⟨hae,ha0,ha1⟩ := normalize M (M-2) hM0 (by grind) (by grind)
      obtain ⟨hze,hz0,hz1⟩ := normalize M (M-d) hM0 (by grind) (by grind)
      have haz : a≤z := by
        apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hM0).1
        dsimp [a,z]; grind
      have hc := r_chord a z 1 ha0 haz hz1 (le_refl _)
      have hcm := OrderedRing.mul_le_mul_of_nonneg_right hc (Preorder.le_of_lt hM0)
      have hea : (1-a)*M=2 := by dsimp [a]; grind
      have hez : (1-z)*M=d := by dsimp [z]; grind
      have heza : (z-a)*M=2-d := by dsimp [a,z]; grind
      have he : 2*r z≤d*r a+(2-d)*r (1:R) := by
        have hleft : ((1-a)*r z)*M=2*r z := by grind
        have hright : ((1-z)*r a+(z-a)*r (1:R))*M=d*r a+(2-d)*r (1:R) := by grind
        rw [hleft,hright] at hcm
        exact hcm
      have hr1 := (r_bounds (1:R) (by grind) (le_refl _)).2
      have h0 := r_nonneg a ha0 ha1
      have hmul := OrderedRing.mul_le_mul_of_nonneg_right hr1 (show 0≤2-d by grind)
      have hmul2 := OrderedRing.mul_le_mul_of_nonneg_right (show d≤2 by grind) h0
      have hh : u+r z≤2+r a := by grind
      unfold rad at hm ⊢
      change u+r ((t-d)/M)≤2+r a
      change r ((t-d)/M)≤r z at hm
      grind

theorem bound_spec (M : R) (hM : 0<M) : 0<bound M ∧ bound M≤M ∧
    10*(32+15*scale M)*bound M≤624*M := by
  unfold bound scale
  by_cases hm : M≤2
  · simp [hm]; grind
  · simp [hm]
    have hM2 : 2≤M := by grind
    let a := (M-2)/M
    obtain ⟨hae,ha0,ha1⟩ := normalize M (M-2) hM (by grind) (by grind)
    have hn := r_nonneg a ha0 ha1
    have hb := (rad_bounds M (M-2) hM hM2 (by grind) (by grind)).2
    change rad M (M-2)≤M-2 at hb
    unfold rad at hb
    have ht := threshold a ha0 ha1
    have htm := OrderedRing.mul_le_mul_of_nonneg_right ht (Preorder.le_of_lt hM)
    have hax : (31-16*a)*M=15*M+32 := by dsimp [a]; grind
    have hex : (10*(31-16*a)*(2+r a))*M=10*(32+15*M)*(2+r a) := by grind
    rw [hex] at htm
    change 0<2+r a ∧ 2+r a≤M ∧ 10*(32+15*M)*(2+r a)≤624*M
    exact ⟨by grind,by grind,htm⟩

theorem total_bound (M t d u e : R) (hM : 0<M) (ht : t≤M) (hd : 0≤d) (hdt : d≤t) (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) (he : e≤rad (scale M) (t-d)) :
    u+e≤t ∧ u+e≤bound M := by
  unfold scale at he
  unfold bound
  by_cases hm : M≤2
  · simp [hm] at he ⊢
    have hb := (rad_bounds (2:R) (t-d) (by grind) (le_refl _) (by grind) (by grind)).2
    grind
  · simp [hm] at he ⊢
    have hb := large_cap M t d u (by grind) ht hd hdt hu hud hu2
    grind

theorem denominator_positive (M Q x y den : R) (hM : 0<M) (hQ : 39*M≤10*Q) (hx : x≤bound M) (hy : y≤bound M) (hd : Q-x-y≤den) : 0<den := by
  obtain ⟨hS,hMS,hS2⟩ := scale_spec M hM
  obtain ⟨hU,hUM,ht⟩ := bound_spec M hM
  have hSU := OrderedRing.mul_pos hS hU
  grind

theorem series_scalar (M Q lam x y den w : R) (hM : 0<M) (hQ : 39*M≤10*Q) (hlam : 0≤lam) (hlamM : lam≤M)
    (hx : 0≤x) (hy : 0≤y) (hxlam : x≤lam) (hxb : x≤bound M) (hyb : y≤bound M)
    (hden : Q-x-y≤den) (hw : 0≤w) (hmul : w*den=x*y) :
    0<den ∧ w≤rad (scale M) lam := by
  obtain ⟨hS,hMS,hS2⟩ := scale_spec M hM
  obtain ⟨hU,hUM,ht⟩ := bound_spec M hM
  have hSU := OrderedRing.mul_pos hS hU
  have hd : 15*scale M*bound M≤16*den := by grind
  have hd0 : 0<den := by grind
  constructor
  · exact hd0
  · have hp1 := OrderedRing.mul_le_mul_of_nonneg_right hd hw
    have hp2 := OrderedRing.mul_le_mul_of_nonneg_left hyb hx
    have hp3 := OrderedRing.mul_le_mul_of_nonneg_right hxlam (Preorder.le_of_lt hU)
    have hp4 : (15*scale M*w)*bound M≤(16*lam)*bound M := by grind
    have hc := (Field.IsOrdered.mul_le_mul_iff_of_pos_right hU).1 hp4
    have hr := (rad_bounds (scale M) lam hS hS2 hlam (le_trans hlamM hMS)).1
    have hcmp : w*(15*scale M)≤rad (scale M) lam*(15*scale M) := by grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0<15*scale M by grind)).1 hcmp

theorem root_denominator_positive (M Q x den : R) (hM : 0<M) (hQ : 39*M≤10*Q) (hx : x≤bound M) (hd : Q-x≤den) : 0<den := by
  obtain ⟨hU,hUM,_⟩ := bound_spec M hM
  grind

#print axioms r_bounds
#print axioms r_mono
#print axioms r_parallel
#print axioms r_chord
#print axioms threshold
#print axioms large_cap
#print axioms bound_spec
#print axioms series_scalar
end Scalar
end Weighted39Scalar5
