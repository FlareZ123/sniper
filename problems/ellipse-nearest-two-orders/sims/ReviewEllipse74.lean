import Std

-- Algebra over rationals, not only integral circle points.
theorem root_gap_identity (k sx cx sp cp : Rat)
    (hx : sx*sx + cx*cx = 1) (hp : sp*sp + cp*cp = 1)
    (hz : cx = k*cp) :
    sx*sx - 9*k*k*sp*sp = 1 - 9*k*k + 8*k*k*cp*cp := by
  grind

theorem upper_cluster_far (R s c : Rat) (h : s*s+c*c=1) :
    R*(1+s)*(1+s)+c*c-4*(R*s*s+c*c)
      = (1-s)*(R*(1+3*s)-3*(1+s)) := by grind

theorem upper_cluster_near (R s c : Rat) (h : s*s+c*c=1) :
    R*(1-s)*(1-s)+c*c-4*(R*s*s+c*c)
      = (1+s)*((R-3)-3*(R-1)*s) := by grind

theorem major_tip_difference (R s c : Rat) :
    R*(1+s)*(1+s)+c*c-(R*(1-s)*(1-s)+c*c)=4*R*s := by grind

theorem cubic_degenerate (s : Rat) : 3*(-s)+(3*s-4*s*s*s) = -4*s*s*s := by grind

#print axioms root_gap_identity
#print axioms upper_cluster_far
#print axioms upper_cluster_near
#print axioms major_tip_difference
#print axioms cubic_degenerate

-- Polynomial identities proving the normal-chord lower bound.
theorem normal_factor (z : Rat) :
    4*z*z*z - 27*(z-1)*(z-1) = (z-3)*(z-3)*(4*z-3) := by grind

theorem normal_inequality (z : Rat) (hz : 3/4 <= z) :
    27*(z-1)*(z-1) <= 4*z*z*z := by
  have hsq : 0 <= (z-3)*(z-3) := by
    by_cases h : 0 <= z-3
    · exact Rat.mul_nonneg h h
    · have hneg : 0 <= -(z-3) := by grind
      have hp := Rat.mul_nonneg hneg hneg
      grind
  have hlin : 0 <= 4*z-3 := by grind
  have hp := Rat.mul_nonneg hsq hlin
  rw [← normal_factor] at hp
  grind

theorem ratio_factor (s : Rat) :
    64*s*s - 9*(s+1)*(s+1)*(s+1) = (3-s)*(9*s*s-10*s-3) := by grind

theorem ratio_inequality (s : Rat) (h2 : 2 <= s) (h3 : s <= 3) :
    9*(s+1)*(s+1)*(s+1) <= 64*s*s := by
  have hq : 0 <= 9*s*s-10*s-3 := by
    have hs : 0 <= s := by grind
    have h := Rat.mul_nonneg hs (show 0 <= s-2 by grind)
    grind
  have hp := Rat.mul_nonneg (show 0 <= 3-s by grind) hq
  rw [← ratio_factor] at hp
  grind

theorem perimeter_rational_compare : (99:Nat)^2*2 < 81^2*3 := by decide

-- A finite cyclic-distance lemma. All comparisons are relative to the
-- chosen chord length d. Rotating a cyclic list lets its first endpoint be 0.
def adj (n i j : Nat) : Prop :=
    i+1=j ∨ j+1=i ∨ (i=0 ∧ j=n-1) ∨ (j=0 ∧ i=n-1)

def diag (n i j : Nat) : Prop := i ≠ j ∧ ¬ adj n i j

def strictEar (n : Nat) (D : Nat → Nat → Rat) (b : Nat) : Prop :=
    b<n ∧ ∀ j k, j<n → k<n → adj n b j → diag n b k → D b j < D b k

theorem minimum_diagonal_ear (n k : Nat) (D : Nat → Nat → Rat) (d : Rat)
    (hn : 5 ≤ n) (hk : 2 ≤ k) (hk' : k+2 ≤ n)
    (hs : ∀ i j, D i j = D j i)
    (hmin : ∀ i j, i<n → j<n → diag n i j → d ≤ D i j)
    (hA : (∀ i, 0<i → i<k → D 0 i < d) ∨
           (∀ i, k<i → i<n → D 0 i < d))
    (hC : (∀ i, 0<i → i<k → D k i < d) ∨
           (∀ i, k<i → i<n → D k i < d)) :
    ∃ b, strictEar n D b := by
  rcases hA with ha | ha
  · have ke : k=2 := by
      by_cases hkne : k=2
      · exact hkne
      have hm := hmin 0 2 (by omega) (by omega) (by unfold diag adj; omega)
      have hl := ha 2 (by omega) (by omega)
      grind
    subst k
    have hb0 := ha 1 (by omega) (by omega)
    have hb2 : D 2 1 < d := by
      rcases hC with hc | hc
      · exact hc 1 (by omega) (by omega)
      · have hm := hmin 2 (n-1) (by omega) (by omega) (by unfold diag adj; omega)
        have hl := hc (n-1) (by omega) (by omega)
        grind
    refine ⟨1, by omega, ?_⟩
    intro j l hj hl haj hdl
    have hm := hmin 1 l (by omega) hl hdl
    have hcases : j=0 ∨ j=2 := by unfold adj at haj; omega
    rcases hcases with h | h <;> subst j
    · have hsym := hs 1 0
      grind
    · have hsym := hs 1 2
      grind
  · have ke : k=n-2 := by
      by_cases hkne : k=n-2
      · exact hkne
      have hm := hmin 0 (n-2) (by omega) (by omega) (by unfold diag adj; omega)
      have hl := ha (n-2) (by omega) (by omega)
      grind
    have hb0 := ha (n-1) (by omega) (by omega)
    have hbk : D k (n-1) < d := by
      rcases hC with hc | hc
      · have hm := hmin k 1 (by omega) (by omega) (by unfold diag adj; omega)
        have hl := hc 1 (by omega) (by omega)
        grind
      · exact hc (n-1) (by omega) (by omega)
    refine ⟨n-1, by omega, ?_⟩
    intro j l hj hl haj hdl
    have hm := hmin (n-1) l (by omega) hl hdl
    have hcases : j=0 ∨ j=k := by unfold adj at haj; omega
    rcases hcases with h | h <;> subst j
    · have hsym := hs (n-1) 0
      grind
    · have hsym := hs (n-1) k
      grind

#print axioms normal_factor
#print axioms normal_inequality
#print axioms ratio_factor
#print axioms ratio_inequality
#print axioms perimeter_rational_compare
#print axioms minimum_diagonal_ear
