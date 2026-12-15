import Lean

namespace RepeatedPrimeRigidity112

-- All scalar claims here are exact rational/integer statements. The
-- Fourier/conductor reductions and finite average identities are analytic.
theorem opposite_two_roots (a c u v k : Rat) (huv : u ≠ v) (hk : k ≠ 0)
    (hu : (a+u)*(c-k*u)=0) (hv : (a+v)*(c-k*v)=0) :
    (a = -u ∧ c = k*v) ∨ (a = -v ∧ c = k*u) := by
  grind

theorem affine_indicator (u v k j : Rat) (a c : Rat) (huv : u ≠ v)
    (hk : k ≠ 0) (hu : (a+u)*(c-k*u)=0) (hv : (a+v)*(c-k*v)=0)
    (hmean : u=(u-v)*j) :
    ∃ i : Rat, (i=0 ∨ i=1) ∧
      a=(u-v)*(i-j) ∧ c=k*(u-v)*(i+j-1) := by
  rcases opposite_two_roots a c u v k huv hk hu hv with h | h
  · refine ⟨0,Or.inl rfl,?_,?_⟩ <;> grind
  · refine ⟨1,Or.inr rfl,?_,?_⟩ <;> grind

theorem skew_orientation (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0)
    (hs : a+b=1 ∨ a+b= -1) (hd : a-b=1 ∨ a-b= -1) : False := by
  rcases hs with hs | hs <;> rcases hd with hd | hd <;> grind

theorem inverse_integer_bound (s : Rat) (d : Int) (h : s*(d : Rat)=1) :
    -1 ≤ s ∧ s ≤ 1 := by
  have hd : d ≠ 0 := by
    intro hz
    rw [hz] at h
    grind
  by_cases hp : 0 < d
  · have hdp : 1 ≤ d := by omega
    have hdp' : (1 : Rat) ≤ (d : Rat) := by exact_mod_cast hdp
    have hsp : 0 < s := by
      apply Classical.byContradiction
      intro hn
      have hm := Rat.mul_le_mul_of_nonneg_left (show s ≤ 0 by grind) (show 0 ≤ (d : Rat) by grind)
      grind
    have hmul := Rat.mul_le_mul_of_nonneg_left hdp' (show 0 ≤ s by grind)
    grind
  · have hdn : d ≤ -1 := by omega
    have hdn' : (d : Rat) ≤ ((-1 : Int) : Rat) := Rat.intCast_le_intCast.mpr hdn
    have hdn'' : (d : Rat) ≤ -1 := by simpa using hdn'
    have hsn : s < 0 := by
      apply Classical.byContradiction
      intro hn
      have hm := Rat.mul_le_mul_of_nonneg_left (show (d : Rat) ≤ 0 by grind) (show 0 ≤ s by grind)
      grind
    have hmul := Rat.mul_le_mul_of_nonneg_left (show 1 ≤ -(d : Rat) by grind)
      (show 0 ≤ -s by grind)
    grind

theorem equal_mean_formula (a b i j m : Rat) (hDiff : a-b=1)
    (hm1 : m=a*(i-j)) (hm2 : m=b*(i+j-1)) :
    m=(1/2-j)*(1-(a+b)*(a+b))/2 := by
  have hi : i=(1/2)+(a+b)*(j-1/2) := by grind
  rw [hi] at hm1
  grind

theorem delta_orientation (a b i j m : Rat) (d : Int)
    (hDiff : a-b=1) (hInt : (a+b)*(d : Rat)=1)
    (hj : j ≤ 1/2) (hm1 : m=a*(i-j)) (hm2 : m=b*(i+j-1))
    (hmneg : m<0) : False := by
  have hs := inverse_integer_bound (a+b) d hInt
  have he := equal_mean_formula a b i j m hDiff hm1 hm2
  have hsq : 0 ≤ 1-(a+b)*(a+b) := by
    have hh := Rat.mul_nonneg (show 0 ≤ 1-(a+b) by grind) (show 0 ≤ 1+(a+b) by grind)
    grind
  have hh := Rat.mul_nonneg (show 0 ≤ 1/2-j by grind) hsq
  grind

-- Equality and strictness gates for the no-QR support budget.
theorem common_block_equality (D phi q r : Int) (hp : 1 ≤ phi)
    (hd : D+1 ≤ 2*phi) (hq : 0 < q) (hr : q+2 ≤ r)
    (heq : phi*(q+r-2)+1 = q*D+r-1) :
    2*phi=D+1 ∧ (phi=1 ∨ r=q+2) := by
  have h1 := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ 2*phi-D-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ phi-1 by omega) (show 0 ≤ r-q-2 by omega)
  have he : phi*(q+r-2)+1-(q*D+r-1) = q*(2*phi-D-1)+(phi-1)*(r-q-2) := by grind
  have hz1 : q*(2*phi-D-1)=0 := by omega
  have hz2 : (phi-1)*(r-q-2)=0 := by omega
  rcases Int.mul_eq_zero.mp hz1 with hq0 | hd0
  · omega
  rcases Int.mul_eq_zero.mp hz2 with hphi0 | hr0 <;> omega

theorem strict_middle_extra (H D phi q r : Int) (hD : 1 ≤ D)
    (hphi : 0 ≤ phi) (hH : H+1 ≤ 2*phi) (hr : q+2 ≤ r) :
    H-D < (r-q)*phi := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) hphi
  omega

theorem strict_high_extra (E H D q r : Int) (hD : 1 ≤ D) (hH : 1 ≤ H)
    (hE : 3*H ≤ E) (hr : q+2 ≤ r) :
    H-D < (r-q)*(E-H) := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) (show 0 ≤ E-H by omega)
  omega

theorem common_power_exception (p L : Int) (hp : 3 ≤ p) (hL : 1 ≤ L)
    (hEq : 2*((p-1)*L)=p*L+1) : p=3 ∧ L=1 := by
  have he : (p-2)*L=1 := by grind
  have h1 : 1 ≤ p-2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ L by omega)
  have hn := Int.mul_le_mul_of_nonneg_left hL (show 0 ≤ p-2 by omega)
  omega

#print axioms opposite_two_roots
#print axioms affine_indicator
#print axioms skew_orientation
#print axioms inverse_integer_bound
#print axioms equal_mean_formula
#print axioms delta_orientation
#print axioms common_block_equality
#print axioms strict_middle_extra
#print axioms strict_high_extra
#print axioms common_power_exception

end RepeatedPrimeRigidity112
