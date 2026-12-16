import Lean

set_option autoImplicit false

namespace CliqueElevenCritic

/- Exact denominator-cleared refinement of Agent79's weighted inequality.
   L is the clean-to-dirty incidence count; r is the positive clean degree.
   This certifies the scalar improvement, not the underlying graph identities. -/
theorem weighted_contradiction
    (e m r L : Int) (he : 1 ≤ e) (hm : 9*e+1 ≤ m) (hr : 1 ≤ r)
    (hL : L ≤ 3*e*r)
    (hweighted : (m*r-L)*(m*r-L) - r*(m*r-L) ≤ m*(e*r*r+L*r)) : False := by
  have ha : 0 ≤ 3*e*r-L := by omega
  have hb₀ : 0 ≤ 3*m-6*e-1 := by omega
  have hb₁ : 0 ≤ r*(3*m-6*e-1) := Int.mul_nonneg (by omega) hb₀
  have hb : 0 ≤ 3*m*r-L-3*e*r-r := by
    have hid : 3*m*r-L-3*e*r-r = r*(3*m-6*e-1)+(3*e*r-L) := by grind
    rw [hid]
    exact Int.add_nonneg hb₁ ha
  have hp : 0 ≤ (3*e*r-L)*(3*m*r-L-3*e*r-r) := Int.mul_nonneg ha hb
  have hc : 0 ≤ (m-9*e-1)*(m-e) := Int.mul_nonneg (by omega) (by omega)
  have hd : 0 < (m-9*e-1)*(m-e)+2*e := by omega
  have hrsq : 0 < r*r := Int.mul_pos (by omega) (by omega)
  have hq : 0 < (r*r)*((m-9*e-1)*(m-e)+2*e) := Int.mul_pos hrsq hd
  have hid : (m*r-L)*(m*r-L)-r*(m*r-L)-m*(e*r*r+L*r) =
      (3*e*r-L)*(3*m*r-L-3*e*r-r)+
      (r*r)*((m-9*e-1)*(m-e)+2*e) := by grind
  have hz : (m*r-L)*(m*r-L)-r*(m*r-L)-m*(e*r*r+L*r) ≤ 0 := by omega
  rw [hid] at hz
  omega

theorem eleven_bound
    (n m t e r L : Int) (he : 1 ≤ e) (hr : 1 ≤ r)
    (hpartition : n = m+t) (ht : t ≤ 2*e) (hL : L ≤ r*(e+t))
    (hweighted : (m*r-L)*(m*r-L) - r*(m*r-L) ≤ m*(e*r*r+L*r)) :
    n ≤ 11*e := by
  by_cases hn : n ≤ 11*e
  · exact hn
  have hm : 9*e+1 ≤ m := by omega
  have hx : e+t ≤ 3*e := by omega
  have hy := Int.mul_le_mul_of_nonneg_left hx (show 0 ≤ r by omega)
  have heq : r*(3*e) = 3*e*r := by grind
  have hL' : L ≤ 3*e*r := by omega
  exact False.elim (weighted_contradiction e m r L he hm hr hL' hweighted)

end CliqueElevenCritic

#print axioms CliqueElevenCritic.weighted_contradiction
#print axioms CliqueElevenCritic.eleven_bound
