import Std

set_option maxHeartbeats 1500000

namespace SeriesParallelBlend86

def B (s x y : Rat) : Rat := min ((1-s)*x+s*y) ((1-s)*y+s*x)

theorem sub_nn {a b : Rat} (h : a ≤ b) : 0 ≤ b-a := (Rat.le_iff_sub_nonneg a b).mp h

theorem prod_le {a b x y : Rat} (ha : 0 ≤ a) (hy : 0 ≤ y)
    (hax : a ≤ x) (hby : b ≤ y) : a*b ≤ x*y :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hby ha) (Rat.mul_le_mul_of_nonneg_right hax hy)

theorem B_le_left (s x y : Rat) : B s x y ≤ (1-s)*x+s*y := by
  unfold B
  rw [Rat.min_def]
  split <;> grind

theorem B_le_right (s x y : Rat) : B s x y ≤ (1-s)*y+s*x := by
  unfold B
  rw [Rat.min_def]
  split <;> grind

theorem le_B {s x y a : Rat} (hl : a ≤ (1-s)*x+s*y) (hr : a ≤ (1-s)*y+s*x) : a ≤ B s x y := by
  unfold B
  rw [Rat.min_def]
  split <;> assumption

theorem B_comm (s x y : Rat) : B s x y = B s y x := by
  unfold B
  rw [Rat.min_def, Rat.min_def]
  split <;> split <;> grind

theorem B_eq_left {s x y : Rat} (hs : 2*s ≤ 1) (hxy : x ≤ y) : B s x y = (1-s)*x+s*y := by
  have h := Rat.mul_nonneg (sub_nn hs) (sub_nn hxy)
  unfold B
  rw [Rat.min_def]
  split <;> grind

theorem B_ge {s x y a : Rat} (hs : 0 ≤ s) (h1 : s ≤ 1) (hx : a ≤ x) (hy : a ≤ y) : a ≤ B s x y := by
  have h := Rat.mul_nonneg (sub_nn h1) (sub_nn hx)
  have i := Rat.mul_nonneg hs (sub_nn hy)
  have j := Rat.mul_nonneg (sub_nn h1) (sub_nn hy)
  have k := Rat.mul_nonneg hs (sub_nn hx)
  apply le_B <;> grind

/-- Parallel composition: same order of the terminal degrees. -/
theorem parallel_same {s x y z w : Rat} (hs : 0 ≤ s) (h1 : 2*s ≤ 1)
    (hx : 0 ≤ x) (hz : 0 ≤ z) (hxy : x ≤ y) (hzw : z ≤ w) :
    B s x y * B s z w ≤ B s (x*z) (y*w) := by
  have h1' : s ≤ 1 := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hs (sub_nn h1')) (Rat.mul_nonneg (sub_nn hxy) (sub_nn hzw))
  have hp2 := prod_le hx (show 0 ≤ w by grind) hxy hzw
  rw [B_eq_left h1 hxy, B_eq_left h1 hzw, B_eq_left h1 hp2]
  grind

/-- Parallel composition: opposite order of the terminal degrees. The
    imbalance cap s^2*E <= (1-s)^2 suffices; no stronger hypothesis needed. -/
theorem parallel_opposite {s E x y z w : Rat} (hs : 0 ≤ s) (h1 : 2*s ≤ 1)
    (hx : 1 ≤ x) (hw : 1 ≤ w) (hxy : x ≤ y) (hwz : w ≤ z)
    (hyE : y ≤ E) (hzE : z ≤ E) (hcap : s*s*E ≤ (1-s)*(1-s)) :
    B s x y * B s z w ≤ B s (x*z) (y*w) := by
  have h1' : s ≤ 1 := by grind
  have hs2 := Rat.mul_nonneg hs hs
  have hns2 := Rat.mul_nonneg (sub_nn h1') (sub_nn h1')
  have hY := Rat.mul_le_mul_of_nonneg_left hyE hs2
  have hZ := Rat.mul_le_mul_of_nonneg_left hzE hs2
  have hX := Rat.mul_le_mul_of_nonneg_left hx hns2
  have hW := Rat.mul_le_mul_of_nonneg_left hw hns2
  have hleft := Rat.mul_nonneg (sub_nn hwz) (show 0 ≤ (1-s)*(1-s)*x - s*s*y by grind)
  have hright := Rat.mul_nonneg (sub_nn hxy) (show 0 ≤ (1-s)*(1-s)*w - s*s*z by grind)
  rw [B_eq_left h1 hxy, B_comm s z w, B_eq_left h1 hwz]
  apply le_B <;> grind

theorem parallel {s E x y z w : Rat} (hs : 0 ≤ s) (h1 : 2*s ≤ 1)
    (hx : 1 ≤ x) (hy : 1 ≤ y) (hz : 1 ≤ z) (hw : 1 ≤ w)
    (hxE : x ≤ E) (hyE : y ≤ E) (hzE : z ≤ E) (hwE : w ≤ E)
    (hcap : s*s*E ≤ (1-s)*(1-s)) :
    B s x y * B s z w ≤ B s (x*z) (y*w) := by
  rcases Rat.le_total (a:=x) (b:=y) with hxy | hyx
  · rcases Rat.le_total (a:=z) (b:=w) with hzw | hwz
    · exact parallel_same hs h1 (by grind) (by grind) hxy hzw
    · exact parallel_opposite hs h1 hx hw hxy hwz hyE hzE hcap
  · rcases Rat.le_total (a:=z) (b:=w) with hzw | hwz
    · rw [B_comm s x y, B_comm s z w, B_comm s (x*z) (y*w)]
      exact parallel_opposite hs h1 hy hz hyx hzw hxE hwE hcap
    · rw [B_comm s x y, B_comm s z w, B_comm s (x*z) (y*w)]
      exact parallel_same hs h1 (by grind) (by grind) hyx hwz

/-- For nonadjacent pairs m <= B-1; adjacent terminal pairs have m=1.
    If sE<=1, either type satisfies m<=both terminal exponentials. -/
theorem modulus_bounds {s E x y m : Rat} (hs : 0 ≤ s) (hx : 1 ≤ x) (hy : 1 ≤ y)
    (hxE : x ≤ E) (hyE : y ≤ E) (hcap : s*E ≤ 1)
    (hm : m = 1 ∨ m ≤ B s x y - 1) : m ≤ x ∧ m ≤ y := by
  rcases hm with he | hb
  · grind
  · have hleft := B_le_left s x y
    have hright := B_le_right s x y
    have hy' := Rat.mul_le_mul_of_nonneg_left hyE hs
    have hx' := Rat.mul_le_mul_of_nonneg_left hxE hs
    have hxs := Rat.mul_nonneg hs (show 0 ≤ x by grind)
    have hys := Rat.mul_nonneg hs (show 0 ≤ y by grind)
    exact ⟨by grind, by grind⟩

/-- If the outer-terminal exponential x is small enough, the modulus is <=1. -/
theorem modulus_small {s E x y m : Rat} (hs : 0 ≤ s) (hx : 0 ≤ x)
    (hyE : y ≤ E) (hsmall : x+s*E ≤ 2)
    (hm : m = 1 ∨ m ≤ B s x y - 1) : m ≤ 1 := by
  rcases hm with he | hb
  · grind
  · have hleft := B_le_left s x y
    have hy' := Rat.mul_le_mul_of_nonneg_left hyE hs
    have hxs := Rat.mul_nonneg hs hx
    grind

/-- An elementary affine comparison used in the intermediate and large ranges.
    qV=(q-2)*x+2*w-q, and the difference is increasing in x. -/
theorem affine_compare {Q R x w V h : Rat}
    (hx : R ≤ x) (hR : (Q-2)*R = Q-1)
    (hV : Q*V = (Q-2)*x+2*w-Q)
    (hcoef : w ≤ h*(Q-2)) (hbase : R*w ≤ h*(2*w-1)) :
    x*w ≤ h*(Q*V) := by
  have hp := Rat.mul_nonneg (sub_nn hx) (sub_nn hcoef)
  have hdiff : h*(Q*V)-x*w = (x-R)*(h*(Q-2)-w)+(h*(2*w-1)-R*w) := by grind
  grind

/-- Explicit finite criterion: Q>=100, E<=Q/3, R=(Q-1)/(Q-2), s=2/Q.
    This proves the literal series modulus inequality over all rational
    inputs, not a discretization or a finite numerical check. -/
theorem series_oriented {Q R s E x y z w m n : Rat}
    (hQ : 100 ≤ Q) (hR : (Q-2)*R = Q-1) (hRlo : 1 ≤ R)
    (hRhi : R ≤ 51/50) (hs : 0 ≤ s) (hs1 : 2*s ≤ 1) (hsQ : s*Q=2)
    (hE : 3*E ≤ Q)
    (hx : R ≤ x) (hy : R ≤ y) (hz : R ≤ z) (hw : R ≤ w)
    (hxE : x ≤ E) (hyE : y ≤ E) (hzE : z ≤ E) (hwE : w ≤ E)
    (hyz : y*z ≤ E) (hxw : x ≤ w)
    (hm0 : 0 ≤ m) (hn0 : 0 ≤ n)
    (hm : m = 1 ∨ m ≤ B s x y - 1) (hn : n = 1 ∨ n ≤ B s z w - 1) :
    0 < Q-m-n ∧ m*n ≤ (B s x w-1)*(Q-m-n) := by
  have hX : 1 ≤ x := Rat.le_trans hRlo hx
  have hY : 1 ≤ y := Rat.le_trans hRlo hy
  have hZ : 1 ≤ z := Rat.le_trans hRlo hz
  have hW : 1 ≤ w := Rat.le_trans hRlo hw
  have hsE := Rat.mul_le_mul_of_nonneg_left hE hs
  have hcap : s*E ≤ 2/3 := by grind
  have hcap1 : s*E ≤ 1 := by grind
  obtain ⟨hmx,hmy⟩ := modulus_bounds hs hX hY hxE hyE hcap1 hm
  obtain ⟨hnz,hnw⟩ := modulus_bounds hs hZ hW hzE hwE hcap1 hn
  have hsum : y+z ≤ E+1 := by
    have hp := Rat.mul_nonneg (sub_nn hY) (sub_nn hZ)
    grind
  have hd : 13/20*Q ≤ Q-m-n := by grind
  have hp : 0 < Q-m-n := by grind
  let V := B s x w-1
  have hV : V = (1-s)*x+s*w-1 := by simp [V, B_eq_left hs1 hxw]
  have hQv : Q*V = (Q-2)*x+2*w-Q := by grind
  have hVlo := B_ge hs (show s ≤ 1 by grind) hx hw
  have hV0 : 0 ≤ V := by unfold V; grind
  refine ⟨hp, ?_⟩
  change m*n ≤ V*(Q-m-n)
  by_cases hsmall : w ≤ 4/3
  · have hm1 := modulus_small hs (show 0 ≤ x by grind) hyE (show x+s*E ≤ 2 by grind) hm
    have hn' : n=1 ∨ n ≤ B s w z-1 := by rwa [B_comm s w z]
    have hn1 := modulus_small hs (show 0 ≤ w by grind) hzE (show w+s*E ≤ 2 by grind) hn'
    have hmn := prod_le hm0 (show (0:Rat) ≤ 1 by decide) hm1 hn1
    have hVD := Rat.mul_le_mul_of_nonneg_left (show Q-2 ≤ Q-m-n by grind) hV0
    have hVR := Rat.mul_le_mul_of_nonneg_right (show R-1 ≤ V by unfold V; grind) (show 0 ≤ Q-2 by grind)
    grind
  · have hmn := prod_le hm0 (show 0 ≤ w by grind) hmx hnw
    by_cases hmid : w ≤ 3
    · have hD : 47/50*Q ≤ Q-m-n := by grind
      have hw0 : 0 ≤ w := by grind
      have hRprod := Rat.mul_le_mul_of_nonneg_right hRhi hw0
      have hb1 := Rat.mul_le_mul_of_nonneg_left (show 5/4*w ≤ 2*w-1 by grind) (show (0:Rat) ≤ 47/50 by grind)
      have hb2 := Rat.mul_le_mul_of_nonneg_right (show (51/50:Rat) ≤ (47/50)*(5/4) by grind) hw0
      have ha := affine_compare hx hR hQv (show w ≤ (47/50)*(Q-2) by grind) (show R*w ≤ (47/50)*(2*w-1) by grind)
      have hh := Rat.mul_le_mul_of_nonneg_left hD hV0
      grind
    · have hw0 : 0 ≤ w := by grind
      have hRprod := Rat.mul_le_mul_of_nonneg_right hRhi hw0
      have hb1 := Rat.mul_le_mul_of_nonneg_left (show 5/3*w ≤ 2*w-1 by grind) (show (0:Rat) ≤ 13/20 by grind)
      have hb2 := Rat.mul_le_mul_of_nonneg_right (show (51/50:Rat) ≤ (13/20)*(5/3) by grind) hw0
      have ha := affine_compare hx hR hQv (show w ≤ (13/20)*(Q-2) by grind) (show R*w ≤ (13/20)*(2*w-1) by grind)
      have hh := Rat.mul_le_mul_of_nonneg_left hd hV0
      grind

/-- Unoriented series composition. -/
theorem series {Q R s E x y z w m n : Rat}
    (hQ : 100 ≤ Q) (hR : (Q-2)*R = Q-1) (hRlo : 1 ≤ R)
    (hRhi : R ≤ 51/50) (hs : 0 ≤ s) (hs1 : 2*s ≤ 1) (hsQ : s*Q=2)
    (hE : 3*E ≤ Q)
    (hx : R ≤ x) (hy : R ≤ y) (hz : R ≤ z) (hw : R ≤ w)
    (hxE : x ≤ E) (hyE : y ≤ E) (hzE : z ≤ E) (hwE : w ≤ E)
    (hyz : y*z ≤ E)
    (hm0 : 0 ≤ m) (hn0 : 0 ≤ n)
    (hm : m = 1 ∨ m ≤ B s x y - 1) (hn : n = 1 ∨ n ≤ B s z w - 1) :
    0 < Q-m-n ∧ m*n/(Q-m-n) ≤ B s x w-1 := by
  have h : 0 < Q-m-n ∧ m*n ≤ (B s x w-1)*(Q-m-n) := by
    rcases Rat.le_total (a:=x) (b:=w) with hxw | hwx
    · exact series_oriented hQ hR hRlo hRhi hs hs1 hsQ hE hx hy hz hw hxE hyE hzE hwE hyz hxw hm0 hn0 hm hn
    · have hn' : n=1 ∨ n ≤ B s w z-1 := by rwa [B_comm s w z]
      have hm' : m=1 ∨ m ≤ B s y x-1 := by rwa [B_comm s y x]
      have hzy : z*y ≤ E := by grind
      have h' := series_oriented hQ hR hRlo hRhi hs hs1 hsQ hE hw hz hy hx hwE hzE hyE hxE hzy hwx hn0 hm0 hn' hm'
      rw [B_comm s w x] at h'
      grind
  refine ⟨h.1, ?_⟩
  apply Rat.le_of_mul_le_mul_right _ h.1
  rw [Rat.div_mul_cancel (show Q-m-n ≠ 0 by grind)]
  exact h.2

#print axioms B_eq_left
#print axioms B_ge
#print axioms parallel_same
#print axioms parallel_opposite
#print axioms parallel
#print axioms modulus_bounds
#print axioms modulus_small
#print axioms affine_compare
#print axioms series_oriented
#print axioms series

end SeriesParallelBlend86
