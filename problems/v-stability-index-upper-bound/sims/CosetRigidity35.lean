import Std

theorem four_corners (P Q s t : Int)
    (hs : 0 ≤ s ∧ s < P) (ht : 0 ≤ t ∧ t < Q)
    (hS : ¬ s ≤ P-3) (hT : ¬ t ≤ Q-3) :
    (s=P-2 ∨ s=P-1) ∧ (t=Q-2 ∨ t=Q-1) := by omega

theorem carry_last_two (P a : Int) (hp : P≥4)
    (ha : 1≤a) (h3 : 3*a≤P) : 0<a ∧ a<P ∧ 0<2*a ∧ 2*a<P := by omega

theorem defect_level (oldGain shiftGain newGain d oldSum newSum : Int)
    (hd : d>0) (hSum : newSum=oldSum-d*shiftGain)
    (hDef : newSum-d*(newGain+1)+1≤oldSum-3*d+1)
    (hUpper : newGain+shiftGain≤3)
    (hNotThree : newGain+shiftGain≠3)
    (hLevel : oldGain=newGain+shiftGain) :
    oldGain=2 ∧ newSum-d*(newGain+1)+1=oldSum-3*d+1 := by
  have hge : newGain+shiftGain≥2 := by
    by_cases hn : newGain+shiftGain≥2
    · exact hn
    · have hl : newGain+shiftGain≤1 := by omega
      have hp : d*(newGain+shiftGain)≤d*1 := Int.mul_le_mul_of_nonneg_left hl (by omega)
      rw [Int.mul_add] at hp
      rw [Int.mul_add] at hDef
      omega
  have he : newGain+shiftGain=2 := by omega
  have hprod := congrArg (fun x : Int => d*x) he
  simp only [Int.mul_add] at hprod hDef ⊢
  omega

theorem translated_carry_predecessor (P Q a b H S T : Int)
    (hp : 0<a ∧ a<P) (hq : 0≤b ∧ b<Q)
    (hS : S=P-a+H*P) (hT : T=Q-1-b) :
    S-1=P-1-a+H*P ∧ T=Q-1-b := by omega

theorem strict_convex_max (x y z a b c : Int)
    (hx : x≥0) (hy : y≥0) (hz : z>0) (hxy : x+y<z)
    (ha : a≥0) (hb : b≥0) (hc : c>0)
    (hle : z*c≤x*a+y*b) : c<a ∨ c<b := by
  by_cases h : c<a ∨ c<b
  · exact h
  · have h1 : a≤c := by omega
    have h2 : b≤c := by omega
    have h3 := Int.mul_le_mul_of_nonneg_left h1 hx
    have h4 := Int.mul_le_mul_of_nonneg_left h2 hy
    have h5 := Int.mul_lt_mul_of_pos_right hxy hc
    rw [Int.add_mul] at h5
    omega

theorem bad_gain_contra (gamma g : Int) (hg : g=gamma+1) (hle : g≤gamma) : False := by omega

theorem add_no_wrap_cap (d a rho : Int) (hd : d>0)
    (hr : 0≤rho ∧ rho<d) (ha : 0≤a ∧ a≤rho) :
    0≤rho-a ∧ rho-a<d := by omega

#print axioms four_corners
#print axioms carry_last_two
#print axioms defect_level
#print axioms translated_carry_predecessor
#print axioms strict_convex_max
#print axioms bad_gain_contra
#print axioms add_no_wrap_cap
