import Std

namespace TernaryReverseGrid104

-- A residue fiber with grid spacing eta: all possible witnesses have
-- consecutive nonnegative grid indices, and one fiber is a coset of
-- the original u-grid in step M. Adjacent indices rule out M>=2.
theorem adjacent_coset (M k : Int) (hM : M >= 2) (hk : 1 = k*M) : False := by
  by_cases h : k <= 0
  · have hm := Int.mul_le_mul_of_nonneg_right h (show 0 <= M by omega)
    omega
  · have hm := Int.mul_le_mul_of_nonneg_right (show 1 <= k by omega) (show 0 <= M by omega)
    omega

theorem w_cap_arms (X Al Aj Bl Bj Bsum : Int)
    (hX : X >= 6) (ha : Al >= 0 ∧ Aj >= 0 ∧ Al+Aj = X-3)
    (hb : Bl >= 1 ∧ Bj >= 0 ∧ Bl+Bj = Bsum ∧ Bsum >= 2)
    (hm1 : min Al (Bl-1) = 0) (hm2 : min Aj Bj = 0) :
    (Bl >= 2 ∧ Al = 0 ∧ Bj = 0) ∨ (Bl = 1 ∧ Bj >= 1 ∧ Aj = 0) := by omega

theorem l_cap_arms (X Aw Aj Bw Bj Bsum : Int)
    (hX : X >= 6) (ha : Aw >= 1 ∧ Aj >= 0 ∧ Aw+Aj = X-2)
    (hb : Bw >= 0 ∧ Bj >= 0 ∧ Bw+Bj = Bsum ∧ Bsum >= 1)
    (hm1 : min (Aw-1) Bw = 0) (hm2 : min Aj Bj = 0) :
    (Aw = 1 ∧ Bj = 0) ∨ (Aw >= 2 ∧ Bw = 0 ∧ Aj = 0) := by omega

theorem private_meet (s t gamma C Cmin : Int)
    (hmin : Cmin = s+t-gamma) (hcap : C <= Cmin+1)
    (hg : s+t-C <= gamma-1) : C = Cmin+1 ∧ s+t-C = gamma-1 := by omega

theorem high_gain_drop (ell C C' gamma p : Int)
    (hg : ell-C = gamma) (hd : C' <= C-(p+1)) : ell-p-C' >= gamma+1 := by omega

theorem tiny_delete (d h c r v : Int)
    (hh : h >= 1) (hc : c >= 1) (hr : r = 2*(h+c)-1) (hv : v = d-c) :
    r+v >= d := by omega

theorem half_delete_two (d u c r v theta p : Int)
    (hu : u >= 1) (htheta : theta >= 1) (hr : r = 2*(u+c)-1)
    (hv : 2*v = d-2*c) (hp : 2*p = d+theta) :
    r+2*v >= d ∧ d-1+2*p >= 2*d := by omega

theorem near_total_delete (d step y v : Int)
    (hs : step >= 1) (hy : y = 2*step-1) (hv : v = d-step) : y+v >= d := by omega

theorem shared_delete_left (d u v r other : Int)
    (hu : u >= 1) (hv : v >= 1) (hr : r = 2*(u+v)-1) (ho : other = d-u) :
    r+other >= d := by omega

theorem shared_delete_right (d u v r other : Int)
    (h : 3*u+2*v <= d-1) (hr : r = d-2*(u+v)-1) (ho : other = d-u) :
    r+other >= d := by omega

theorem private_mass_bound (d v y z : Int)
    (h : 3*v >= 2*d) (hy : 0 <= y ∧ y < d-v) (hz : 0 <= z ∧ z < d-v)
    (hgap : y-z = 2*v-d ∨ z-y = 2*v-d ∨ y-z = 2*(d-v) ∨ z-y = 2*(d-v)) : False := by omega

theorem half_step_large (L a : Int) (hL : L >= 12)
    (ha : 2*a = L+1 ∨ 2*a = L-1) : 4*a > L ∧ 4*(L-a) > L := by omega

end TernaryReverseGrid104

#print axioms TernaryReverseGrid104.adjacent_coset
#print axioms TernaryReverseGrid104.w_cap_arms
#print axioms TernaryReverseGrid104.l_cap_arms
#print axioms TernaryReverseGrid104.private_meet
#print axioms TernaryReverseGrid104.high_gain_drop
#print axioms TernaryReverseGrid104.tiny_delete
#print axioms TernaryReverseGrid104.half_delete_two
#print axioms TernaryReverseGrid104.near_total_delete
#print axioms TernaryReverseGrid104.shared_delete_left
#print axioms TernaryReverseGrid104.shared_delete_right
#print axioms TernaryReverseGrid104.private_mass_bound
#print axioms TernaryReverseGrid104.half_step_large
