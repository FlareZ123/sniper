import Std
namespace MixedZero18
set_option maxHeartbeats 0

-- Weighted progression with the last point included or excluded.
theorem progression_expand (d t R x delta : Int) (h : delta=0 ∨ delta=1) :
  2*(t+delta)*(d*t+R-x)-d*(t+delta)*(t+delta-1)
    = d*t^2+(2*(R-x)+d)*t+2*delta*(R-x) := by
  rcases h with h|h <;> subst delta <;> grind

theorem error_scale (p M m K : Int) (hp : 0 < p) (hM : 0 ≤ M)
    (hm : m=p*M) (hK : p ≤ K) :
    m^3 ≤ p^2*M^3*K := by
  have hM2 : 0 ≤ M*M := Int.mul_nonneg hM hM
  have hM3 : 0 ≤ M^3 := by
    have := Int.mul_nonneg hM2 hM
    grind
  have hP2 : 0 ≤ p*p := Int.mul_nonneg (by omega) (by omega)
  have H : 0 ≤ p*p*M^3 := Int.mul_nonneg hP2 hM3
  have H' : 0 ≤ p^2*M^3 := by
    have he : p*p*M^3=p^2*M^3 := by grind
    rwa [he] at H
  have J := Int.mul_le_mul_of_nonneg_left hK H'
  have he : p^2*M^3*p=m^3 := by rw [hm]; grind
  rwa [he] at J

theorem low_k_two_p (p : Int) (hp : 3 ≤ p) : p < (p-1)*(p+2) := by
  have H : 0 ≤ p*(p-3) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem thresholds :
    (604142609023658664069905426797711925265971726928:Nat)>40*201^7 ∧
    13413576695470557606>5*201^6 ∧
    438729741450>16*55^3 ∧
    2488589544741300>40*55^7 ∧
    266783135710*51^6>5*53^12 := by decide

#print axioms progression_expand
#print axioms error_scale
#print axioms low_k_two_p
#print axioms thresholds
end MixedZero18
