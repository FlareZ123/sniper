import Std

namespace SmallOverlap3

-- All quantities below are integer exponent/residual units.
-- The analytic monomial-ideal proof identifies these inequalities.

theorem near_full_drop (d m a r : Int)
    (hd : d = a + m) (hm : 1 ≤ m) (hr : m - 1 ≤ r)
    (hgrid : r = m - 1 ∨ 2*m - 1 ≤ r) (ha : r + a < d) :
    r = m - 1 := by
  omega

theorem near_full_common (d m a : Int)
    (hd : d = a + m) (hm : 1 ≤ m) (ha : 3*m ≤ a) :
    2*d ≤ 3*a := by omega

theorem half_grid_repair (d x A : Int)
    (hA : 0 ≤ A) (hhalf : 2*A ≤ d-2)
    (hx : 0 ≤ x) (hsmall : x < A) :
    A ≤ d/2-1 ∧ A ≤ x+d/2 ∧ x+d/2 < d := by omega

theorem third_grid_repair (m x : Int)
    (hm : 1 ≤ m) (hx : 0 ≤ x) (hsmall : x < 2*m) :
    (m ≤ 4*m-1 ∧ 2*m ≤ x+2*m ∧ x+2*m < 6*m) ∧
    (m ≤ 2*m-1 ∧ 2*m ≤ x+4*m ∧ x+4*m < 6*m) := by omega

theorem half_grid_two_failed (d u x : Int)
    (hd : 4 ≤ d) (hu : 0 < u) (hW : 4*u ≤ d-4)
    (hx : x = d-1-u) (hx' : 4*x < d) : False := by omega

theorem dual_two_failed (d m x : Int)
    (hd : 8 ≤ d) (hm : 1 ≤ m)
    (hx : 8*x = 5*d-8) (hx' : 2*x < d-2*m) : False := by omega

theorem one_extra_double_drop (d u v r : Int)
    (hu : 8*u ≤ d) (hv : 8*v=3*d) (hr : r ≥ v-u) :
    d ≤ r+2*v := by omega

theorem third_extra_exclusion (d u v r : Int)
    (hd : 0 < d) (hu : 12*u < d) (hv : 12*v ≥ 5*d)
    (hr : r ≥ v-u) (hr' : 3*r < d) : False := by omega

theorem third_extra_alignment (d m r : Int)
    (hm : 1 ≤ m) (hd : 0 ≤ r) (hr : r < m)
    (halign : r+1 = m ∨ r+1 ≥ 2*m) : r = m-1 := by omega

theorem third_extra_gain (d m u h x y j : Int)
    (hs : h+u+m=d) (hj : j=0 ∨ 2*j=d)
    (he : -h+(d-m)+j+y-x=0) (hy : 0 ≤ y)
    (hd : 0 < d) (hx : 3*x<d) (hu : 0 < u) : j=0 ∧ u≤x ∧ y=x-u := by omega

theorem third_extra_no_high_B_hit (d x u r : Int)
    (hx : 0 ≤ x-u) (hx' : 3*x < d) (hu : 0 < u)
    (hd : 6 < d) (hr : 2*r=2*(x-u)+d ∨ 3*r=3*(x-u)+d) :
    r < d-1 := by omega

theorem third_extra_no_edge_B_hit (d x r : Int)
    (hx : 0 ≤ x) (hx' : 3*x < d) (hd : 6 < d)
    (hr : 2*r=2*x+d ∨ 3*r=3*x+d) : r < d-1 := by omega

theorem third_extra_hit_congruence (s t P m d : Int)
    (hP : 0 < P) (hm : 0 < m) (hd : d=3*P*m)
    (h : (s+P*t+1)*m % d = 0) :
    (s+P*t+1) % (3*P)=0 := by
  rw [hd] at h
  have hz : (3*P*m) ∣ (s+P*t+1)*m := Int.dvd_of_emod_eq_zero h
  obtain ⟨k,hk⟩ := hz
  have hh : (s+P*t+1)*m = (3*P*k)*m := by
    rw [hk]; ac_rfl
  have hc : s+P*t+1 = 3*P*k := by
    exact Int.eq_of_mul_eq_mul_right (by omega : m ≠ 0) hh
  exact Int.emod_eq_zero_of_dvd ⟨k,hc⟩

-- If the high private row has corrected q one less than its ordinary hit cap,
-- a gap of at least two degrees guarantees strict pure-factor room.
theorem cap_room (d r c c' z z' : Int)
    (hd : 0 < d) (hr : 0 ≤ r ∧ r<d)
    (hres : z=d*c-r) (hle : z'≤z-2*d)
    (hcap : d*(c'-1)<z') : c'≤c-2 := by
  by_cases h : c' ≤ c-2
  · exact h
  · have hh : d*(c-2)≤d*(c'-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    rw [Int.mul_sub] at hh
    omega

#print axioms near_full_drop
#print axioms near_full_common
#print axioms half_grid_repair
#print axioms third_grid_repair
#print axioms half_grid_two_failed
#print axioms dual_two_failed
#print axioms one_extra_double_drop
#print axioms third_extra_exclusion
#print axioms third_extra_alignment
#print axioms third_extra_gain
#print axioms third_extra_no_high_B_hit
#print axioms third_extra_no_edge_B_hit
#print axioms third_extra_hit_congruence
#print axioms cap_room
end SmallOverlap3
