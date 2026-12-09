import Std

/-! Arithmetic bridges for the isolated-leaf support and mass theorem.
All rational/valuation/geometry identities are in the analytic proof. -/
namespace ForestLeafMass75

/-- The order numerator t cannot be smaller than the original n-period
when there are at least four leaves. -/
theorem four_leaf_order (r L g v t : Int)
    (hr : 1 ≤ r) (hL : 4 ≤ L) (hg : 1 ≤ g) (hv : 1 ≤ v)
    (ht : g*v*(r*(L-1)-1) < t) : g*(r+1) < t := by
  have h3 : r*3 ≤ r*(L-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hB : r+1 ≤ r*(L-1)-1 := by omega
  have hB0 : 0 ≤ r*(L-1)-1 := by omega
  have hV : 1*(r*(L-1)-1) ≤ v*(r*(L-1)-1) :=
    Int.mul_le_mul_of_nonneg_right hv hB0
  simp only [Int.one_mul] at hV
  have hm := Int.mul_le_mul_of_nonneg_left (show r+1 ≤ v*(r*(L-1)-1) by omega) (show 0 ≤ g by omega)
  rw [← Int.mul_assoc] at hm
  omega

/-- The only possible multiple of g above g and dividing 2g is 2g.
The open interval g*v < t < 2*g*v then excludes that value. -/
theorem three_leaf_rank_two (g v t : Int)
    (hg : 1 ≤ g) (hv : 1 ≤ v) (hlo : g*v < t)
    (hhi : t < 2*(g*v)) : ¬ t ∣ 2*g := by
  intro hd
  obtain ⟨k,hk⟩ := hd
  have hg1 : g*1 ≤ g*v := Int.mul_le_mul_of_nonneg_left hv (by omega)
  simp only [Int.mul_one] at hg1
  have htpos : 0 < t := by omega
  have hkpos : 1 ≤ k := by
    by_cases h : 1 ≤ k
    · exact h
    have hz : t*k ≤ t*0 := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    simp only [Int.mul_zero] at hz
    omega
  have hk1 : k = 1 := by
    by_cases h : k = 1
    · exact h
    have h2 : t*2 ≤ t*k := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  subst k
  simp only [Int.mul_one] at hk
  have hv1 : v = 1 := by
    by_cases h : v = 1
    · exact h
    have h2 : g*2 ≤ g*v := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  subst v
  simp only [Int.mul_one] at hlo hhi
  omega

/-- At each eligible leaf deletion gv>=2: otherwise the nonintegral
fraction lies between two consecutive multiples of gv=1. -/
theorem denominator_at_least_two (g v B t : Int)
    (hg : 1 ≤ g) (hv : 1 ≤ v)
    (hlo : g*v*B < t) (hhi : t < g*v*(B+1)) : 2 ≤ g*v := by
  have h1 : g*1 ≤ g*v := Int.mul_le_mul_of_nonneg_left hv (by omega)
  simp only [Int.mul_one] at h1
  by_cases h : 2 ≤ g*v
  · exact h
  have he : g*v = 1 := by omega
  rw [he] at hlo hhi
  simp only [Int.one_mul] at hlo hhi
  omega

/-- Two distinct denominators with ratio at least two cannot both give
an isolated magnitude in the common open factor-two band. -/
theorem denominator_gap (v1 v2 C1 C2 : Int)
    (hv2 : 1 ≤ v2) (hC : 0 < C1) (hv : 2*v2 ≤ v1)
    (hband : C2 < 2*C1) : v2*C2 < v1*C1 := by
  have ha := Int.mul_lt_mul_of_pos_left hband (show 0 < v2 by omega)
  have hb := Int.mul_le_mul_of_nonneg_right hv (show 0 ≤ C1 by omega)
  rw [← Int.mul_assoc, Int.mul_comm v2 2, Int.mul_assoc] at ha
  rw [Int.mul_assoc] at hb
  omega

/-- At the first rank-two profile the four-leaf band has no integral
reduced denominator compatible with t=10 and v|1089. -/
theorem first_mass_four_band (v : Int) (hv : 1 ≤ v)
    (hlo : 2*v < 10) (hhi : 10 < 3*v) (hdiv : v ∣ 1089) : False := by
  have hv4 : v = 4 := by omega
  subst v
  omega

/-- At the first higher-rank profile t=15, g=2, r=2, the four-leaf
band has no integral v. -/
theorem first_rank_three_four_band (v : Int) (hv : 1 ≤ v)
    (hlo : 10*v < 15) (hhi : 15 < 12*v) : False := by omega

/-- Clearing the positive scalar factors of the geometric-tail bound. -/
theorem internal_threshold (r L W : Int)
    (hr : 0 < r) (hL : 1 ≤ L)
    (h : (r+1)*(L-1) ≤ r*(W-1)) :
    r*W ≥ (r+1)*(L-1)+r := by
  simp only [Int.mul_sub, Int.mul_one] at h ⊢
  omega

#print axioms four_leaf_order
#print axioms three_leaf_rank_two
#print axioms denominator_at_least_two
#print axioms denominator_gap
#print axioms first_mass_four_band
#print axioms first_rank_three_four_band
#print axioms internal_threshold
end ForestLeafMass75
