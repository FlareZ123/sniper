import Lean

/-!
Generic ordered-field verification of the full uniform scalar envelope
estimate in envelope-correction-agent34.md. The matrix-to-continuant
normalization and the complex analytic expansion remain paper proofs.
No numerical specializations or additional axioms are used here.
-/

namespace EnvelopeBounds34
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F]
  [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]

private theorem mul_box {a b A B : F}
    (ha : 0 ≤ a) (haA : a ≤ A) (hb : 0 ≤ b) (hbB : b ≤ B) :
    0 ≤ a*b ∧ a*b ≤ A*B := by
  have hA : 0 ≤ A := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right haA hb
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hbB hA
  constructor
  · exact OrderedRing.mul_nonneg ha hb
  · grind

private theorem sqr_box {a A : F} (ha : 0 ≤ a) (hA : a ≤ A) :
    0 ≤ a*a ∧ a*a ≤ A*A := mul_box ha hA ha hA

private theorem small_powers (x : F) (hx : 0 ≤ x) (h : x ≤ 1/5) :
    0 ≤ x*x ∧ x*x ≤ x/5 ∧ x*x ≤ 1/25 ∧
    0 ≤ x*x*x ∧ x*x*x ≤ x*x ∧
    0 ≤ x*x*x*x ∧ x*x*x*x ≤ x*x*x := by
  have h2 := mul_box hx h hx h
  have hx2 := OrderedRing.mul_le_mul_of_nonneg_right h hx
  have h3 := OrderedRing.mul_nonneg h2.1 hx
  have hx3 := OrderedRing.mul_le_mul_of_nonneg_left h h2.1
  have h4 := OrderedRing.mul_nonneg h3 hx
  have hx4 := OrderedRing.mul_le_mul_of_nonneg_left h h3
  grind

theorem error_coefficient_bound (x : F) (hx : 0 ≤ x) (h : x ≤ 1/5) :
    11/10+8*x*x ≤ (71/48)*(1-x*x) := by
  have hp := small_powers x hx h
  grind (splits := 20)

theorem decoding_interval_separation (x : F) (hx : 0 ≤ x) (h : x ≤ 1/5) :
    x*(1+x+x^2+x^3) < 1-x := by
  have h2 := mul_box hx h hx h
  have h3 := mul_box h2.1 h2.2 hx h
  have h4 := mul_box h3.1 h3.2 hx h
  grind

def remV (x s1 s2 s3 : F) : F :=
    (2*x^3-2*x^2)*s1^2 + (-2*x^3+2*x)*s1*s2 +
    (-2*x^4+2*x^3-2*x^2+2*x)*s1*s3 +
    (2*x^2-2*x)*s2^2 + (2*x^4-2*x^2)*s2*s3 +
    (-2*x^3+2*x^2-2*x+2)*s2

private theorem coefficient_boxes (x : F) (hx : 0 ≤ x) (h : x ≤ 1/5) :
    -(2*x^2) ≤ 2*x^3-2*x^2 ∧ 2*x^3-2*x^2 ≤ 2*x^2 ∧
    -(2*x) ≤ -2*x^3+2*x ∧ -2*x^3+2*x ≤ 2*x ∧
    -(2*x) ≤ -2*x^4+2*x^3-2*x^2+2*x ∧
      -2*x^4+2*x^3-2*x^2+2*x ≤ 2*x ∧
    -(2*x) ≤ 2*x^2-2*x ∧ 2*x^2-2*x ≤ 2*x ∧
    -(2*x^2) ≤ 2*x^4-2*x^2 ∧ 2*x^4-2*x^2 ≤ 2*x^2 ∧
    -(2:F) ≤ -2*x^3+2*x^2-2*x+2 ∧ -2*x^3+2*x^2-2*x+2 ≤ 2 := by
  have hp := small_powers x hx h
  grind (splits := 20)

private theorem signed_mul (a A b B : F)
    (hl : -A ≤ a) (hu : a ≤ A) (hA : 0 ≤ A)
    (hb : 0 ≤ b) (hbB : b ≤ B) : -A*B ≤ a*b ∧ a*b ≤ A*B := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hl hb
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hu hb
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hbB hA
  constructor <;> grind

private theorem remainder_box (x u : F) (hx : 0 ≤ x) (hxu : x ≤ 1/5)
    (hu : 0 ≤ u) (huu : u ≤ 1/5) :
    8*x^2*u^2+8*x^2*u^3+4*x^4*u^4+8*x^3*u^4+4*x^6*u^5+4*x*u^2
      ≤ 8*x*u^2 := by
  have h2 := mul_box hx hxu hx hxu
  have h3 := mul_box h2.1 h2.2 hx hxu
  have h4 := mul_box h3.1 h3.2 hx hxu
  have h5 := mul_box h4.1 h4.2 hx hxu
  have hu2 := mul_box hu huu hu huu
  have hu3 := mul_box hu2.1 hu2.2 hu huu
  have hxu1 := mul_box hx hxu hu huu
  have hm1 := mul_box h3.1 h3.2 hu2.1 hu2.2
  have hm2 := mul_box h2.1 h2.2 hu2.1 hu2.2
  have hm3 := mul_box h5.1 h5.2 hu3.1 hu3.2
  have hb : 4+8*x+8*x*u+4*x^3*u^2+8*x^2*u^2+4*x^5*u^3 ≤ (8:F) := by
    grind
  have hxu2 : 0 ≤ x*u^2 := by
    have := OrderedRing.mul_nonneg hx hu2.1
    grind
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hb hxu2
  grind

theorem remainder_bound (x u s1 s2 s3 : F)
    (hx : 0 ≤ x) (hxu : x ≤ 1/5) (hu : 0 ≤ u) (huu : u ≤ 1/5)
    (h10 : 0 ≤ s1) (h1 : s1 ≤ 2*u)
    (h20 : 0 ≤ s2) (h2 : s2 ≤ 2*x*u^2)
    (h30 : 0 ≤ s3) (h3 : s3 ≤ x^3*u^3) :
    -(8*x*u^2) ≤ remV x s1 s2 s3 ∧ remV x s1 s2 s3 ≤ 8*x*u^2 := by
  rcases coefficient_boxes x hx hxu with
    ⟨hl1,hh1,hl2,hh2,hl3,hh3,hl4,hh4,hl5,hh5,hl6,hh6⟩
  have hx2 := OrderedRing.mul_nonneg hx hx
  have p1 := sqr_box h10 h1
  have p2 := mul_box h10 h1 h20 h2
  have p3 := mul_box h10 h1 h30 h3
  have p4 := sqr_box h20 h2
  have p5 := mul_box h20 h2 h30 h3
  have t1 := signed_mul (2*x^3-2*x^2) (2*x^2) (s1*s1) ((2*u)*(2*u))
    hl1 hh1 (by grind) p1.1 p1.2
  have t2 := signed_mul (-2*x^3+2*x) (2*x) (s1*s2) ((2*u)*(2*x*u^2))
    hl2 hh2 (by grind) p2.1 p2.2
  have t3 := signed_mul (-2*x^4+2*x^3-2*x^2+2*x) (2*x) (s1*s3)
    ((2*u)*(x^3*u^3)) hl3 hh3 (by grind) p3.1 p3.2
  have t4 := signed_mul (2*x^2-2*x) (2*x) (s2*s2)
    ((2*x*u^2)*(2*x*u^2)) hl4 hh4 (by grind) p4.1 p4.2
  have t5 := signed_mul (2*x^4-2*x^2) (2*x^2) (s2*s3)
    ((2*x*u^2)*(x^3*u^3)) hl5 hh5 (by grind) p5.1 p5.2
  have t6 := signed_mul (-2*x^3+2*x^2-2*x+2) 2 s2 (2*x*u^2)
    hl6 hh6 (by grind) h20 h2
  have hb := remainder_box x u hx hxu hu huu
  unfold remV
  constructor <;> grind

theorem symmetric_boxes (x u v w : F)
    (hx : 0 ≤ x) (hxu : x ≤ 1/5) (hu : 0 ≤ u) (_hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u) :
    0 ≤ u+v+w ∧ u+v+w ≤ 2*u ∧
    0 ≤ u*v+u*w+v*w ∧ u*v+u*w+v*w ≤ 2*x*u^2 ∧
    0 ≤ u*v*w ∧ u*v*w ≤ x^3*u^3 := by
  have hp := small_powers x hx hxu
  have hxu0 := OrderedRing.mul_nonneg hx hu
  have hxu1 := OrderedRing.mul_le_mul_of_nonneg_right hxu hu
  have hx2 := OrderedRing.mul_le_mul_of_nonneg_right hp.2.1 hu
  have hvu : v ≤ u := by grind
  have hwsmall : w ≤ x*u/5 := by grind
  have huv := OrderedRing.mul_le_mul_of_nonneg_left hvx hu
  have huw := OrderedRing.mul_le_mul_of_nonneg_left hwsmall hu
  have hvw := mul_box hv hvu hw hwsmall
  have hprod := mul_box hv hvx hw hwx
  have hprod3 := OrderedRing.mul_le_mul_of_nonneg_left hprod.2 hu
  have huv0 := OrderedRing.mul_nonneg hu hv
  have huw0 := OrderedRing.mul_nonneg hu hw
  have huvw0 := OrderedRing.mul_nonneg huv0 hw
  have hxu20 := OrderedRing.mul_nonneg hxu0 hu
  grind

def moment (u v w : F) : F :=
  u^2+v^2+w^2-u^2*v^2-u^2*w^2-v^2*w^2

theorem moment_bound (x u v w : F)
    (hx : 0 ≤ x) (hxu : x ≤ 1/5) (hu : 0 ≤ u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u) :
    0 ≤ moment u v w ∧ moment u v w ≤ (11/10)*u^2 := by
  have hp := small_powers x hx hxu
  have hxu1 := OrderedRing.mul_le_mul_of_nonneg_right hxu hu
  have hx2 := OrderedRing.mul_le_mul_of_nonneg_right hp.2.1 hu
  have hvsmall : v ≤ u/5 := by grind
  have hwsmall : w ≤ u/25 := by grind
  have hu2 := sqr_box hu (show u ≤ (1/5:F) by grind)
  have hv2 := sqr_box hv hvsmall
  have hw2 := sqr_box hw hwsmall
  have hvone : v*v ≤ (1:F) := by grind
  have hwone : w*w ≤ (1:F) := by grind
  have huone : u*u ≤ (1:F) := by grind
  have p1 := OrderedRing.mul_le_mul_of_nonneg_left hvone hu2.1
  have p2 := OrderedRing.mul_le_mul_of_nonneg_left huone hw2.1
  have p3 := OrderedRing.mul_le_mul_of_nonneg_left hwone hv2.1
  have p10 := OrderedRing.mul_nonneg hu2.1 hv2.1
  have p20 := OrderedRing.mul_nonneg hu2.1 hw2.1
  have p30 := OrderedRing.mul_nonneg hv2.1 hw2.1
  unfold moment
  constructor <;> grind

theorem uniform_error (x u v w C : F)
    (hx : 0 ≤ x) (hxu : x ≤ 1/5) (hu : 0 ≤ u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u)
    (hC : 0 ≤ C) (hCx : C*x^3 ≤ 1) :
    -((71/48)*(1-x^2)*u^2) ≤
       x*(C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w)) ∧
       x*(C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w))
       ≤ (71/48)*(1-x^2)*u^2 := by
  rcases symmetric_boxes x u v w hx hxu hu hux hv hvx hw hwx with
    ⟨hs10,hs1,hs20,hs2,hs30,hs3⟩
  have hr := remainder_bound x u (u+v+w) (u*v+u*w+v*w) (u*v*w)
    hx hxu hu (by grind) hs10 hs1 hs20 hs2 hs30 hs3
  have hm := moment_bound x u v w hx hxu hu hux hv hvx hw hwx
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hx3 := OrderedRing.mul_nonneg hx2 hx
  have hC0 : 0 ≤ C*x^3 := by
    have := OrderedRing.mul_nonneg hC hx3
    grind
  have hcm := mul_box hC0 hCx hm.1 hm.2
  have hrl := OrderedRing.mul_le_mul_of_nonneg_left hr.1 hx
  have hru := OrderedRing.mul_le_mul_of_nonneg_left hr.2 hx
  have hu2 := OrderedRing.mul_nonneg hu hu
  have hc := error_coefficient_bound x hx hxu
  have hcu := OrderedRing.mul_le_mul_of_nonneg_right hc hu2
  constructor <;> grind

def normH (x C s1 s2 s3 : F) : F :=
  C*(1-2*x+x^2*(s1^2+2*s1*s3-s2^2-2*s2)+(-x^4+2*x^3)*s3^2) +
  remV x s1 s2 s3 + (2*x^2-2)*s1 +
  (-6*x^3+6*x^2)*s3^2+(6*x^3-6*x)*s3-6*x^2+6*x

def centeredGap (x C u v w : F) : F :=
  normH x C 0 0 (u*v*w) - normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w)
    - 2*(1-x^2)*(u+v+w)

omit [LE F] [LT F] [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F] in
theorem centered_gap_identity (x C u v w : F) :
    centeredGap x C u v w =
    -(C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w)) := by
  unfold centeredGap normH moment remV
  grind

theorem normalized_gap_bound (x u v w C : F)
    (hx : 0 < x) (hxu : x ≤ 1/5) (hu : 0 < u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u)
    (hC : 0 ≤ C) (hCx : C*x^3 ≤ 1) :
    -((71/96)*(u/x)) ≤ centeredGap x C u v w / (2*(1-x^2)*u) ∧
       centeredGap x C u v w / (2*(1-x^2)*u) ≤ (71/96)*(u/x) := by
  have hx0 : 0 ≤ x := by grind
  have hu0 : 0 ≤ u := by grind
  have he := uniform_error x u v w C hx0 hxu hu0 hux hv hvx hw hwx hC hCx
  have hid := centered_gap_identity x C u v w
  have hp := small_powers x hx0 hxu
  have hbase : 0 < 2*(1-x^2) := by grind
  have ht := OrderedRing.mul_pos hbase hu
  have hxi := Field.IsOrdered.inv_pos_iff.mpr hx
  have hti := Field.IsOrdered.inv_pos_iff.mpr ht
  have hi := OrderedRing.mul_pos hxi hti
  have hi0 : 0 ≤ x⁻¹*(2*(1-x^2)*u)⁻¹ := by grind
  have hl := OrderedRing.mul_le_mul_of_nonneg_right he.1 hi0
  have hh := OrderedRing.mul_le_mul_of_nonneg_right he.2 hi0
  have hxc := Field.mul_inv_cancel (show x ≠ 0 by grind)
  have htc := Field.mul_inv_cancel (show 2*(1-x^2)*u ≠ 0 by grind)
  have hscale : (71/48)*(1-x^2)*u^2 * (x⁻¹*(2*(1-x^2)*u)⁻¹) =
      (71/96)*u*x⁻¹ := by
    calc
      _ = ((71/96)*u*x⁻¹)*(2*(1-x^2)*u*(2*(1-x^2)*u)⁻¹) := by grind
      _ = _ := by rw [htc]; grind
  have hnegscale : -((71/48)*(1-x^2)*u^2) * (x⁻¹*(2*(1-x^2)*u)⁻¹) =
      -((71/96)*u*x⁻¹) := by
    calc
      _ = -((71/48)*(1-x^2)*u^2 * (x⁻¹*(2*(1-x^2)*u)⁻¹)) := by grind
      _ = _ := by rw [hscale]
  have hvalue : x*(C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w)) *
        (x⁻¹*(2*(1-x^2)*u)⁻¹) =
        -centeredGap x C u v w*(2*(1-x^2)*u)⁻¹ := by
    calc
      _ = (C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w)) *
        (2*(1-x^2)*u)⁻¹ * (x*x⁻¹) := by grind
      _ = _ := by rw [hxc, hid]; grind
  rw [hnegscale, hvalue] at hl
  rw [hvalue, hscale] at hh
  simp only [Field.div_eq_mul_inv]
  constructor <;> grind

theorem normalization_bounds (x C : F) (hx : 0 < x) (hxu : x ≤ 1/5)
    (hn : (C*x^3)*(1+x^2) =
      (1-x)^2*(x^6+2*x^5+2*x^3+2*x+1)) : 0 < C ∧ C*x^3 ≤ 1 := by
  have hx0 : 0 ≤ x := by grind
  have hp := small_powers x hx0 hxu
  have hx2 := OrderedRing.mul_pos hx hx
  have hx3 := OrderedRing.mul_pos hx2 hx
  have hx5 := OrderedRing.mul_nonneg hp.2.2.2.2.2.1 hx0
  have hx6 := OrderedRing.mul_nonneg hp.2.2.2.1 hp.2.2.2.1
  have hpoly : 0 < x^6+2*x^5+2*x^3+2*x+1 := by grind
  have hb : 0 < 1-x := by grind
  have hb2 := OrderedRing.mul_pos hb hb
  have hnum := OrderedRing.mul_pos hb2 hpoly
  have hden1 : 0 < 1+x^2 := by grind
  have hden := OrderedRing.mul_pos hx3 hden1
  have hCp : 0 < C := by
    by_cases h : 0 < C
    · exact h
    · have hC0 : C ≤ 0 := by grind
      have hden0 : 0 ≤ x^3*(1+x^2) := by grind
      have hprod := OrderedRing.mul_nonpos_of_nonpos_of_nonneg hC0 hden0
      grind
  have ht1 := OrderedRing.mul_nonneg hp.1 (show 0 ≤ 1-x by grind)
  have ht2 := OrderedRing.mul_nonneg hp.2.2.2.2.2.1 (show 0 ≤ 3-x^2 by grind)
  have hin : 0 ≤ 4*(1-x)+4*x^2*(1-x)+x^4*(3-x^2) := by grind
  have hout := OrderedRing.mul_nonneg hp.1 hin
  have hid : (1+x^2)-(1-x)^2*(x^6+2*x^5+2*x^3+2*x+1) =
    x^2*(4*(1-x)+4*x^2*(1-x)+x^4*(3-x^2)) := by grind
  have hle : (C*x^3)*(1+x^2) ≤ 1*(1+x^2) := by grind
  exact ⟨hCp, (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden1).mp hle⟩

theorem complete_normalized_gap_bound (x u v w C : F)
    (hx : 0 < x) (hxu : x ≤ 1/5) (hu : 0 < u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u)
    (hn : (C*x^3)*(1+x^2) =
      (1-x)^2*(x^6+2*x^5+2*x^3+2*x+1)) :
    -((71/96)*(u/x)) ≤ centeredGap x C u v w / (2*(1-x^2)*u) ∧
       centeredGap x C u v w / (2*(1-x^2)*u) ≤ (71/96)*(u/x) := by
  have hC := normalization_bounds x C hx hxu hn
  exact normalized_gap_bound x u v w C hx hxu hu hux hv hvx hw hwx (by grind) hC.2

private theorem lower_bound_transfer (x u b s A e : F)
    (he : A-2*b*s = -e)
    (herr : x*e ≤ (71/48)*b*u^2)
    (hsmall : (71/48)*b*u^2 ≤ (71/48)*b*(x*u))
    (hcenter : 2*x*b*u ≤ 2*x*b*s) :
    (25/48)*b*x*u ≤ x*A := by
  have hmul := congrArg (fun z : F => x*z) he
  grind

omit [LE F] [LT F] [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F] in
private theorem centering_identity (b u v w A : F) (hu : u ≠ 0)
    (ht : 2*b*u ≠ 0) :
    (A-2*b*(u+v+w))/(2*b*u) = A/(2*b*u)-(1+v/u+w/u) := by
  have huc := Field.mul_inv_cancel hu
  have htc := Field.mul_inv_cancel ht
  have hprod : 2*b*(u+v+w)*(2*b*u)⁻¹ = 1+v*u⁻¹+w*u⁻¹ := by
    calc
      _ = (1+v*u⁻¹+w*u⁻¹)*(2*b*u*(2*b*u)⁻¹) := by grind
      _ = _ := by rw [htc]; grind
  simp only [Field.div_eq_mul_inv]
  grind

theorem literal_arm_signature_bound (x u v w C : F)
    (hx : 0 < x) (hxu : x ≤ 1/5) (hu : 0 < u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u)
    (hn : (C*x^3)*(1+x^2) =
      (1-x)^2*(x^6+2*x^5+2*x^3+2*x+1)) :
    -((71/96)*(u/x)) ≤
      (normH x C 0 0 (u*v*w)-normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w)) /
        (2*(1-x^2)*u) - (1+v/u+w/u) ∧
      (normH x C 0 0 (u*v*w)-normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w)) /
        (2*(1-x^2)*u) - (1+v/u+w/u) ≤ (71/96)*(u/x) := by
  have hb := complete_normalized_gap_bound x u v w C hx hxu hu hux hv hvx hw hwx hn
  have hp := small_powers x (by grind) hxu
  have hbase : 0 < 2*(1-x^2) := by grind
  have hden := OrderedRing.mul_pos hbase hu
  have hid := centering_identity (1-x^2) u v w
    (normH x C 0 0 (u*v*w)-normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w))
    (by grind) (by grind)
  unfold centeredGap at hb
  rw [hid] at hb
  exact hb

theorem strict_normalized_envelope (x u v w C : F)
    (hx : 0 < x) (hxu : x ≤ 1/5) (hu : 0 < u) (hux : u ≤ x)
    (hv : 0 ≤ v) (hvx : v ≤ x*u) (hw : 0 ≤ w) (hwx : w ≤ x^2*u)
    (hn : (C*x^3)*(1+x^2) =
      (1-x)^2*(x^6+2*x^5+2*x^3+2*x+1)) :
    normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w) < normH x C 0 0 (u*v*w) := by
  have hx0 : 0 ≤ x := by grind
  have hu0 : 0 ≤ u := by grind
  have hC := normalization_bounds x C hx hxu hn
  have he := uniform_error x u v w C hx0 hxu hu0 hux hv hvx hw hwx (by grind) hC.2
  have hid := centered_gap_identity x C u v w
  have hp := small_powers x hx0 hxu
  have hbase : 0 < 1-x^2 := by grind
  have hxuPos := OrderedRing.mul_pos hx hu
  have huxu := OrderedRing.mul_le_mul_of_nonneg_right hux hu0
  have hfactor : 0 ≤ (71/48)*(1-x^2) := by grind
  have hterm := OrderedRing.mul_le_mul_of_nonneg_left huxu hfactor
  have hcenter := OrderedRing.mul_pos hx hbase
  have hcenter0 : 0 ≤ 2*x*(1-x^2) := by grind
  have hscenter := OrderedRing.mul_le_mul_of_nonneg_left
    (show u ≤ u+v+w by grind) hcenter0
  have hlower : (25/48)*(1-x^2)*x*u ≤
      x*(normH x C 0 0 (u*v*w) - normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w)) := by
    unfold centeredGap at hid
    exact lower_bound_transfer x u (1-x^2) (u+v+w)
      (normH x C 0 0 (u*v*w) - normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w))
      (C*x^2*moment u v w+remV x (u+v+w) (u*v+u*w+v*w) (u*v*w))
      hid he.2 (by grind) hscenter
  have hpref : 0 < (25/48)*(1-x^2) := by grind
  have hpositive := OrderedRing.mul_pos hpref hxuPos
  by_cases ht : normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w) < normH x C 0 0 (u*v*w)
  · exact ht
  · have hdiff : normH x C 0 0 (u*v*w) - normH x C (u+v+w) (u*v+u*w+v*w) (u*v*w) ≤ 0 := by grind
    have hnonpos := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx0 hdiff
    grind

#print axioms error_coefficient_bound
#print axioms decoding_interval_separation
#print axioms coefficient_boxes
#print axioms remainder_bound
#print axioms symmetric_boxes
#print axioms moment_bound
#print axioms uniform_error
#print axioms centered_gap_identity
#print axioms normalized_gap_bound
#print axioms normalization_bounds
#print axioms complete_normalized_gap_bound
#print axioms strict_normalized_envelope
#print axioms literal_arm_signature_bound
end EnvelopeBounds34
