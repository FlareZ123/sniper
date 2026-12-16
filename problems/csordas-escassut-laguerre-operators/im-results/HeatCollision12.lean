import Std

-- Algebraic identities for the subcritical Gaussian conjugation and moving
-- side formulas. The analytic heat, winding and Rouché arguments are separate.
theorem moving_exponent (b t s : Rat) :
    b * (s + 2*t*b) - t*b*b = b*s + t*b*b := by grind

theorem gaussian_time (g t a s : Rat)
    (ha : a*(1+4*g*t)=t) (hs : s=1-4*g*a) : a=t*s := by grind

theorem gaussian_time_pos (g t a s : Rat)
    (ht : 0<t) (ha : a*(1+4*g*t)=t) (hs : s=1-4*g*a)
    (hg : 0<=g) : 0<a ∧ 0<s := by
  have hp : 0 < 1+4*g*t := by
    have h := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)<=4) hg) (Rat.le_of_lt ht)
    grind
  have hapos : 0<a := by
    by_cases hn : 0<a
    · exact hn
    · have h := Rat.mul_nonneg (by grind : 0<= -a) (Rat.le_of_lt hp)
      grind
  have hts := gaussian_time g t a s ha hs
  have hsp : 0<s := by
    by_cases hn : 0<s
    · exact hn
    · have h := Rat.mul_nonneg (Rat.le_of_lt ht) (by grind : 0<= -s)
      grind
  exact ⟨hapos,hsp⟩

theorem top_pair (v d : Rat) (hd : d*v= -1) : 2*v*d = -2 := by grind

theorem negative_gap (B T r : Rat) (hB : 0<B) (hT : 0<T)
    (hr : 0<=r) : 0 < B*(r+T) := by
  exact Rat.mul_pos hB (by grind)

theorem gap_mass (B T r d : Rat) (hB : 0<B) (hT : 0<T)
    (hr : 0<=r) (he : d*B*(r+T)=T) : 0<d ∧ d*B<=1 := by
  have hgap : 0<r+T := by grind
  have hd : 0<d := by
    by_cases hn : 0<d
    · exact hn
    · have h := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0<= -d) (Rat.le_of_lt hB)) (Rat.le_of_lt hgap)
      grind
  have h := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hd) (Rat.le_of_lt hB)) hr
  have hle : d*B<=1 := by
    by_cases hn : d*B<=1
    · exact hn
    · have h' := Rat.mul_pos (by grind : 0<d*B-1) hT
      grind
  exact ⟨hd,hle⟩

#print axioms moving_exponent
#print axioms gaussian_time
#print axioms gaussian_time_pos
#print axioms top_pair
#print axioms negative_gap
#print axioms gap_mass
