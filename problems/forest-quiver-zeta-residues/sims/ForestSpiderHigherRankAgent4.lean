import Std

namespace ForestSpiderHigherRankAgent4

-- At least two copies beyond the odd-support representative are needed
-- for an odd diagonal pair count.
theorem oddDiagonalExtra (c : Nat) (h : (c * (c-1) / 2) % 2 = 1) :
    c % 2 + 2 <= c := by
  by_cases hc : c <= 1
  · have hh : c = 0 ∨ c = 1 := by omega
    rcases hh with hh | hh
    · subst c; simp at h
    · subst c; simp at h
  · omega

-- For alpha >= 3, the triangular bound stays strictly below 2^alpha-1.
theorem powTwoTriangular (a : Nat) (ha : 3 <= a) :
    a * (a+1) + 2 < 2^(a+1) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : 3 <= a
    · have hp := ih h
      have hm : 2*(a+1) <= a*(a+1) :=
        Nat.mul_le_mul_right (a+1) (by omega)
      have he : (a+1)*(a+2) + 2 = (a*(a+1)+2) + 2*(a+1) := by
        simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm, Nat.mul_comm]
      rw [Nat.pow_succ, he]
      omega
    · have he : a = 2 := by omega
      subst a
      decide

theorem triangularGap (a h : Nat) (ha : 3 <= a)
    (hh : 2^a <= h-1) : a*(a+1)/2 < h-2 := by
  have p := powTwoTriangular a ha
  rw [Nat.pow_succ, Nat.mul_comm (2^a) 2] at p
  have hp : 1 <= 2^a := Nat.one_le_pow _ _ (by decide)
  omega

-- Degree of E and O when even and odd support maxima are distinct.
theorem parityDegreeBound (D ev od E O : Nat)
    (he : ev = 2*E) (ho : od = 2*O+1)
    (hed : ev <= D) (hod : od <= D) (_hne : ev ≠ od) :
    E+O <= D-1 := by omega

theorem oddLiftDegreeBound (a D E O m L : Nat)
    (hm : 1 <= m) (hD : 1 <= D) (hEO : E+O <= D-1)
    (hL : L = a+m*D) :
    2*a+1+2*((m-1)*D+E+O) <= 2*L-1 := by
  have he : (m-1)*D + D = m*D := by
    have h : m-1+1 = m := by omega
    calc
      (m-1)*D + D = (m-1+1)*D := by rw [Nat.add_mul, Nat.one_mul]
      _ = m*D := by rw [h]
  omega

-- The highest mixed-pair term has strictly larger degree than the lifted
-- first block, even after clearing its even unit denominator.
theorem topDegreeStrict (L L2 eps : Nat) (hL2 : 1 <= L2) :
    2*L+3 < 2*L+L2+3+eps := by omega

-- Forced midpoint copies supply enough total arm mass for the degree bound.
theorem forcedMidpointBudget (M h a L L2 eps T : Nat)
    (ha : 3 <= a) (hL2 : a+2 <= L2) (heps : eps <= 1)
    (hh : 5 <= h)
    (hmass : 2*L+2*L2+a+h-5 <= M-1)
    (hT : T < h-2) :
    2*L+L2+5+eps+T < M := by omega

-- Relative base exponents for k>=3 pairs and j>=3 subsets.
theorem laterPairShift (ell k : Nat) (he : 1 <= ell) (hk : 3 <= k) :
    2*ell+1 <= k*ell := by
  have h := Nat.mul_le_mul_right ell hk
  rw [show 3*ell = 2*ell+ell by omega] at h
  omega

theorem higherSubsetShift (f t j k : Nat) (hf : 1 <= f) (_ht : 1 <= t)
    (hj : 3 <= j) (hk : 1 <= k) :
    2*(f*t)+1 <= f*k*((j-2)*(t+1)+t) := by
  have h1 : t+1 <= (j-2)*(t+1) := by
    simpa using Nat.mul_le_mul_right (t+1) (show 1 <= j-2 by omega)
  have h2 : 2*t+1 <= (j-2)*(t+1)+t := by omega
  have h3 := Nat.mul_le_mul_left f h2
  have h4 : f*((j-2)*(t+1)+t) <= f*k*((j-2)*(t+1)+t) := by
    have h5 : f <= f*k := by simpa using Nat.mul_le_mul_left f hk
    exact Nat.mul_le_mul_right _ h5
  have h6 : f*(2*t+1) = 2*(f*t)+f := by
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm]
  omega

-- The less stringent residue separation for linear terms needs no
-- coprimality: f*d >= M > T_alpha.
theorem linearResidueAutomatic (f d M T : Nat) (hf : 1 <= f)
    (hd : M <= f*d) (hT : T < M) : T/f < d := by
  apply (Nat.div_lt_iff_lt_mul (by omega : 0 < f)).2
  rw [Nat.mul_comm]
  omega

#print axioms oddDiagonalExtra
#print axioms powTwoTriangular
#print axioms triangularGap
#print axioms parityDegreeBound
#print axioms oddLiftDegreeBound
#print axioms topDegreeStrict
#print axioms forcedMidpointBudget
#print axioms laterPairShift
#print axioms higherSubsetShift
#print axioms linearResidueAutomatic

end ForestSpiderHigherRankAgent4
