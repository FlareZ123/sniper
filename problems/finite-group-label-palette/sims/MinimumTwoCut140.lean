import Std

/- Arithmetic used in the analytic two-edge-shore repair. The graph cut
   estimates, parity-factor theorem, and choice of center are in the note. -/
namespace MinimumTwoCut140

theorem leaf_large (h t p : Int) (hh : h >= 4) (hp : 0 <= p ∧ p <= 2 ∧ p <= t) :
    (h-4)*t-(h-2)*p >= -4 := by
  have hnon : 0 <= (h-4)*(t-p) := Int.mul_nonneg (by omega) (by omega)
  calc
    (h-4)*t-(h-2)*p = (h-4)*(t-p)-2*p := by
      simp [Int.mul_sub, Int.sub_mul]; omega
    _ >= -4 := by omega

theorem center_large (h t p : Int) (hh : h >= 6) (hp : 0 <= p ∧ p <= 2 ∧ p <= t) :
    h-4+(h-6)*t-(h-2)*p >= -6 := by
  have hnon : 0 <= (h-6)*(t-p) := Int.mul_nonneg (by omega) (by omega)
  calc
    h-4+(h-6)*t-(h-2)*p = h-4+(h-6)*(t-p)-4*p := by
      simp [Int.mul_sub, Int.sub_mul]; omega
    _ >= -6 := by omega

theorem leaf_three (t p : Int) (ht : 0 <= t ∧ t <= 3) (hp : 0 <= p ∧ p <= 2) :
    -t-p >= -5 := by omega

theorem center_three_oneport (t gain : Int)
    (ht : 0 <= t ∧ t <= 3) (hg : 0 <= gain)
    (full : t=3 → gain>=4) : -1-3*t+gain > -8 := by omega

theorem center_four_oneport (t p gain : Int)
    (ht : 0 <= t ∧ t <= 4) (hp : 0 <= p ∧ p <= 1) (hg : 0 <= gain)
    (full : t=4 → gain>=4) : -2*t-p+gain > -8 := by omega

theorem center_five_oneport (t p : Int)
    (ht : 0 <= t ∧ t <= 5) (hp : 0 <= p ∧ p <= 1) :
    1-t-2*p > -8 := by omega

theorem center_five_twoport (p : Int) (hp : 0<=p ∧ p<=2) :
    1-4*p > -8 := by omega

theorem three_full_switch_bound (gain : Int) (hg : gain>=4) :
    -11+gain > -8 := by omega

theorem four_full_switch_bound (gain : Int) (hg : gain>=4) :
    -10+gain > -8 := by omega

-- The exact component-budget rounding used in both spin sectors.
theorem cut_slack (delta q : Int) (h : 4*q <= delta) :
    2*(delta-2*q) >= delta := by omega

theorem even_cut_ge (d : Int) (he : d%2=0) (h : d>=5) : d>=6 := by omega

theorem slack_ge2 (d q : Int) (h : d>=4) (hq : 4*q<=d) : d-2*q>=2 := by omega

theorem slack_ge4 (d q : Int) (h : d>=6) (hq : 4*q<=d) : d-2*q>=4 := by omega

theorem slack_ge6 (d q : Int) (h : d>=10) (hq : 4*q<=d) : d-2*q>=6 := by omega

theorem round_four (D : Int) (h : D > -4) (hm : D%4=0) : D>=0 := by omega

theorem switch_one (slack M : Int) (hs : slack>=2) (hm : M<=4) :
    slack-M >= -2 := by omega

theorem switch_flexible_pair (slack M eps : Int) (hs : slack>=2)
    (hm : M<=6) (he : eps>=2) : slack-M+eps>=-2 := by omega

theorem switch_rigid_pair (slack M eps : Int) (hs : slack>=4)
    (hm : M<=8) (he : eps>=2) : slack-M+eps>=-2 := by omega

theorem switch_two_higher_leaves (slack M : Int) (hs : slack>=6) (hm : M<=8) :
    slack-M>=-2 := by omega

theorem switch_two_star_edges (slack M eps : Int) (hs : slack>=6)
    (hm : M<=12) (he : eps>=4) : slack-M+eps>=-2 := by omega

abbrev Bit := Fin 2
abbrev Res := Fin 4

def rigid (B : Bit) (spinHalf : Int) : Int := (2*Int.ofNat B.val + spinHalf)%4

theorem rigid_zero_low_switch : ∀ B : Bit,
    rigid B 2 ≠ rigid B 0 ∧
    rigid B 2 ≠ rigid (Fin.ofNat 2 (1+B.val)) 2 ∧
    rigid B 2 % 2 = 0 := by decide

theorem rigid_one_low_relation : ∀ (B C : Bit),
    (rigid B 1 ≠ rigid C 1 ↔ B≠C) ∧
    (rigid B 1 ≠ rigid C (-1) ↔ B=C) := by decide

#print axioms leaf_large
#print axioms center_large
#print axioms center_three_oneport
#print axioms center_four_oneport
#print axioms center_five_twoport
#print axioms slack_ge4
#print axioms round_four
#print axioms switch_two_star_edges
#print axioms rigid_zero_low_switch
#print axioms rigid_one_low_relation
end MinimumTwoCut140
