import Std

/-! Arithmetic core for improved rank-five and arbitrary-rank overlap thresholds.
The tensor support and compression arguments are analytic in the companion. -/
namespace RankTrimAgent1

theorem stage_budget (r p q : Int) (hp : 0 <= p) (hq : 3 <= q)
    (hr : r = p+q+1) : 2*p*r+q*(q+1) <= 2*((r-4)*r+6) := by
  have h1 : 0 <= q-3 := by omega
  have h2 : 0 <= 2*r-q-4 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have hid : 2*((r-4)*r+6)-(2*p*r+q*(q+1)) = (q-3)*(2*r-q-4) := by subst r; grind
  omega

theorem higher_threshold (r d : Int) (hr : 7 <= r) (hd : r*(r-3) <= d) :
    (r-4)*r+6 < d ∧ (r-3)*(r-1) < d-3 ∧
    (r-2)*(r-2) < d ∧ (r-3)*(r-1) < d-1 ∧
    (r-2)*(r-1)-(d-1) < r-3 ∧ (r-2)*(r-2) < d-1 := by
  have h1 : (r-4)*r+6 = r*(r-3)-r+6 := by grind
  have h2 : (r-3)*(r-1) = r*(r-3)-r+3 := by grind
  have h3 : (r-2)*(r-2) = r*(r-3)-r+4 := by grind
  have h4 : (r-2)*(r-1) = r*(r-3)+2 := by grind
  omega

theorem higher_noninjective (r d e c b : Int) (hr : 7 <= r)
    (hd : r*(r-3) <= d) (he : e=d-1) (hc : c<=r)
    (hb : b<= (r-3)+(r-3)*c-e) : b<=r-2 ∧ (r-2)*b<d := by
  have hm := Int.mul_le_mul_of_nonneg_left hc (show 0<=r-3 by omega)
  have heq : (r-3)*r=r*(r-3) := by grind
  have hb' : b<=r-2 := by omega
  have hbb := Int.mul_le_mul_of_nonneg_left hb' (show 0<=r-2 by omega)
  have h2 := (higher_threshold r d hr hd).2.2.1
  omega

theorem higher_middle_budget (r d e m c t : Int) (hr : 7 <= r)
    (hd : r*(r-3) <= d) (he : d-3<=e) (hm : e<=(r-3)*m)
    (hmc : m<=c) (hc : c<=r) (ht : 1<=t)
    (htrim : (e-(r-4)*m)*t<=c) : m=r ∧ c=r ∧ t<d := by
  have ht0 := higher_threshold r d hr hd
  have hp : (r-3)*(r-1)<e := by omega
  have hmr : m=r := by
    by_cases hne : m=r
    · exact hne
    · have hl : m<=r-1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hl (show 0<=r-3 by omega)
      omega
  have hcr : c=r := by omega
  have hdiff : 1<=e-(r-4)*m := by
    subst m
    have hh : (r-3)*(r-1)=(r-4)*r+3 := by grind
    omega
  have hmul := Int.mul_le_mul_of_nonneg_right hdiff (show 0<=t by omega)
  have hrr : r<d := by
    have hprod := Int.mul_nonneg (show 0<=r-4 by omega) (show 0<=r by omega)
    have heq : r*(r-3)=r+(r-4)*r := by grind
    have hprod' := Int.mul_pos (show 0<r-4 by omega) (show 0<r by omega)
    omega
  exact ⟨hmr,hcr,by simp at hmul; omega⟩

theorem higher_last_small (r d e t : Int) (hr : 7 <= r)
    (hd : r*(r-3) <= d) (he : e=d-1) (ht : 1<=t)
    (htrim : (e-(r-3)*(r-1))*t<=r) : t<r-2 := by
  have hdiff : r-4 <= e-(r-3)*(r-1) := by
    have hh : (r-3)*(r-1)=r*(r-3)-r+3 := by grind
    omega
  have hm := Int.mul_le_mul_of_nonneg_right hdiff (show 0<=t by omega)
  by_cases hn : t<r-2
  · exact hn
  · have hn2 := Int.mul_le_mul_of_nonneg_left (show r-2<=t by omega) (show 0<=r-4 by omega)
    have hp := Int.mul_nonneg (show 0<=r-7 by omega) (show 0<=r-2 by omega)
    have hid : (r-4)*(r-2)-r=(r-7)*(r-2)+2*r-6 := by grind
    omega

theorem rankfive_plane (e m c t : Int) (he : 8<=e) (hem : e<=2*m)
    (hmc : m<=c) (hc : c<=5) (ht : 1<=t) (htrim : (e-m)*t<=c) :
    (m=5 ∧ c=5 ∧ t<=1) ∨ (m=4 ∧ e=8 ∧ 4<=c ∧ t<=1) := by
  by_cases hm : m=5
  · left
    have hm' : 3<=e-m := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hm' (show 0<=t by omega)
    omega
  · right
    have hm' : 4<=e-m := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hm' (show 0<=t by omega)
    omega

theorem rankfive_last_small (e c t : Int) (he : 10<=e) (hem : e<=12)
    (hc : c<=5) (ht : 1<=t) (htrim : (e-8)*t<=c) :
    t<=2 ∧ 12-e<=2 := by
  have hdiff : 2<=e-8 := by omega
  have hh := Int.mul_le_mul_of_nonneg_right hdiff (show 0<=t by omega)
  omega

theorem ranksix_constants : (6-4: Int)*6+6<19 ∧ (6-3: Int)*(6-1)<19-3 ∧
    (6-2: Int)*(6-2)<19 ∧ (6-2: Int)*(6-1)-(19-1)<6-3 := by decide

theorem repeated_support_conflict (p s k t : Int)
    (_hp : 0<=p) (_hs : 1<=s) (hk : k<p*s-t) (hspan : p*s-k<=t) : False := by omega

end RankTrimAgent1
#print axioms RankTrimAgent1.stage_budget
#print axioms RankTrimAgent1.higher_threshold
#print axioms RankTrimAgent1.higher_noninjective
#print axioms RankTrimAgent1.higher_middle_budget
#print axioms RankTrimAgent1.higher_last_small
#print axioms RankTrimAgent1.rankfive_plane
#print axioms RankTrimAgent1.rankfive_last_small
#print axioms RankTrimAgent1.ranksix_constants
#print axioms RankTrimAgent1.repeated_support_conflict
