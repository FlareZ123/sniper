import Std
namespace MultiPrivateQ43

-- Explicit one-wrap modular reduction for variable modulus.
theorem wrap_one (d x : Int) (h : d≤x ∧ x<2*d) : x%d=x-d := by
  rw [← Int.sub_emod_right, Int.emod_eq_of_lt (by omega : 0≤x-d) (by omega : x-d<d)]

theorem wrap_neg (d x : Int) (h : -d≤x ∧ x<0) : x%d=x+d := by
  rw [Int.emod_eq_add_self_emod, Int.emod_eq_of_lt (by omega : 0≤x+d) (by omega : x+d<d)]

-- Integer exponent units, d=4m for the extra private row.
theorem extra_private_unit (d m b rW rL : Int)
    (hm : 1 ≤ m) (hd : d=4*m) (hb : 1 ≤ b ∧ b≤3)
    (hw : rW=b*m-1) (hl : rL=rW+b*m)
    (hn : rW+2*(b*m)<d) : b=1 := by
  have h : b*m < 2*m := by omega
  by_cases hb2 : 2≤b
  · have h2 := Int.mul_le_mul_of_nonneg_right hb2 (by omega : 0≤m)
    omega
  · omega

theorem half_shift_no_loss (d a b : Int)
    (hd : 0<d) (he : 2*(d/2)=d)
    (ha : 0≤a ∧ a<d) (hb : 0≤b ∧ b<d)
    (hh : d/2≤a ∨ d/2≤b) :
    ((a+d/2)%d)+((b+d/2)%d)≤a+b := by
  by_cases ha' : d/2≤a
  · rw [wrap_one d (a+d/2) (by omega)]
    by_cases hb' : d/2≤b
    · rw [wrap_one d (b+d/2) (by omega)]; omega
    · rw [Int.emod_eq_of_lt (by omega : 0≤b+d/2) (by omega : b+d/2<d)]; omega
  · have hb' : d/2≤b := by omega
    rw [Int.emod_eq_of_lt (by omega : 0≤a+d/2) (by omega : a+d/2<d), wrap_one d (b+d/2) (by omega)]
    omega

theorem high_extra_exclusion (d u r : Int)
    (hd : 8≤d) (hu : 8*u≤d)
    (hr : 8*r≥3*d-8*u) (hr' : 2*r<d) :
    2*(r+d/4)≥d := by omega

theorem low_extra_bounds (d u rW rL z : Int)
    (hd : 8≤d) (he : 8*(d/8)=d)
    (hw : 0≤rW ∧ 2*rW<d) (hl : 0≤rL ∧ 2*rL<d)
    (hrel : rW=rL+u-d/8)
    (hz : z=(rL+3*(d/4))%d) (hz' : 2*z<d) :
    d/4≤rL ∧ z=rL-d/4 ∧ 8*u<3*d := by
  by_cases h : d/4≤rL
  · rw [wrap_one d (rL+3*(d/4)) (by omega)] at hz
    omega
  · rw [Int.emod_eq_of_lt (by omega : 0≤rL+3*(d/4)) (by omega : rL+3*(d/4)<d)] at hz
    omega

theorem high_edge_not_hit (d u rW rL z : Int)
    (hd : 8≤d) (he : 8*(d/8)=d)
    (hw : 0≤rW ∧ 2*rW<d) (hl : 0≤rL ∧ 2*rL<d)
    (hrel : rW=rL+u-d/8)
    (hz : z=rW+3*(d/8) ∨ z=rW+2*(d/8) ∨
          z=rL+2*(d/8) ∨ z=rL+d/8) : z<d-1 := by omega

theorem private_mass_forces_second (d a b c : Int)
    (hd : 0<d) (ha : 2*a= -d) (hb : 2*b=d)
    (hc : 2*c=d ∨ 2*c= -d)
    (hs : 2*(a+b+c)=d) : 2*c=d := by omega

theorem zero_t_hit_repair (d m x : Int)
    (hd : d=8*m) (hm : 1≤m) (hx : 0≤x ∧ x<d)
    (hgain : 0≤ (d-1-2*m)+(x-2*m)%d-(d-1)-x-d/2) :
    (d-1-2*m)+(x-2*m)%d-(d-1)-x-d/2=0 := by
  by_cases h : 2*m≤x
  · rw [Int.emod_eq_of_lt (by omega : 0≤x-2*m) (by omega : x-2*m<d)] at hgain
    omega
  · rw [wrap_neg d (x-2*m) (by omega)]
    omega

theorem one_t_hit_repair (d m x : Int)
    (hd : d=8*m) (hm : 1≤m) (hx : m≤x ∧ x<d) :
    (d-1-m)+(x-m)%d-(d-1)-x+d/4=0 := by
  rw [Int.emod_eq_of_lt (by omega : 0≤x-m) (by omega : x-m<d)]
  omega

theorem rotate_one_t_hit (d m x : Int)
    (hd : d=8*m) (hm : 1≤m) (hx : 0≤x ∧ x<m) :
    m≤(d-1+d/2)%d ∧ m≤(x+d/2)%d ∧
    (d-1+d/2)%d+(x+d/2)%d=d-1+x := by
  rw [wrap_one d (d-1+d/2) (by omega), Int.emod_eq_of_lt (by omega : 0≤x+d/2) (by omega : x+d/2<d)]
  omega

theorem two_bad_rotations (d u x : Int)
    (hd : 8≤d) (hu : 8*u<3*d)
    (hx : x=d-1-u) (hx' : 8*x<d) : False := by omega

#print axioms extra_private_unit
#print axioms half_shift_no_loss
#print axioms high_extra_exclusion
#print axioms low_extra_bounds
#print axioms high_edge_not_hit
#print axioms private_mass_forces_second
#print axioms zero_t_hit_repair
#print axioms one_t_hit_repair
#print axioms rotate_one_t_hit
#print axioms two_bad_rotations
end MultiPrivateQ43
