import Std

/- Arithmetic front end for the signed normalized high-edge-connectivity proof.
   Graph cut geometry and the pinned-only factor theorem are proved/applied in prose. -/
namespace NormalizedHighCut85

theorem round_four (D : Int) (hm : D % 4 = 0) (h : -4 < D) : 0 <= D := by omega

theorem even_leaves (h t r : Int) (hh : 3 <= h) (ht : 0 <= t) (th : t <= h)
    (hr : 0 <= r) : -8 < (h-4)*t+4*r := by
  by_cases H : 4 <= h
  · have z := Int.mul_nonneg (show 0 <= h-4 by omega) ht
    omega
  · have H' : h = 3 := by omega
    subst h
    omega

theorem even_center (h t r E : Int) (hh : 3 <= h) (ht : 0 <= t) (th : t <= h)
    (hr : 0 <= r) (he : 0 <= E) (full : t = h -> 1 <= r ∨ 2 <= E) :
    -8 < h-4+(h-6)*t+4*r+2*E := by
  by_cases H : 6 <= h
  · have z := Int.mul_nonneg (show 0 <= h-6 by omega) ht
    omega
  · have z : h = 3 ∨ h = 4 ∨ h = 5 := by omega
    rcases z with z|z|z <;> subst h <;> omega

theorem odd_leaves (h t k : Int) (hh : 3 <= h) (ht : 0 <= t) (th : t <= h)
    (hk : 0 <= k) (kt : k <= t) (kh : 2*k <= h) :
    -12 < (h-3)*t-6*k := by
  by_cases H : 9 <= h
  · have z := Int.mul_le_mul_of_nonneg_right (show 6 <= h-3 by omega) ht
    omega
  · have z : h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 := by omega
    rcases z with z|z|z|z|z|z <;> subst h <;> omega

theorem odd_high_center (h t k E : Int) (hh : 4 <= h) (ht : 0 <= t) (th : t <= h)
    (hk : 0 <= k) (kt : k <= t) (kh : 2*k <= h) (he : 0 <= E)
    (pen : 2*min k 3 <= E) :
    -12 < h-9+(h-5)*t-6*k+3*E := by
  by_cases H : 11 <= h
  · have z := Int.mul_le_mul_of_nonneg_right (show 6 <= h-5 by omega) ht
    omega
  · have z : h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 := by omega
    rcases z with z|z|z|z|z|z|z <;> subst h <;> omega

theorem odd_low_rigid_center (h t k E : Int) (hh : 4 <= h) (ht : 0 <= t) (th : t <= h)
    (hk : 0 <= k) (kt : k <= t) (kh : 2*k < h) (he : 0 <= E) :
    -12 < h-3+(h-5)*t-6*k+3*E := by
  by_cases H : 11 <= h
  · have z := Int.mul_le_mul_of_nonneg_right (show 6 <= h-5 by omega) ht
    omega
  · have z : h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 := by omega
    rcases z with z|z|z|z|z|z|z <;> subst h <;> omega

theorem odd_flexible_center (h t k E : Int) (hh : 3 <= h) (ht : 0 <= t) (th : t <= h)
    (hk : 0 <= k) (kt : k <= t) (kh : 2*k <= h) (he : 0 <= E)
    (pen : 0 < k -> 2 <= E) :
    -12 < h-3+(h-5)*t-6*k+3*E := by
  by_cases H : 11 <= h
  · have z := Int.mul_le_mul_of_nonneg_right (show 6 <= h-5 by omega) ht
    omega
  · have z : h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 := by omega
    rcases z with z|z|z|z|z|z|z|z <;> subst h <;> omega

theorem odd_cubic_high (t k f E extra : Int) (ht : 0 <= t) (th : t <= 3)
    (_hk : 0 <= k) (_kh : k <= 1) (hf : 0 <= f) (_kt : k+f <= t)
    (pen : 2*(k+f) <= E) (hx : 0 <= extra)
    (strict : t < 3 ∨ 0 < f ∨ 0 < extra) :
    -12 < -6-2*t-6*k+3*E+extra := by omega

theorem odd_cubic_low (t k E : Int) (ht : 0 <= t) (th : t <= 3)
    (hk : 0 <= k) (kh : k <= 1) (he : 0 <= E)
    (pen : t=3 -> k=1 -> 2 <= E) :
    -12 < -2*t-6*k+3*E := by omega

theorem tight_three_cut (delta q : Int) (hq : 1 <= q) (hc : 3*q <= delta)
    (hs : delta-2*q <= 1) : q=1 ∧ delta=3 := by omega

theorem tight_six_cut (delta q : Int) (hc : 3*q <= delta) (hd : 6 <= delta)
    (hs : delta-2*q <= 2) : q=2 ∧ delta=6 := by omega

theorem even_spin_low (d n : Int) (hd : d%2=0) :
    (d+1+2*n)%2=1 ∧ (d-1+2*n)%2=1 ∧ (d+1+2*n)%4 ≠ (d-1+2*n)%4 := by omega

theorem odd_spin_low (d n : Int) (hd : d%2=1) :
    (d+2*n)%2=1 ∧ (d-2+2*n)%2=1 ∧ (d+2*n)%4 ≠ (d-2+2*n)%4 := by omega

/- Exact local even-degree-two pair deletion used at mixed two-cuts. -/
def r2 (n x y : Fin 2) : Nat := (1 + x.val + y.val + 2*n.val)%4

def opp (x : Fin 2) : Fin 2 := ⟨1-x.val, by omega⟩

theorem different_neg_indicators : ∀ n x y z : Fin 2,
    r2 n x y ≠ r2 (opp n) x z := by decide

theorem opposite_port_lift : ∀ n y : Fin 2, ∀ u v : Fin 4,
    (u.val+v.val)%4 ≠ 0 -> ∃ x : Fin 2,
      r2 n x y ≠ r2 n x (opp y) ∧ r2 n x y ≠ u.val ∧
      r2 n x (opp y) ≠ v.val := by decide

theorem passive_first_lift : ∀ n y : Fin 2, ∀ v : Fin 4,
    ∃ x : Fin 2, r2 n x y ≠ r2 n x (opp y) ∧
      r2 n x (opp y) ≠ v.val := by decide

theorem passive_last_lift : ∀ n y : Fin 2, ∀ u : Fin 4,
    ∃ x : Fin 2, r2 n x y ≠ r2 n x (opp y) ∧
      r2 n x y ≠ u.val := by decide

theorem even_gauge (d r L L' : Int) (hd : d%2=0) (hL : (L+L')%4=0) :
    (d/2+r+L+(d/2+(d-r)+L'))%4=0 := by omega

theorem mixed_cut_compatibility (EA EB CA CB SA SB NA NB FA FB sig : Int)
    (ha : (CA+CB+SA+SB+sig+NA+NB)%2=0)
    (hb : (EA+EB+2+CA+CB+SA+SB+sig+FA+FB)%2=1) :
    ((EA+1+NA+FA)+(EB+1+NB+FB))%2=1 ∧
    (CA+SA+NA+sig)%2=(CB+SB+NB)%2 := by omega

end NormalizedHighCut85

#print axioms NormalizedHighCut85.round_four
#print axioms NormalizedHighCut85.even_leaves
#print axioms NormalizedHighCut85.even_center
#print axioms NormalizedHighCut85.odd_leaves
#print axioms NormalizedHighCut85.odd_high_center
#print axioms NormalizedHighCut85.odd_low_rigid_center
#print axioms NormalizedHighCut85.odd_flexible_center
#print axioms NormalizedHighCut85.odd_cubic_high
#print axioms NormalizedHighCut85.odd_cubic_low
#print axioms NormalizedHighCut85.tight_three_cut
#print axioms NormalizedHighCut85.tight_six_cut
#print axioms NormalizedHighCut85.even_spin_low
#print axioms NormalizedHighCut85.odd_spin_low

#print axioms NormalizedHighCut85.different_neg_indicators
#print axioms NormalizedHighCut85.opposite_port_lift
#print axioms NormalizedHighCut85.passive_first_lift
#print axioms NormalizedHighCut85.passive_last_lift
#print axioms NormalizedHighCut85.even_gauge
#print axioms NormalizedHighCut85.mixed_cut_compatibility
