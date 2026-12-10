import Std

namespace DeckPrimeGeneral58

-- All of the variables in this file are integers, including the coprime
-- parametrization u,v,g,h of the two eigenvalue factorizations.
-- The graph and Galois/Fourier arguments are in the companion manuscript.

theorem h_gt_g (u v g h B delta T : Int)
    (hu : 1 ≤ u) (hv : u < v) (hg : 1 ≤ g) (hh : 1 ≤ h)
    (hyx : g*u+3 ≤ h*v)
    (hB : g*h*u*v+h*(v-u)-g*u ≤ B)
    (hdelta : delta = g*u+h*v)
    (hT : T = u*v*(g-h)+u+v)
    (heq : B*T=(v-u)*delta) : g < h := by
  by_cases hlt : g < h
  · exact hlt
  · have hhg : h ≤ g := by omega
    have hgh : 0 ≤ g-h := by omega
    have huv : 0 ≤ u*v := Int.mul_nonneg (by omega) (by omega)
    have hp : 0 ≤ u*v*(g-h) := Int.mul_nonneg huv hgh
    have hTge : u+v ≤ T := by omega
    have hTl : v-u < T := by omega
    have hTpos : 0 < T := by omega
    have hhv2 : 1 ≤ h*v-2 := by
      have hgu := Int.mul_pos (show 0 < g by omega) (show 0 < u by omega)
      omega
    have hm := Int.mul_le_mul_of_nonneg_left hhv2 (show 0 ≤ g by omega)
    have hf : 0 ≤ g*(h*v-2)-h := by grind
    have hgap := Int.mul_nonneg (show 0 ≤ u by omega) hf
    have hBge : delta ≤ B := by grind
    have hdeltaPos : 0 < delta := by
      have hgu := Int.mul_pos (show 0 < g by omega) (show 0 < u by omega)
      have hhv := Int.mul_pos (show 0 < h by omega) (show 0 < v by omega)
      omega
    have h1 := Int.mul_lt_mul_of_pos_right hTl hdeltaPos
    have h2 := Int.mul_le_mul_of_nonneg_right hBge (show 0 ≤ T by omega)
    grind

theorem small_coprime_parameter (u v g h T : Int)
    (hu : 1 ≤ u) (hv : u < v) (hgh : g < h)
    (hT : T=u*v*(g-h)+u+v) (hTpos : 0 < T) :
    u=1 ∧ h=g+1 ∧ T=1 := by
  have hdiff : 1 ≤ h-g := by omega
  have huv : 0 ≤ u*v := Int.mul_nonneg (by omega) (by omega)
  have huv' := Int.mul_le_mul_of_nonneg_left hdiff huv
  have hlt : u*v < u+v := by grind
  have hu1 : u=1 := by
    by_cases h : u=1
    · exact h
    · have h2 : 2 ≤ u := by omega
      have h3 : 3 ≤ v := by omega
      have hp := Int.mul_nonneg (show 0 ≤ u-2 by omega) (show 0 ≤ v-3 by omega)
      grind
  have hdiff1 : h-g=1 := by
    by_cases he : h-g=1
    · exact he
    · have h2 : 2 ≤ h-g := by omega
      have hm := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ v by omega)
      grind
  grind

theorem e0_factor (g v : Int) (hg : 1 ≤ g) (hv : 2 ≤ v)
    (he : (g+1)*(g+1)*v+g*v-g=(v-1)*(g+(g+1)*v)) : v=g+2 := by
  have hfactor : v*(g+1)*(g+2-v)=0 := by grind
  have hpos : 0 < v*(g+1) := Int.mul_pos (by omega) (by omega)
  have hz : v*(g+1)=0 ∨ g+2-v=0 := Int.mul_eq_zero.mp hfactor
  omega

theorem e1_factor (g v : Int) (hg : 1 ≤ g) (hv : 2 ≤ v)
    (he : (g+1)*(g+1)*v-2*g-1=(v-1)*(g+(g+1)*v)) : v=g+1 := by
  have hfactor : (v-g-1)*((g+1)*v-1)=0 := by grind
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ g+1 by omega) (show 0 ≤ v by omega)
  have hpos : 0 < (g+1)*v-1 := by omega
  have hz : v-g-1=0 ∨ (g+1)*v-1=0 := Int.mul_eq_zero.mp hfactor
  omega

-- Integer vertex-count feasibility leaves g=1. The factorization
-- constants 3 and -3 are checked by the kernel, not by a finite search.
theorem e0_integrality (g m : Int) (hg : 1 ≤ g)
    (hm : g*(g+1)*(g+2)*(g*g+3*g+1)=(2*g+1)*m) : g=1 := by
  have hf : 32*(g*(g+1)*(g+2)*(g*g+3*g+1))-3 =
      (2*g+1)*(16*g^4+88*g^3+148*g^2+70*g-3) := by grind
  have hdiv : 3 = (2*g+1)*(32*m-(16*g^4+88*g^3+148*g^2+70*g-3)) := by grind
  let j := 32*m-(16*g^4+88*g^3+148*g^2+70*g-3)
  have hdiv' : 3=(2*g+1)*j := hdiv
  have hj : 0 < j := by
    by_cases hh : 0 < j
    · exact hh
    · have hnon := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*g+1 by omega) (show j ≤ 0 by omega)
      omega
  have hle := Int.mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) (show 0 ≤ 2*g+1 by omega)
  grind

theorem e1_integrality (g m : Int) (hg : 1 ≤ g)
    (hm : g*(g+1)^3*(g+2)=(2*g+1)*m) : g=1 := by
  have hf : 32*(g*(g+1)^3*(g+2))+3 =
      (2*g+1)*(16*g^4+72*g^3+108*g^2+58*g+3) := by grind
  have hdiv : 3 = (2*g+1)*((16*g^4+72*g^3+108*g^2+58*g+3)-32*m) := by grind
  let j := (16*g^4+72*g^3+108*g^2+58*g+3)-32*m
  have hdiv' : 3=(2*g+1)*j := hdiv
  have hj : 0 < j := by
    by_cases hh : 0 < j
    · exact hh
    · have hnon := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*g+1 by omega) (show j ≤ 0 by omega)
      omega
  have hle := Int.mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) (show 0 ≤ 2*g+1 by omega)
  grind

#print axioms h_gt_g
#print axioms small_coprime_parameter
#print axioms e0_factor
#print axioms e1_factor
#print axioms e0_integrality
#print axioms e1_integrality
end DeckPrimeGeneral58
