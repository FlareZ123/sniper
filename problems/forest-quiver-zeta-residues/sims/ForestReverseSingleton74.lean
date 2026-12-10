import Std

/-! Exact algebra and strict windows for S=D<T, P=L=1.
    Uses the previous short-inner certificate for the binary count budget. -/
namespace ForestReverseSingleton74

-- X=x^S, C=x^(M-b), D=x^(M-a), so CDX=x^(2M).
-- XC=x^(M+a) and XD=x^(M+b).
theorem factor_competitor (X C D : Int) :
    (1-X)*(1-X*C*D)+X*(1-C)*(1-D) = (1-X*C)*(1-X*D) := by
  grind

-- The exact paired term has the same numerator as the earlier orientation.
theorem paired_term (C X U : Int) :
    (1-C*U)*(1-X*U)-U*(1-X)*(1-C) = (1-U)*(1-C*X*U) := by
  grind

-- E=g forces the whole opposite outer chain inside S.
theorem entire_gap_window (b bR S T g v : Nat)
    (hb : 0 < b) (hgb : b+g ≤ bR) (hv : b+v = bR)
    (hT : T=S+g) (h2 : 2*bR < T) :
    bR < S ∧ v < S ∧ g < S := by omega

-- Every correction from the paired right terms starts beyond S.
theorem right_margins (S B bR bj c M v : Nat)
    (hc : 0 < c) (hb : bR < B) (hjb : bj ≤ bR)
    (hM : M=S+B+c) (hj : 0 < bj) (hv : 0 < v) :
    S < M-bj ∧ S < M-B+bj ∧ S < S+v := by omega

-- When R=2, B1<S and the isolated competitor correction occurs at B1.
theorem isolated_correction (a b S T B1 B c M g : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hS : S=a+b) (hT : T=S+g) (hg : b+g < B1)
    (h2 : 2*B1 ≤ T) (hB : B1 ≤ B) (hM : M=S+B+c) :
    B1 < S ∧ B1 < M-a ∧ B1 < 2*M ∧ B1 < M+b := by omega

-- The same count budget holds with R in place of L.
theorem binary_budget (R Q g d v B1 S T M f I : Nat)
    (hR : 2 ≤ R) (hg : 0 < g) (hd : 0 < d) (hf : 0 < f)
    (hv : v=g+(R-2)*d) (hvB : v < B1) (hB : B1 < M)
    (hT : T=S+g) (hS : S < M) (hgM : g < M)
    (hQ : Q*B1 < T) (hdB : d ≤ B1) (hM : M=f*d)
    (hI : I=R+Q+1) : I ≤ 4*f := by
  have hRprod : (R-2)*d < f*d := by omega
  have hR' := (Nat.mul_lt_mul_right hd).mp hRprod
  have hp := Nat.mul_le_mul_left Q hdB
  have h2 : (2*f)*d = 2*(f*d) := by rw [Nat.mul_assoc]
  have hQprod : Q*d < (2*f)*d := by omega
  have hQ' := (Nat.mul_lt_mul_right hd).mp hQprod
  omega

#print axioms factor_competitor
#print axioms paired_term
#print axioms entire_gap_window
#print axioms right_margins
#print axioms isolated_correction
#print axioms binary_budget
end ForestReverseSingleton74
