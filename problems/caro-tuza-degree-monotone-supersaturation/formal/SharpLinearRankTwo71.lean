import Lean

namespace SharpLinearRankTwo71

-- The integer concavity comparisons behind the maximum-cut triangle budget.
-- All graph-to-scalar bridges are proved in the accompanying manuscript.

theorem oddBudget (M k x : Int)
    (h : (k+x)*(M-x) ≤ k*(M+1)) : x*(M-k-x) ≤ k := by
  grind

theorem evenBudget (M k x : Int)
    (h : (k+x)*(M-x-1) ≤ k*(M+1)) : x*(M-k-x-1) ≤ 2*k := by
  grind

theorem oddCollapse (M k x : Int) (_hk : 2 ≤ k) (hM : 2*k+1 ≤ M)
    (hx : 0 ≤ x) (hxk : x ≤ k) (h : x*(M-k-x) ≤ k) :
    x=0 ∨ (M=2*k+1 ∧ (x=1 ∨ x=k)) := by
  by_cases h0 : x=0
  · exact Or.inl h0
  have hx1 : 1 ≤ x := by omega
  have hn := Int.mul_nonneg (show 0 ≤ x-1 by omega) (show 0 ≤ k-x by omega)
  have hm := Int.mul_nonneg hx (show 0 ≤ M-2*k-1 by omega)
  have he : x*(M-k-x) = k+(x-1)*(k-x)+x*(M-2*k-1) := by grind
  have hmx : M-2*k-1 ≤ x*(M-2*k-1) := by
    have hh := Int.mul_le_mul_of_nonneg_right hx1 (show 0 ≤ M-2*k-1 by omega)
    simpa using hh
  have hMeq : M=2*k+1 := by omega
  have hz : (x-1)*(k-x)=0 := by omega
  rcases Int.mul_eq_zero.mp hz with h1|h2
  · exact Or.inr ⟨hMeq, Or.inl (by omega)⟩
  · exact Or.inr ⟨hMeq, Or.inr (by omega)⟩

theorem evenCollapse (M k x : Int) (_hk : 2 ≤ k) (hM : 2*k+4 ≤ M)
    (hxk : x ≤ k+2) (h : x*(M-k-x-1) ≤ 2*k) :
    x≤1 ∨ (M=2*k+4 ∧ x=k+2) := by
  by_cases h1 : x≤1
  · exact Or.inl h1
  have hx2 : 2 ≤ x := by omega
  by_cases hh : x ≤ k+1
  · have hn := Int.mul_nonneg (show 0 ≤ x-2 by omega) (show 0 ≤ k+1-x by omega)
    have hm := Int.mul_nonneg (show 0 ≤ x by omega) (show 0 ≤ M-2*k-4 by omega)
    have he : x*(M-k-x-1) = 2*(k+1)+(x-2)*(k+1-x)+x*(M-2*k-4) := by grind
    omega
  · have hx : x=k+2 := by omega
    have hMeq : M=2*k+4 := by
      by_cases hn : M=2*k+4
      · exact hn
      · have hm : 2 ≤ M-2*k-3 := by omega
        have hp := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ k+2 by omega)
        rw [hx] at h
        have he : M-k-(k+2)-1=M-2*k-3 := by omega
        rw [he] at h
        omega
    exact Or.inr ⟨hMeq,hx⟩

theorem oddMissingBudget (M x j m : Int) (h : x=m+j*(j+1)) :
    M-j-m=M-x+j*j := by grind

theorem evenMissingBudget (M x j m : Int) (h : x+1=m+j*j) :
    M-j-m=M-x-1+j*(j-1) := by grind

theorem evenLargeGap (k : Int) :
    k*((2*k+4)+1)-(2*k+2)*((2*k+4)-(k+2)-1)=k-2 := by grind

theorem evenCoreSizes (x j m : Int) (hx : x≤1) (hj : 0≤j) (hm : 0≤m)
    (h : x+1=m+j*j) : j=0 ∨ j=1 := by
  by_cases h1 : j≤1
  · omega
  · have hj2 : 2 ≤ j := by omega
    have hp := Int.mul_le_mul_of_nonneg_right hj2 hj
    omega

theorem untouchedProduct (u v : Int) (hu : 1≤u) (hv : 1≤v) :
    u+v-1≤u*v := by
  have hp := Int.mul_nonneg (show 0≤u-1 by omega) (show 0≤v-1 by omega)
  grind

theorem oddUntouchedGap (u v y : Int) (hy : 0<y) (hu : 2*y+1≤u) (hv : 2≤v) :
    y<u*v := by
  have hp := Int.mul_le_mul_of_nonneg_left hv (show 0≤u by omega)
  omega

theorem balancedOpenGap (M k : Int) (hk : 2≤k) (hM : 2*k+4≤M) :
    M+k < (2*M-2*k+1)*(M-k) := by
  have hp := Int.mul_le_mul_of_nonneg_right (show 2≤2*M-2*k by omega) (show 0≤M-k by omega)
  have he : (2*M-2*k+1)*(M-k)=(2*M-2*k)*(M-k)+(M-k) := by grind
  omega

theorem evenDefectCount (M k m e iB eB : Int)
    (hB : iB+eB≤2*m+2*eB) (heB : eB≤e) :
    (M+1)*k+m*((M+1)-(k+m)-4)+e*((M+1)-4)
      ≤ (M+1)*(k+m+e)-2*(iB+eB)-m*(k+m) := by grind

theorem evenDefectsVanish (M k m e : Int) (hk : 2≤k) (hM : 2*k+4≤M)
    (hm : 0≤m) (hm1 : m≤1) (he : 0≤e)
    (h : (M+1)*k+m*((M+1)-(k+m)-4)+e*((M+1)-4)≤(M+1)*k) :
    m=0 ∧ e=0 := by
  have hb : 1≤(M+1)-(k+m)-4 := by omega
  have hc : 1≤(M+1)-4 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hb hm
  have h2 := Int.mul_le_mul_of_nonneg_left hc he
  simp at h1 h2
  omega

#print axioms oddBudget
#print axioms evenBudget
#print axioms oddCollapse
#print axioms evenCollapse
#print axioms oddMissingBudget
#print axioms evenMissingBudget
#print axioms evenLargeGap
#print axioms evenCoreSizes
#print axioms untouchedProduct
#print axioms oddUntouchedGap
#print axioms balancedOpenGap
#print axioms evenDefectCount
#print axioms evenDefectsVanish
end SharpLinearRankTwo71
