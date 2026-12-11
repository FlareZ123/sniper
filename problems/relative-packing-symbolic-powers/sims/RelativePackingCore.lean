import Std

namespace RelativePacking

def cdiv (a p : Nat) : Nat := (a + p - 1) / p

theorem cdiv_shift (a p k : Nat) (hp : 0 < p) :
    cdiv (p*k + a) p = k + cdiv a p := by
  unfold cdiv
  have h : p * k + a + p - 1 = p*k + (a+p-1) := by omega
  rw [h, Nat.add_comm (p*k), Nat.mul_comm p k, Nat.add_mul_div_right _ _ hp]
  omega

theorem rounding_fits (a p v : Nat) (hp : 0 < p) (h : v <= p*a) :
    cdiv v p <= a := by
  unfold cdiv
  apply Nat.le_of_lt_succ
  apply (Nat.div_lt_iff_lt_mul hp).mpr
  rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul, Nat.mul_comm a p]
  omega

theorem half_rounding_fits (a u r : Nat) (h : 2*u+r <= 2*a) :
    u+(r+1)/2 <= a := by omega

theorem five_list_capacity (a u v : Nat) (ha : a=1 ∨ a=2)
    (hu : u<=1) (hv : v<=3) (hs : a=1 → v<=1) : u+v<=2*a := by omega

theorem five_list_no_gap (u v : Nat) (hu : u<=1) (hv : v<=3) :
    (u+v+1)/2 <= 2 := by omega

theorem degree_count_squeeze (e v i : Nat) (he : e<=v) (hi : 2*v<=i) (hj : i<=2*e) :
    e=v ∧ i=2*v := by omega

theorem half_residual_cover (t u q : Nat) (h : 2*u+q=2*t-1) (ht : 0<t) :
    u+(q+1)/2=t := by omega

theorem short_odd_cycle (k l : Nat) (h : l<2*k) (ho : l%2=1) :
    (l+1)/2<=k ∧ l/2<(l+1)/2 := by omega

end RelativePacking
