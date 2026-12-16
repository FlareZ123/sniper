import Std
namespace MixedTarget18
set_option maxHeartbeats 0

theorem thresholds :
    (604142609023658664069905426797711925265971726928:Nat)>48*201^7 ∧
    13413576695470557606>6*201^6 ∧
    438729741450>16*55^3 ∧
    2488589544741300>48*55^7 ∧
    266783135710*51^6>6*53^12 := by decide

theorem clean_residue_count (s n : Int) (hs : 53 ≤ s) (hn : n ≤ 23) :
    29 ≤ s-1-n := by omega

theorem slope_nonzero (M a I : Int) (hM : 3 ≤ M) (ha : 1 ≤ a ∧ a ≤ M-1)
    (hI : I=0 ∨ I=1) : (2*M-1)*I-a ≠ 0 := by
  rcases hI with h|h <;> subst I <;> simp <;> omega

theorem weight_gap (k x y i j : Int) (h : x+2 ≤ y) (hi : 0 ≤ i ∧ i ≤ 1) (hj : 0 ≤ j ∧ j ≤ 1) :
    k-y+1+j < k-x+1+i := by omega

theorem primitive_gap (M p A B C : Int) (hM : 1 ≤ M) (hp : 3 ≤ p)
    (hB : 0 ≤ B) (hC : 0 ≤ C) (hA : 16*p*M^2*B < A)
    (hAC : 48*p^2*M^5*C < A) :
    4*M*B + 24*p^2*M^4*C < 2*A := by
  have hM2 : 0 ≤ M*M := Int.mul_nonneg (by omega) (by omega)
  have hM3 : 0 ≤ M^3 := by
    have H := Int.mul_nonneg hM2 (show 0 ≤ M by omega)
    grind
  have hM4 : 0 ≤ M^4 := by
    have H := Int.mul_nonneg hM3 (show 0 ≤ M by omega)
    grind
  have hp2 : 0 ≤ p*p := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0 ≤ (16*p*M-4)*M*B := by
    have H := Int.mul_nonneg (show 0 ≤ 16*p*M-4 by
      have hpM := Int.mul_nonneg (show 0 ≤ p-3 by omega) (show 0 ≤ M-1 by omega)
      grind) (show 0 ≤ M by omega)
    exact Int.mul_nonneg H hB
  have h2 : 0 ≤ 24*p*p*M^4*(2*M-1)*C := by
    have hpp : 0 ≤ 24*p*p := by grind
    exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hpp hM4) (by omega)) hC
  grind

#print axioms thresholds
#print axioms clean_residue_count
#print axioms slope_nonzero
#print axioms weight_gap
#print axioms primitive_gap
end MixedTarget18
