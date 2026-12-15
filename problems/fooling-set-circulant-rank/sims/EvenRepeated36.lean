import RepeatedPrime36

namespace EvenRepeated36
open RepeatedPrime36

def twiceTarget (E r : Int) : Int := min (2*E+r-1) (E+2*r-1)

-- A top mixed block rules out a low-rank odd repeated factor.
theorem odd_top_bound (E phi r : Int) (hE : 9 ≤ E) (hp : 2*E ≤ 3*phi)
    (hr : 5 ≤ r) : twiceTarget E r ≤ phi*(r-1) := by
  by_cases h : E ≤ r
  · have h1 := Int.mul_le_mul_of_nonneg_left (show E-1 ≤ r-1 by omega) (show 0 ≤ phi-1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right (show 5 ≤ phi-1 by omega) (show 0 ≤ E-1 by omega)
    have he : phi*(r-1)-(2*E+r-1)=(phi-1)*(r-1)-2*E := by grind
    exact Int.le_trans (Int.min_le_left _ _) (by omega)
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 4 ≤ r-1 by omega) (show 0 ≤ phi-2 by omega)
    have he : phi*(r-1)-(E+2*r-1)=(phi-2)*(r-1)-E-1 := by grind
    exact Int.le_trans (Int.min_le_right _ _) (by omega)

theorem odd_top_r3 (E phi : Int) (hE : 25 ≤ E) (hp : 4*E ≤ 5*phi) :
    twiceTarget E 3 ≤ 2*phi := by
  exact Int.le_trans (Int.min_le_right _ _) (by omega)

theorem odd_high_double (E H phi r : Int) (hH : 3 ≤ H) (hp : 2*H ≤ 3*phi)
    (hr : 5 ≤ r) : 2*E+r-1 ≤ 2*(E-H)+r+1+(phi-1)*(r-1) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 4 ≤ r-1 by omega) (show 0 ≤ phi-1 by omega)
  omega

theorem odd_high_single (E H phi r : Int) (hp : H+1 ≤ 2*phi)
    (hphi : 1 ≤ phi) (hr : 3 ≤ r) : E+2*r-1 ≤ E-H+2*r+(phi-1)*(r-1) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 2 ≤ r-1 by omega) (show 0 ≤ phi-1 by omega)
  omega

theorem odd_high_r3 (E H : Int) (hH : 1 ≤ H) (hE : 5*H ≤ E) :
    twiceTarget E 3 ≤ 2*(E-H)+4 := by
  exact Int.le_trans (Int.min_le_right _ _) (by omega)

-- Largest common 2-primary order. The parity of the primitive indices
-- forces another Q/R block below D; its cost leaves at most one deficit.
theorem even_common_bound (E D phi q r : Int) (hD : D=2*phi) (hp : 1 ≤ phi)
    (hr : q+2 ≤ r) : E*q+r-2 ≤ q*(E-D)+phi*(q+r-2)+(q-1)+1 := by
  have h := Int.mul_nonneg (show 0 ≤ phi-1 by omega) (show 0 ≤ r-q-2 by omega)
  have he : q*(E-D)+phi*(q+r-2)+(q-1)+1-(E*q+r-2)=(phi-1)*(r-q-2) := by grind
  omega

theorem even_middle_surplus (H D phi q r : Int) (hH : H=2*phi) (hp : 0 ≤ phi)
    (hr : q+2 ≤ r) : H-D+D ≤ (r-q)*phi := by
  have h := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) hp
  omega

theorem even_high_surplus (E H D q r : Int) (hE : 2*H ≤ E) (hH : 0 ≤ H)
    (hr : q+2 ≤ r) : H-D+(H+D) ≤ (r-q)*(E-H) := by
  have h := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) (show 0 ≤ E-H by omega)
  omega

theorem even_noqr_tight (E D phi q r high low pure rank : Int)
    (hD : D=2*phi) (hp : 1 ≤ phi) (hr : q+2 ≤ r)
    (hh : q*(E-D) ≤ high) (hl : q-1 ≤ low) (hpu : 1 ≤ pure)
    (hbudget : high+phi*(q+r-2)+low+pure ≤ rank)
    (hsmall : rank < target E q r) :
    rank=E*q+r-2 ∧ target E q r=E*q+r-1 ∧ high=q*(E-D) ∧ low=q-1 ∧ pure=1 := by
  have h := even_common_bound E D phi q r hD hp hr
  have ht : target E q r ≤ E*q+r-1 := Int.min_le_right _ _
  omega

-- Mixed top plus QR with q>=5. In the only near-bound regime, the
-- pure-top convolution coverage supplies the final two modes.
theorem even_large_q (E phi q r : Int) (hE : 4 ≤ E) (hp : E=2*phi)
    (hq : 5 ≤ q) (hqodd : q % 2 = 1) (hneq : E ≠ r) :
    target E q r ≤ (q-1)*(phi+r-1)+2 := by
  by_cases h : E < r
  · have h1 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ phi by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ q-2 by omega) (show 0 ≤ r-E-1 by omega)
    have he : (q-1)*(phi+r-1)-(E*q+r-1)=(q-5)*phi+(q-2)*(r-E-1) := by grind
    exact Int.le_trans (Int.min_le_right _ _) (by omega)
  · have he : (q-1)*(phi+r-1)-(E+q*r-1)=(q-5)*phi-q+3+(E-r-1) := by grind
    by_cases h5 : q=5
    · rw [h5] at he ⊢
      exact Int.le_trans (Int.min_le_left _ _) (by omega)
    · have hq7 : 7 ≤ q := by omega
      have hm := Int.mul_le_mul_of_nonneg_left (show 2 ≤ phi by omega) (show 0 ≤ q-5 by omega)
      exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem even_top_qr (phi q r : Int) (hp : 2 ≤ phi) (hq : 3 ≤ q) (hr : 5 ≤ r) :
    (q-1)*(phi+r-1)+2 ≤ phi*(q-1)*(r-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ phi-2 by omega) (show 0 ≤ r-2 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show 2 ≤ (phi-2)*(r-2)+(r-3) by omega) (show 0 ≤ q-1 by omega)
  have he : phi*(q-1)*(r-1)-(q-1)*(phi+r-1)=(q-1)*((phi-2)*(r-2)+(r-3)) := by grind
  omega

theorem even_top_r_extra (phi q r : Int) (hp : 2 ≤ phi) (hr : q+2 ≤ r) :
    (q-1)*(phi+r-1)+2 ≤ phi*(r-1)+(q-1)*(r-1) := by
  have h := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) (show 0 ≤ phi by omega)
  have he : phi*(r-1)+(q-1)*(r-1)-(q-1)*(phi+r-1)=(r-q)*phi := by grind
  omega

theorem even_q3_top_r (E phi r : Int) (hE : 4 ≤ E) (hp : E=2*phi)
    (hr : 5 ≤ r) (hro : r % 2 = 1) (_hne : E ≠ r) :
    target E 3 r ≤ (phi+2)*(r-1) := by
  by_cases h : E < r
  · have he : (phi+2)*(r-1)-(3*E+r-1)=(phi+1)*(r-1)-3*E := by grind
    by_cases h5 : r=5
    · have he4 : E=4 := by omega
      have hp2 : phi=2 := by omega
      rw [h5,he4,hp2]
      decide
    · have hr7 : 7 ≤ r := by omega
      have hm := Int.mul_le_mul_of_nonneg_left (show 6 ≤ r-1 by omega) (show 0 ≤ phi+1 by omega)
      exact Int.le_trans (Int.min_le_right _ _) (by omega)
  · have hm := Int.mul_le_mul_of_nonneg_left (show 4 ≤ r-1 by omega) (show 0 ≤ phi-1 by omega)
    have he : (phi+2)*(r-1)-(E+3*r-1)=(phi-1)*(r-1)-E-2 := by grind
    exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem even_q3_extra (E r : Int) : target E 3 r ≤ E+3*(r-1)+2 := by
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem even_q3_deficit (E r rank : Int) (hne : E ≠ r)
    (hb : 2*E+2*r-3 ≤ rank) (hsmall : rank < target E 3 r) :
    rank=2*E+2*r-3 ∧ (E=r+1 ∨ r=E+1) := by
  have hl : target E 3 r ≤ E+3*r-1 := Int.min_le_left _ _
  have hr : target E 3 r ≤ E*3+r-1 := Int.min_le_right _ _
  omega

-- Non-even offset rigidity on each self-inverse coset.
theorem coset_offset {Z : Type} (z0 : Z) (nz : Z → Z)
    (hz0 : nz z0=z0) (hnz : ∀ z, nz (nz z)=z)
    (a c : Rat) (b : Z → Rat) (hneq : ∃ z, b z ≠ b (nz z))
    (h : ∀ z, (a+b z)*(c+b (nz z))=0) : a=c ∧ a= -b z0 := by
  obtain ⟨z,hz⟩ := hneq
  have h1 := h z
  have h2 := h (nz z)
  rw [hnz z] at h2
  have hac : a=c := by grind
  have h3 := h z0
  rw [hz0,←hac] at h3
  exact ⟨hac,by grind⟩

theorem coset_mean (alpha mu m : Rat) (ha : 0 < alpha) (hupper : alpha < 2*mu)
    (hm : m=alpha-mu) : ¬ (mu=m ∨ mu= -m) := by grind

-- The zero-origin parity slice has variation along at most one axis.
theorem one_axis {Y Z : Type} (y0 : Y) (z0 : Z) (ny : Y → Y) (nz : Z → Z)
    (hny : ny y0=y0) (hnz : nz z0=z0)
    (hnz2 : ∀ z, nz (nz z)=z) (g : Y → Rat) (h : Z → Rat)
    (hg : g y0=0) (hh : h z0=0)
    (hp : ∀ y z, (g y+h z)*(g (ny y)+h (nz z))=0) :
    (∀ y, g y=0) ∨ (∀ z, h z=0) := by
  by_cases he : ∀ y, g y=0
  · exact Or.inl he
  · right
    obtain ⟨y,hy⟩ : ∃ y, g y≠0 := by grind
    intro z
    have h1 := hp y z0
    rw [hnz,hh] at h1
    have hy' : g (ny y)=0 := by grind
    have h2 := hp y0 (nz z)
    rw [hny,hg,hnz2 z] at h2
    by_cases hz : h z=0
    · exact hz
    · have hz' : h (nz z)=0 := by grind
      have h3 := hp y (nz z)
      rw [hy',hz',hnz2 z] at h3
      grind

-- A nonconstant b can take at most two values if each value is one of
-- the roots of this product with nonzero leading factors. The exact
-- skew-selector pair at the origin then excludes the affine relation.
theorem two_value_obstruction {Z : Type} (z0 z : Z) (nz : Z → Z)
    (k A a : Rat) (b0 b : Z → Rat) (hk : k≠0)
    (hz0 : nz z0=z0) (hrev : nz (nz z)=z)
    (hprod : ∀ w, (a+b w)*(k*(a-b w)+A)=0)
    (hrel : ∀ w, b0 w= -b w+k*b (nz w))
    (heq : b0 z=b0 z0) (hne : b0 (nz z)≠b0 z0) : False := by
  have h0 := hrel z0
  rw [hz0] at h0
  have h1 := hrel z
  have h2 := hrel (nz z)
  rw [hrev] at h2
  have hd : b z≠b (nz z) := by grind
  have h3 := hprod z0
  have h4 := hprod z
  have h5 := hprod (nz z)
  have hor : b z=b z0 ∨ b (nz z)=b z0 := by
    rcases Rat.mul_eq_zero.mp h3 with hu | hu <;>
      rcases Rat.mul_eq_zero.mp h4 with hv | hv <;>
      rcases Rat.mul_eq_zero.mp h5 with hw | hw <;> grind
  rcases hor with hh | hh <;> grind

-- The actual cross-slice hypothesis plus finite zero z-means derives
-- the two-value obstruction; no averaging oracle is assumed.
theorem strict_three_cross {X Z : Type} (x0 : X) (z0 z : Z)
    (nx : X → X) (nz : Z → Z) (hnx : ∀ x, nx (nx x)=x)
    (hnz : ∀ w, nz (nz w)=w) (hz0 : nz z0=z0)
    (a1 a2 : X → Rat) (b0 b1 b2 : Z → Rat)
    (zs : List Z) (hz : 0 < zs.length) (hpz : (zs.map nz).Perm zs)
    (ha1 : ∃ x x', a1 x≠a1 x') (ha2 : ∃ x x', a2 x≠a2 x')
    (hb1 : ∃ w w', b1 w≠b1 w')
    (hb1m : avg zs b1=0) (hb2m : avg zs b2=0)
    (hbs : ∀ w, b0 w+b1 w+b2 w=0)
    (hcross : ∀ x w, (a1 x+b1 w)*(a2 (nx x)+b2 (nz w))=0)
    (heq : b0 z=b0 z0) (hne : b0 (nz z)≠b0 z0) : False := by
  have hc : ∃ x x', a2 (nx x)≠a2 (nx x') := by
    obtain ⟨u,v,h⟩ := ha2
    exact ⟨nx u,nx v,by simpa only [hnx] using h⟩
  obtain ⟨k,A,B,hk,hC,hD⟩ := cross_affine a1 (fun x => a2 (nx x)) b1
    (fun w => b2 (nz w)) x0 z0 ha1 hc hb1 hcross
  have eD : (fun w => b2 (nz w))=(fun w => -k*b1 w+B) := funext hD
  have hm := avg_rev zs nz hpz b2
  rw [eD,avg_affine _ hz,hb1m,hb2m] at hm
  have hB : B=0 := by grind
  have hrel : ∀ w, b0 w= -b1 w+k*b1 (nz w) := by
    intro w
    have hd := hD (nz w)
    change b2 (nz (nz w)) = -k*b1 (nz w)+B at hd
    rw [hnz w,hB] at hd
    have hh := hbs w
    grind
  have hp : ∀ w, (a1 x0+b1 w)*(k*(a1 x0-b1 w)+A)=0 := by
    intro w
    have hh := hcross x0 w
    have hc' := hC x0
    have hd' := hD w
    change a2 (nx x0)=k*a1 x0+A at hc'
    change b2 (nz w)= -k*b1 w+B at hd'
    rw [hc',hd',hB] at hh
    grind
  exact two_value_obstruction z0 z nz k A (a1 x0) b0 b1 hk hz0 (hnz z) hp hrel heq hne

#print axioms odd_top_bound
#print axioms odd_top_r3
#print axioms odd_high_double
#print axioms odd_high_single
#print axioms odd_high_r3
#print axioms even_common_bound
#print axioms even_middle_surplus
#print axioms even_high_surplus
#print axioms even_noqr_tight
#print axioms even_large_q
#print axioms even_top_qr
#print axioms even_top_r_extra
#print axioms even_q3_top_r
#print axioms even_q3_extra
#print axioms even_q3_deficit
#print axioms coset_offset
#print axioms coset_mean
#print axioms one_axis
#print axioms two_value_obstruction
#print axioms strict_three_cross

end EvenRepeated36
