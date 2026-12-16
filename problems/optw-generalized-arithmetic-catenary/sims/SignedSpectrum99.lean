import Std

namespace SignedSpectrum99

def ceilD (x k : Int) : Int := -((-x)/k)

theorem ceil_le_iff (x k m : Int) (hk : 0<k) : ceilD x k <= m ↔ x<=m*k := by
  unfold ceilD
  have H := Int.le_ediv_iff_mul_le (a := -m) (b := -x) hk
  rw [Int.neg_mul] at H
  omega

theorem ceil_mono (x y k : Int) (hk : 0<k) (hxy : x<=y) : ceilD x k<=ceilD y k := by
  have H := (ceil_le_iff y k (ceilD y k) hk).1 (Int.le_refl _)
  exact (ceil_le_iff x k (ceilD y k) hk).2 (by omega)

def G (k rho g delta h s : Int) : Int :=
  ceilD (rho*s+k) (k-1) +
  max (max 0 (delta*s-h)) (max (g*s-1) ((g-delta)*s+h-1))

theorem ceil_ge_two (k rho s : Int) (hk : 2<=k) (hr : 0<=rho) (hs : 0<=s) :
    2<=ceilD (rho*s+k) (k-1) := by
  have hp := Int.mul_nonneg hr hs
  by_cases H : 2<=ceilD (rho*s+k) (k-1)
  · exact H
  · have hc := (ceil_le_iff (rho*s+k) (k-1) 1 (by omega)).1 (by omega)
    omega

theorem low_needs_delta_gt_g (k rho g delta h s : Int)
    (hk : 2<=k) (hr : 0<=rho) (hs : 1<=s) (edge : G k rho g delta h s<=h) : g<delta := by
  have hc := ceil_ge_two k rho s hk hr (by omega)
  unfold G at edge
  by_cases H : g<delta
  · exact H
  · have hp := Int.mul_nonneg (show 0<=g-delta by omega) (show 0<=s by omega)
    omega

theorem low_step_bound (k rho g delta h s : Int)
    (hk : 2<=k) (hr : 0<=rho) (hs : 1<=s) (edge : G k rho g delta h s<=h) : g*s+1<=h := by
  have hc := ceil_ge_two k rho s hk hr (by omega)
  unfold G at edge
  omega

theorem left_piece (k rho g delta h s : Int) (hg : 1<=g) (hs : 1<=s)
    (H : delta*s<=h) : G k rho g delta h s = ceilD (rho*s+k) (k-1)+(g-delta)*s+h-1 := by
  have hgs := Int.mul_le_mul_of_nonneg_right hg (show 0<=s by omega)
  rw [Int.one_mul] at hgs
  unfold G
  simp only [Int.sub_mul]
  omega

theorem right_piece (k rho g delta h s : Int) (hg : 1<=g) (hs : 1<=s)
    (H : h<=delta*s) : G k rho g delta h s = ceilD (rho*s+k) (k-1)+max (delta*s-h) (g*s-1) := by
  have hgs := Int.mul_le_mul_of_nonneg_right hg (show 0<=s by omega)
  rw [Int.one_mul] at hgs
  unfold G
  simp only [Int.sub_mul]
  omega

theorem ceil_step_bound (k rho s t : Int) (hk : 2<=k) (hr : rho<=k-1) (hst : s<=t) :
    ceilD (rho*t+k) (k-1)<=ceilD (rho*s+k) (k-1)+(t-s) := by
  have hc := (ceil_le_iff (rho*s+k) (k-1) (ceilD (rho*s+k) (k-1)) (by omega)).1 (Int.le_refl _)
  have H := Int.mul_le_mul_of_nonneg_right hr (show 0<=t-s by omega)
  apply (ceil_le_iff (rho*t+k) (k-1) _ (by omega)).2
  rw [Int.add_mul, Int.mul_comm (t-s) (k-1)]
  simp only [Int.mul_sub] at hc H ⊢
  omega

theorem left_monotone (k rho g delta h s t : Int) (hk : 2<=k) (hr : rho<=k-1)
    (hg : 1<=g) (hd : g<delta) (hs : 1<=s) (hst : s<=t) (Ht : delta*t<=h) :
    G k rho g delta h t<=G k rho g delta h s := by
  have Hs := Int.mul_le_mul_of_nonneg_left hst (show 0<=delta by omega)
  have Hc := ceil_step_bound k rho s t hk hr hst
  have Hd := Int.mul_le_mul_of_nonneg_right (show g-delta<= -1 by omega) (show 0<=t-s by omega)
  rw [left_piece k rho g delta h t hg (by omega) Ht, left_piece k rho g delta h s hg hs (by omega)]
  simp only [Int.mul_sub, Int.sub_mul, Int.neg_mul, Int.one_mul] at Hd ⊢
  omega

theorem right_monotone (k rho g delta h s t : Int) (hk : 2<=k) (hr : 0<=rho)
    (hg : 1<=g) (hd : 0<=delta) (hs : 1<=s) (hst : s<=t) (Hs : h<=delta*s) :
    G k rho g delta h s<=G k rho g delta h t := by
  have Hd := Int.mul_le_mul_of_nonneg_left hst hd
  have Hg := Int.mul_le_mul_of_nonneg_left hst (show 0<=g by omega)
  have Hr := Int.mul_le_mul_of_nonneg_left hst hr
  have Hc := ceil_mono (rho*s+k) (rho*t+k) (k-1) (by omega) (by omega)
  rw [right_piece k rho g delta h s hg hs Hs,right_piece k rho g delta h t hg (by omega) (by omega)]
  omega

def clip (K s : Int) := min K (max 1 s)

theorem clip_bounds (K s : Int) (hK : 1<=K) : 1<=clip K s ∧ clip K s<=K := by
  unfold clip
  omega

/-- The two actual candidates minimize the exact integer low-cut cost. -/
theorem low_min_two (k rho g delta h K s : Int)
    (hk : 2<=k) (hr0 : 0<=rho) (hr1 : rho<=k-1) (hg : 1<=g)
    (hd : g<delta) (hK : 1<=K) (hs : 1<=s) (hsK : s<=K) :
    min (G k rho g delta h (clip K (h/delta)))
        (G k rho g delta h (clip K (ceilD h delta))) <= G k rho g delta h s := by
  have hdp : 0<delta := by omega
  by_cases H : delta*s<=h
  · have Hs := (Int.le_ediv_iff_mul_le (a:=s) (b:=h) hdp).2 (by rw [Int.mul_comm]; exact H)
    have hp : s<=clip K (h/delta) := by unfold clip; omega
    have Hfloor := Int.ediv_mul_le h (show delta≠0 by omega)
    have Hclip : clip K (h/delta)<=h/delta := by unfold clip; omega
    have Hm := Int.mul_le_mul_of_nonneg_left Hclip (show 0<=delta by omega)
    rw [Int.mul_comm delta (h/delta)] at Hm
    have H' := left_monotone k rho g delta h s (clip K (h/delta)) hk hr1 hg hd hs hp (by omega)
    omega
  · have Hs := (ceil_le_iff h delta s hdp).2 (by rw [Int.mul_comm]; omega)
    have hp : clip K (ceilD h delta)<=s := by unfold clip; omega
    have Hceil := (ceil_le_iff h delta (ceilD h delta) hdp).1 (Int.le_refl _)
    have Hclip : ceilD h delta<=clip K (ceilD h delta) := by unfold clip; omega
    have Hm := Int.mul_le_mul_of_nonneg_left Hclip (show 0<=delta by omega)
    rw [Int.mul_comm delta (ceilD h delta)] at Hm
    have Hpos := (clip_bounds K (ceilD h delta) hK).1
    have H' := right_monotone k rho g delta h (clip K (ceilD h delta)) s hk hr0 hg (by omega) Hpos hp (by omega)
    omega

end SignedSpectrum99

#print axioms SignedSpectrum99.low_needs_delta_gt_g
#print axioms SignedSpectrum99.low_step_bound
#print axioms SignedSpectrum99.left_piece
#print axioms SignedSpectrum99.right_piece
#print axioms SignedSpectrum99.left_monotone
#print axioms SignedSpectrum99.right_monotone
#print axioms SignedSpectrum99.low_min_two
