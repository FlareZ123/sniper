import Lean

namespace WedgeLocalized136

theorem sq_gain (a t : Int) (ha : 0 ≤ a) (ht : 0 ≤ t) :
    a*a ≤ (a+t)*(a+t) := by
  have h := Int.mul_nonneg ht (show 0 ≤ 2*a+t by omega)
  grind

theorem affine_energy_gain (y Y c p t wn ws wne wsw : Int)
    (hy : 0 ≤ y) (hY : 0 ≤ Y) (hc : c ≤ y) (hp : p ≤ Y)
    (ht : 0 ≤ t) (hn : 0 ≤ wn) (hs : 0 ≤ ws)
    (hne : 0 ≤ wne) (hsw : 0 ≤ wsw) :
    wn*(y*y) + ws*(Y*Y) + wne*((y-c)*(y-c)) + wsw*((Y-p)*(Y-p)) ≤
    wn*((y+t)*(y+t)) + ws*((Y+t)*(Y+t)) +
      wne*((y-c+t)*(y-c+t)) + wsw*((Y-p+t)*(Y-p+t)) := by
  have h1 := Int.mul_le_mul_of_nonneg_left (sq_gain y t hy ht) hn
  have h2 := Int.mul_le_mul_of_nonneg_left (sq_gain Y t hY ht) hs
  have h3 := Int.mul_le_mul_of_nonneg_left (sq_gain (y-c) t (by omega) ht) hne
  have h4 := Int.mul_le_mul_of_nonneg_left (sq_gain (Y-p) t (by omega) ht) hsw
  omega

theorem lower_profile (q a : Int) (h : 2*(a-q) ≤ q+a) : a ≤ 3*q := by omega

theorem interlace_step (u v x c : Int) (h : v=u-c) (hx : 0 ≤ c)
    (hc : c ≤ u-x) : x ≤ v ∧ v ≤ u := by omega

theorem interlace_iterate (u : Int → Nat → Int)
    (h : ∀ i j, u (i-1) j ≤ u i (j+1) ∧ u i (j+1) ≤ u i j)
    (i : Int) (j : Nat) : u (i-(j:Int)) 0 ≤ u i j ∧ u i j ≤ u i 0 := by
  induction j generalizing i with
  | zero => simp
  | succ j ih =>
    have hl := (ih (i-1)).1
    have hr := (ih i).2
    have hs := h i j
    have he : i - (↑(j+1):Int) = i-1-(j:Int) := by omega
    rw [he]
    exact ⟨Int.le_trans hl hs.1, Int.le_trans hs.2 hr⟩

theorem b_radius (beta lam d d' : Int) (hb : 0 ≤ beta) (hd : d' ≤ d) :
    beta*d'+lam ≤ beta*d+lam := by
  have h := Int.mul_le_mul_of_nonneg_left hd hb
  omega

theorem radius_old_order (d delta k : Int) (_hk : 0 ≤ k) (_hdelta : 0 ≤ delta)
    (h : (k+2)*delta ≤ d) : (k+1)*d ≤ (k+2)*(d-delta) := by
  grind

#print axioms affine_energy_gain
#print axioms lower_profile
#print axioms interlace_step
#print axioms interlace_iterate
#print axioms b_radius
#print axioms radius_old_order
end WedgeLocalized136
