import Std

/-!
Cleared integer arithmetic for all-order exceptional cross-run endpoints,
and the all-order forcing of a final one-run of length one.
The spectral endpoint-coefficient bridge is proved in the companion manuscript.
-/
set_option maxHeartbeats 0

namespace ThresholdCrossEndpoints89

theorem t3_impossible (a b f g : Int)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hf : 1 ≤ f) (hg : 1 ≤ g)
    (he : 3*g*a*(f-3)*(b+1) = b*f*(a-1)*(15*g+1)) : False := by
  have hn : 0 ≤ (a-2)*(4*b-1) := Int.mul_nonneg (by omega) (by omega)
  have hk : 0 < (a-2)*(4*b-1)+3*b-2 := by omega
  have h1 : 0 < 3*f*g*((a-2)*(4*b-1)+3*b-2) :=
    Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)) hk
  have h2 : 0 ≤ b*f*(a-1) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h3 : 0 ≤ 9*g*a*(b+1) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)) (by omega)
  have hz : 3*f*g*((a-2)*(4*b-1)+3*b-2)+b*f*(a-1)+9*g*a*(b+1)=0 := by grind
  omega

theorem t4_first_forced (a b f g : Int)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hf : 1 ≤ f) (hg : 1 ≤ g)
    (he : g*a*(2*f-4)*(b+1) = b*f*(a-1)*(6*g+1)) : a = 2 := by
  apply Classical.byContradiction
  intro h
  have ha3 : 3 ≤ a := by omega
  have hn : 0 ≤ (a-3)*(2*b-1) := Int.mul_nonneg (by omega) (by omega)
  have hk : 0 ≤ (a-3)*(2*b-1)+3*(b-1) := by omega
  have h1 : 0 ≤ 2*f*g*((a-3)*(2*b-1)+3*(b-1)) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)) hk
  have h2 : 0 < b*f*(a-1) :=
    Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h3 : 0 ≤ 4*g*a*(b+1) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)) (by omega)
  have hz : 2*f*g*((a-3)*(2*b-1)+3*(b-1))+b*f*(a-1)+4*g*a*(b+1)=0 := by grind
  omega

theorem t4_second_forced (b f g : Int)
    (hb : 1 ≤ b) (hf : 1 ≤ f) (hg : 1 ≤ g)
    (he : g*2*(2*f-4)*(b+1) = b*f*(6*g+1)) : b = 1 := by
  apply Classical.byContradiction
  intro h
  have hb2 : 2 ≤ b := by omega
  have h1 : 0 ≤ f*g*(2*b-4) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h2 : 0 < b*f := Int.mul_pos (by omega) (by omega)
  have h3 : 0 ≤ 8*g*(b+1) :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have hz : f*g*(2*b-4)+b*f+8*g*(b+1)=0 := by grind
  omega

theorem odd_divisor_endpoint (f g : Int) (hg : 1 ≤ g)
    (he : (f-8)*(2*g-1)=8) : g = 1 ∧ f = 16 := by
  have hf9 : 9 ≤ f := by
    apply Classical.byContradiction
    intro h
    have hn : 0 ≤ (8-f)*(2*g-1) := Int.mul_nonneg (by omega) (by omega)
    have hz : (8-f)*(2*g-1) = -8 := by grind
    omega
  have hn : 0 ≤ (f-9)*(2*g-1) := Int.mul_nonneg (by omega) (by omega)
  have hid : (f-9)*(2*g-1) = 8-(2*g-1) := by grind
  have cases : g=1 ∨ g=2 ∨ g=3 ∨ g=4 := by omega
  rcases cases with h | h | h | h
  · subst g
    constructor
    · rfl
    · omega
  · subst g; omega
  · subst g; omega
  · subst g; omega

theorem t4_endpoints (a b f g : Int)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hf : 1 ≤ f) (hg : 1 ≤ g)
    (he : g*a*(2*f-4)*(b+1) = b*f*(a-1)*(6*g+1)) :
    a = 2 ∧ b = 1 ∧ f = 16 ∧ g = 1 := by
  have ha2 := t4_first_forced a b f g ha hb hf hg he
  subst a
  have hb1 := t4_second_forced b f g hb hf hg (by grind)
  subst b
  have hid : (f-8)*(2*g-1)=8 := by grind
  have hs := odd_divisor_endpoint f g hg hid
  exact ⟨rfl,rfl,hs.2,hs.1⟩

theorem last_one_from_product (a ap hp ell ellp t : Int)
    (hhp : 1 ≤ hp) (hell : 0 < ell) (hellp : 0 < ellp)
    (htap : 4 ≤ t*ap)
    (he : (a-1)*ell = (ap-1)*hp*ellp)
    (hj : (t*a-(t-2))*ell = (t*ap-(t-2)*hp)*ellp) : hp = 1 := by
  apply Classical.byContradiction
  intro h
  have hh2 : 2 ≤ hp := by omega
  have hn : 0 ≤ (t*ap-4)*(hp-1) := Int.mul_nonneg (by omega) (by omega)
  have hk : 0 ≤ (t*ap-4)*(hp-1)+2*(hp-2) := by omega
  have hprod : 0 ≤ ((t*ap-4)*(hp-1)+2*(hp-2))*ellp :=
    Int.mul_nonneg hk (by omega)
  have hz : 2*ell+((t*ap-4)*(hp-1)+2*(hp-2))*ellp=0 := by grind
  omega

theorem last_one_t_ge_four (a ap hp ell ellp t : Int)
    (hap : 1 ≤ ap) (hhp : 1 ≤ hp) (hell : 0 < ell) (hellp : 0 < ellp)
    (ht : 4 ≤ t)
    (he : (a-1)*ell = (ap-1)*hp*ellp)
    (hj : (t*a-(t-2))*ell = (t*ap-(t-2)*hp)*ellp) : hp = 1 := by
  have hn : 0 ≤ (t-4)*ap := Int.mul_nonneg (by omega) (by omega)
  have htap : 4 ≤ t*ap := by grind
  exact last_one_from_product a ap hp ell ellp t hhp hell hellp htap he hj

theorem last_one_t_ge_two (a ap hp ell ellp t : Int)
    (ha : 2 ≤ a) (hap : 1 ≤ ap) (hhp : 1 ≤ hp)
    (hell : 0 < ell) (hellp : 0 < ellp) (ht : 2 ≤ t)
    (he : (a-1)*ell = (ap-1)*hp*ellp)
    (hj : (t*a-(t-2))*ell = (t*ap-(t-2)*hp)*ellp) : hp = 1 := by
  have hap2 : 2 ≤ ap := by
    apply Classical.byContradiction
    intro h
    have hae : ap=1 := by omega
    have hl : 0 < (a-1)*ell := Int.mul_pos (by omega) hell
    rw [hae] at he
    simp at he
    omega
  have hn : 0 ≤ (t-2)*ap := Int.mul_nonneg (by omega) (by omega)
  have htap : 4 ≤ t*ap := by grind
  exact last_one_from_product a ap hp ell ellp t hhp hell hellp htap he hj

#print axioms t3_impossible
#print axioms t4_endpoints
#print axioms last_one_t_ge_four
#print axioms last_one_t_ge_two
end ThresholdCrossEndpoints89
