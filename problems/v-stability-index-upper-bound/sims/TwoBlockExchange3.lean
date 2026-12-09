import Std

/-! Arithmetic for the one-way common-block exchange with shorter block size 2.
The monomial, minimal-witness, cyclic group, and staircase bridges are in prose. -/
namespace TwoBlockExchange3

def cap (d r z : Int) : Int := (z-r+d-1)/d

theorem cap_period (d r z k : Int) (hd : 0 < d) :
    cap d r (z+d*k) = cap d r z+k := by
  unfold cap
  have h : z+d*k-r+d-1=(z-r+d-1)+d*k := by omega
  rw [h,Int.mul_comm d k,Int.add_mul_ediv_right _ _ (by omega : d ≠ 0)]

-- If there is a second positive hit, deleting a mixed factor drops its cap.
theorem hit_drop (d r z z' b : Int) (hd : 0 < d)
    (hh : z-r=d*b+1) (hlt : z'<z) : cap d r z' <= b := by
  unfold cap
  apply (Int.ediv_le_iff_le_mul hd).2
  rw [Int.mul_comm b d]
  omega

-- A factor supporting both hit coordinates gives a forbidden gain increase.
theorem two_hit_gain (len c c' gamma : Int)
    (hgain : len-c=gamma) (hdrop : c'<=c-2) :
    gamma < len-1-c' := by omega

-- If the augmented hit is unchanged, the shorter product still witnesses it.
theorem retained_hit_gain (len c c' gamma : Int)
    (hgain : len-c=gamma) (hdrop : c'<=c-1) :
    gamma <= len-1-c' := by omega

-- The actual exclusive-row ceiling for the two possible hit residues.
theorem exclusive_cap_half (m t q e : Int) (hm : 0 < m)
    (ht : t=2*q+e) (he0 : 0<=e) (he1 : e<=1) :
    cap (2*m) (m-1) (t*m)=q+e := by
  have hz : t*m=e*m+(2*m)*q := by
    rw [ht,Int.add_mul,Int.mul_assoc]
    ac_rfl
  rw [hz,cap_period (2*m) (m-1) (e*m) q (by omega)]
  unfold cap
  have he : e=0 ∨ e=1 := by omega
  rcases he with he | he
  · subst e
    simp only [Int.zero_mul,Int.zero_sub,Int.add_zero]
    have hn : -(m-1)+2*m-1=m := by omega
    rw [hn]
    have h := Int.ediv_eq_zero_of_lt (by omega : 0<=m) (by omega : m<2*m)
    omega
  · subst e
    simp only [Int.one_mul]
    have hn : m-(m-1)+2*m-1=2*m := by omega
    rw [hn,Int.ediv_self (by omega : 2*m≠0)]
    omega

theorem exclusive_cap_carry (m t q e : Int) (hm : 0 < m)
    (ht : t=2*q+e) (he0 : 0<=e) (he1 : e<=1) :
    cap (2*m) (2*m-1) (t*m)=q := by
  have hz : t*m=e*m+(2*m)*q := by
    rw [ht,Int.add_mul,Int.mul_assoc]
    ac_rfl
  rw [hz,cap_period (2*m) (2*m-1) (e*m) q (by omega)]
  unfold cap
  have hz' : e*m-(2*m-1)+2*m-1=e*m := by omega
  rw [hz']
  have he : e=0 ∨ e=1 := by omega
  rcases he with he | he
  · subst e
    simp
  · subst e
    simp only [Int.one_mul]
    have h := Int.ediv_eq_zero_of_lt (by omega : 0<=m) (by omega : m<2*m)
    omega

-- Common-block triangle: if a+b<=g-1, s<P(a+1), t<=2b+1,
-- the rectangle lies below R=gP. Also useful with a small additive t excess.
theorem weighted_box (P g a b S T extra : Int)
    (hP : 2<=P) (hb : 0<=b) (hab : a+b<=g-1)
    (hS : S<P*(a+1)) (hT : T<=2*b+1+extra) :
    S+T<=g*P+extra := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show a+1<=g-b by omega) (show 0<=P by omega)
  rw [Int.mul_sub,Int.mul_comm P g] at h1
  have h2 := Int.mul_le_mul_of_nonneg_right hP hb
  omega

-- The all-low-u rectangle is also below R for all g>=1.
theorem small_u_box (P g S T : Int) (hP : 2<=P) (hg : 1<=g)
    (hS : S<P) (hT : T<2*g) : S+T<=g*P := by
  have h' : (g-1)*P >= 2*(g-1) := by
    have hh := Int.mul_le_mul_of_nonneg_left hP (show 0<=g-1 by omega)
    rw [Int.mul_comm (g-1) 2] at hh
    exact hh
  rw [Int.sub_mul,Int.one_mul,Int.mul_sub,Int.mul_one] at h'
  omega

-- A valid witness whose exchange is impossible is saturated at the increasing cap.
theorem exchange_saturated (cap q : Int) (hfit : cap<=q)
    (hblocked : ¬ cap+1<=q) : cap=q := by omega

-- In the half-residue case the positive-other-hit exclusion makes the
-- corrected cap exactly the block count: even t is unlabelled, odd t labelled.
theorem half_corrected (b e label : Int)
    (he : e=0 ∨ e=1) (hl : label=e) : b+e-label=b := by omega

-- Carry case: all corrected t-caps <=q imply t<=2q+2.
-- At that top value it must be the uniquely labelled exclusive augmentation.
theorem carry_top (t b e label q : Int) (ht : t=2*b+e)
    (he : 0<=e ∧ e<=1) (hl : 0<=label ∧ label<=1)
    (hlabel : label=1 -> e=0) (hfit : b-label<=q) :
    t<=2*q+2 ∧ (t=2*q+2 -> label=1) := by omega

-- Blocker endpoint budget when the max-s witness is saturated at j.
theorem blocker_half_even (P g a q S T : Int)
    (hP : 2<=P) (hq : 0<=q) (hab : a+q<=g-1)
    (hS : S<P*(a+1)) (hT : T<=2*q+2) :
    S+T<=g*P+1 := by
  exact weighted_box P g a q S T 1 hP hq hab hS (by omega)

theorem blocker_half_odd (P g a q S T : Int)
    (hP : 2<=P) (hq : 1<=q) (hab : a+(q-1)<=g-1)
    (hS : S<P*(a+1)) (hT : T<=2*q+2) :
    S+T<=g*P+3 := by
  exact weighted_box P g a (q-1) S T 3 hP (by omega) hab hS (by omega)

theorem blocker_carry (P g a q S T : Int)
    (hP : 2<=P) (hq : 0<=q) (hab : a+q<=g-1)
    (hS : S<P*(a+1)) (hT : T<=2*q+3) :
    S+T<=g*P+2 := by
  exact weighted_box P g a q S T 2 hP hq hab hS (by omega)

-- Local staircase consequence: the only overrun above R is the unit saturation.
theorem last_unit (k R S T saving : Int) (hk : R<k)
    (hbox : S+T<=R+1) (hs : 1<=saving)
    (hbudget : k<=S+T+1-saving) : k=R+1 ∧ S+T=R+1 ∧ saving=1 := by omega

-- All-axis blocking cannot occur by R in active dimension >=3.
theorem no_late_blocking (k R S T n : Int) (hk : R<=k)
    (hn : 3<=n) (hbox : S+T<=R+3) (hb : k+2*n<=S+T+1) : False := by omega

#print axioms cap_period
#print axioms hit_drop
#print axioms two_hit_gain
#print axioms retained_hit_gain
#print axioms exclusive_cap_half
#print axioms exclusive_cap_carry
#print axioms weighted_box
#print axioms small_u_box
#print axioms exchange_saturated
#print axioms half_corrected
#print axioms carry_top
#print axioms blocker_half_even
#print axioms blocker_half_odd
#print axioms blocker_carry
#print axioms last_unit
#print axioms no_late_blocking
end TwoBlockExchange3
