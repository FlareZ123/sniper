import Std

namespace SignedEndpoint120

/-- The nonterminal lag at the j-th place of the first positive-gap block. -/
def early (a : Nat → Int) (j : Nat) : Int :=
  if j = 0 then 1 - a 0 else 1 + 2 * a (j-1) - a j

/-- The reflected product at this place. -/
def term (a : Nat → Int) (e j : Nat) : Int := a j * early a (e-j)

theorem early_zero (a : Nat → Int) (h : a 0 = 1) : early a 0 = 0 := by
  simp [early, h]

theorem early_succ (a : Nat → Int) (j : Nat) :
    early a (j+1) = 1 + 2*a j - a (j+1) := by simp [early]

theorem term_nonneg {a : Nat → Int} {e j : Nat}
    (ha : ∀ i ≤ e, 0 ≤ a i) (hc : ∀ i ≤ e, 0 ≤ early a i)
    (hj : j ≤ e) : 0 ≤ term a e j := by
  exact Int.mul_nonneg (ha j hj) (hc (e-j) (by omega))

theorem product_one {x y : Int} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxpos : 1 ≤ x) (hp : x*y ≤ 1) : y ≤ 1 := by
  have h := Int.mul_le_mul_of_nonneg_right hxpos hy
  omega

theorem product_zero {x y : Int} (hx : 1 ≤ x) (hy : 0 ≤ y)
    (hp : x*y ≤ 0) : y = 0 := by
  have h := Int.mul_le_mul_of_nonneg_right hx hy
  omega

theorem term_pair_zero {a : Nat → Int} {e i j : Nat}
    (hp : term a e i + term a e j ≤ 1) (hi : 1 ≤ term a e i)
    (hj : 0 ≤ term a e j) : term a e j = 0 := by omega

/-- Every positive entry in the zero-budget case has positive reflected entry. -/
theorem reflect_pos {a : Nat → Int} {e j : Nat}
    (ha : ∀ i ≤ e, 0 ≤ a i) (hc : ∀ i ≤ e, 0 ≤ early a i)
    (hzero : ∀ i ≤ e, term a e i ≤ 0) (hj : j ≤ e)
    (hpos : 1 ≤ a j) : 1 ≤ a (e-j) := by
  have h := hzero j hj
  unfold term at h
  have hz := product_zero hpos (hc (e-j) (by omega)) h
  by_cases he : e-j=0
  · simp [early, he] at hz
    rw [he]
    omega
  · simp [early, he] at hz
    have hp := ha (e-j-1) (by omega)
    omega

theorem positive_early_zero {a : Nat → Int} {e j : Nat}
    (ha : ∀ i ≤ e, 0 ≤ a i) (hc : ∀ i ≤ e, 0 ≤ early a i)
    (hzero : ∀ i ≤ e, term a e i ≤ 0) (hj : j ≤ e)
    (hpos : 1 ≤ a j) : early a j = 0 := by
  have h := reflect_pos ha hc hzero hj hpos
  have hh := hzero (e-j) (by omega)
  unfold term at hh
  rw [show e-(e-j)=j by omega] at hh
  exact product_zero h (hc j hj) hh

/-- If the first nonlinear block consumes the entire one-unit reflection
budget, all blocks of width at least two are impossible. The hypotheses h1--h4
are the exact nonnegative lag tests at offsets 2k+1,...,2k+4 when the
late gaps are zero. -/
theorem no_width_ge_two_full (a : Nat → Int) (e : Nat) (he : 2 ≤ e)
    (ha0 : a 0 = 1)
    (ha : ∀ i ≤ e, 0 ≤ a i) (hc : ∀ i ≤ e, 0 ≤ early a i)
    (hs : ∀ i ≤ e, term a e i ≤ 1)
    (hp : ∀ i j, i ≤ e → j ≤ e → i ≠ j → term a e i + term a e j ≤ 1)
    (h1 : 0 ≤ 4-2*a 1)
    (h2 : 0 ≤ -1-2*a 2-a 1*a 1+6*a 1)
    (h3 : 3 ≤ e → 0 ≤ 1-2*a 3-2*a 1*a 2+3*(2*a 2+a 1*a 1)-4*a 1)
    (h4 : 4 ≤ e → 0 ≤ 1-2*a 4-2*a 1*a 3-a 2*a 2+
      3*(2*a 3+2*a 1*a 2)-2*(2*a 2+a 1*a 1)) : False := by
  have ha1 := ha 1 (by omega)
  have ha2 := ha 2 (by omega)
  have ha1cases : a 1 = 1 ∨ a 1 = 2 := by
    have hne : a 1 ≠ 0 := by intro hz; rw [hz] at h2; omega
    omega
  rcases ha1cases with hA | hA
  · -- a1=1: reflected entry at e-1 is zero, and the term at 1 pays all.
    have hearly1 : early a 1 = 2 := by simp [early, ha0, hA]
    have hlast1 := hs (e-1) (by omega)
    unfold term at hlast1
    rw [show e-(e-1)=1 by omega, hearly1] at hlast1
    have han := ha (e-1) (by omega)
    have hzero1 : a (e-1) = 0 := by omega
    have hce := hc e (by omega)
    have hepos : e ≠ 0 := by omega
    simp [early, hepos, hzero1] at hce
    have hce1 : early a e = 1-a e := by simp [early, hepos, hzero1]
    have hprev : early a (e-1) = 1+2*a (e-2) := by
      have hh : e-1 ≠ 0 := by omega
      simp [early, hh, hzero1, show e-1-1=e-2 by omega]
    have haen := ha (e-2) (by omega)
    have ht1 : term a e 1 = 1+2*a (e-2) := by simp [term, hA, hprev]
    have ht0 : term a e 0 = 1-a e := by simp [term, ha0, hce1]
    have hpair := hp 0 1 (by omega) (by omega) (by decide)
    rw [ht0, ht1] at hpair
    have haen0 : a (e-2) = 0 := by omega
    have hta1 : term a e 1 = 1 := by omega
    have he4 : 4 ≤ e := by
      by_cases hh : 4 ≤ e
      · exact hh
      ·
        have hc : e = 2 ∨ e=3 := by omega
        rcases hc with rfl | rfl <;> simp at hzero1 haen0 <;> omega
    have h2term := hp 1 2 (by omega) (by omega) (by decide)
    rw [hta1] at h2term
    have href2 : 1 ≤ early a (e-2) := by
      have hn : e-2 ≠ 0 := by omega
      have hh := ha (e-2-1) (by omega)
      simp [early, hn, haen0]
      omega
    have ht2 : a 2 = 0 := by
      unfold term at h2term
      have hh := Int.mul_le_mul_of_nonneg_left href2 ha2
      omega
    have h3' := h3 (by omega)
    rw [hA, ht2] at h3'
    have ha3 := ha 3 (by omega)
    have ht3 : a 3 = 0 := by omega
    have h4' := h4 he4
    rw [hA, ht2, ht3] at h4'
    have ha4 := ha 4 (by omega)
    omega
  · -- a1=2: reflected entry at e-1 is exactly one, pays all.
    have hearly1 : early a 1 = 1 := by simp [early, ha0, hA]
    have ht1 := hs 1 (by omega)
    unfold term at ht1
    rw [hA] at ht1
    have hcn := hc (e-1) (by omega)
    have hc0 : early a (e-1) = 0 := by omega
    have hepos : e-1 ≠ 0 := by omega
    simp [early, hepos, show e-1-1=e-2 by omega] at hc0
    have haen := ha (e-2) (by omega)
    have haen1 : 1 ≤ a (e-1) := by omega
    have htlast : term a e (e-1) = a (e-1) := by
      simp [term, show e-(e-1)=1 by omega, hearly1]
    have hlast := hs (e-1) (by omega)
    rw [htlast] at hlast
    have haen0 : a (e-2)=0 := by omega
    have hlast1 : a (e-1)=1 := by omega
    have he4 : 4 ≤ e := by
      by_cases hh : 4 ≤ e
      · exact hh
      ·
        have hc : e=2 ∨ e=3 := by omega
        rcases hc with rfl | rfl <;> simp at hlast1 haen0 <;> omega
    have h2term := hp (e-1) 2 (by omega) (by omega) (by omega)
    rw [htlast, hlast1] at h2term
    have href2 : 1 ≤ early a (e-2) := by
      have hn : e-2 ≠ 0 := by omega
      have hh := ha (e-2-1) (by omega)
      simp [early, hn, haen0]
      omega
    have ht2 : a 2 = 0 := by
      unfold term at h2term
      have hh := Int.mul_le_mul_of_nonneg_left href2 ha2
      omega
    have hc3 := hc 3 (by omega)
    simp [early, ht2] at hc3
    have ha3 := ha 3 (by omega)
    have ha4 := ha 4 (by omega)
    have h4' := h4 he4
    rw [hA, ht2] at h4'
    omega

/-- The zero reflected-product budget also excludes every width >=2,
even with one unit of late-gap mass. The sparse hypothesis is the exact
lag test when the preceding a entries after a0 all vanish. -/
theorem no_width_ge_two_empty (a w : Nat → Int) (e : Nat) (he : 2 ≤ e)
    (ha0 : a 0 = 1)
    (ha : ∀ i ≤ e, 0 ≤ a i) (hc : ∀ i ≤ e, 0 ≤ early a i)
    (hz : ∀ i ≤ e, term a e i ≤ 0)
    (hw : ∀ i ≤ e, 0 ≤ w i ∧ w i ≤ 1)
    (hp : ∀ i j, i ≤ e → j ≤ e → i ≠ j → w i + w j ≤ 1)
    (h1 : 0 ≤ 4-2*a 1-w 1+2*w 0)
    (h2 : 0 ≤ -1-2*a 2-a 1*a 1+6*a 1-w 2+2*w 1)
    (h4 : 4 ≤ e → 0 ≤ 1-2*a 4-2*a 1*a 3-a 2*a 2+
      3*(2*a 3+2*a 1*a 2)-2*(2*a 2+a 1*a 1)-w 4+2*w 3)
    (hsparse : ∀ j, 3 ≤ j → j ≤ e →
      (∀ i, 1 ≤ i → i < j → a i = 0) →
      0 ≤ 1-2*a j-w j+2*w (j-1)) : False := by
  have ha1 := ha 1 (by omega)
  have ha2 := ha 2 (by omega)
  have hw0 := hw 0 (by omega)
  have hw1 := hw 1 (by omega)
  have hw2 := hw 2 (by omega)
  have hcase : a 1 = 0 ∨ a 1 = 3 := by
    by_cases h : a 1 = 0
    · exact Or.inl h
    · have hp := positive_early_zero ha hc hz (j:=1) (by omega) (by omega)
      simp [early, ha0] at hp
      exact Or.inr (by omega)
  rcases hcase with hA | hA
  · rw [hA] at h2
    have hw1one : w 1 = 1 := by omega
    have ha2zero : a 2 = 0 := by omega
    have wzero : ∀ j ≤ e, j ≠ 1 → w j = 0 := by
      intro j hj hne
      have hpj := hp j 1 hj (by omega) hne
      have h := hw j hj
      omega
    have azero : ∀ j, 1 ≤ j → j ≤ e → a j = 0 := by
      intro j
      induction j using Nat.strongRecOn with
      | ind j ih =>
        intro hj1 hje
        by_cases hj : 3 ≤ j
        · have hs := hsparse j hj hje (fun i hi1 hij => ih i hij hi1 (by omega))
          have hwj := wzero j hje (by omega)
          have hwprev := wzero (j-1) (by omega) (by omega)
          have haj := ha j hje
          omega
        · have hh : j=1 ∨ j=2 := by omega
          rcases hh with rfl | rfl
          · exact hA
          · exact ha2zero
    have hlast := azero e (by omega) (by omega)
    have hlastpos := reflect_pos ha hc hz (j:=0) (by omega) (by omega : 1 ≤ a 0)
    simp at hlastpos
    omega
  · rw [hA] at h1 h2
    have hw0one : w 0 = 1 := by omega
    have wzero : ∀ j ≤ e, j ≠ 0 → w j = 0 := by
      intro j hj hne
      have hpj := hp j 0 hj (by omega) hne
      have h := hw j hj
      omega
    have hw1zero := wzero 1 (by omega) (by decide)
    have hw2zero := wzero 2 (by omega) (by decide)
    rw [hw1zero, hw2zero] at h2
    have ha2zero : a 2=0 := by
      by_cases h : a 2=0
      · exact h
      · have hp := positive_early_zero ha hc hz (j:=2) (by omega) (by omega)
        simp [early, hA] at hp
        omega
    have he4 : 4 ≤ e := by
      by_cases hh : 4 ≤ e
      · exact hh
      · have hsmall : e=2 ∨ e=3 := by omega
        rcases hsmall with rfl | rfl
        · have hpos := reflect_pos ha hc hz (j:=0) (by omega) (by omega : 1 ≤ a 0)
          simp at hpos
          omega
        · have hpos := reflect_pos ha hc hz (j:=1) (by omega) (by omega : 1 ≤ a 1)
          simp at hpos
          omega
    have h4' := h4 he4
    rw [hA, ha2zero, wzero 4 he4 (by decide), wzero 3 (by omega) (by decide)] at h4'
    have ha4 := ha 4 he4
    omega

/-- Width one has just two reflected-product possibilities. -/
theorem width_one (a1 F T : Int) (ha1 : 0 ≤ a1) (hc : a1 ≤ 3)
    (hF : F=3-a1) (hT : 0 ≤ T) (hbudget : F+T ≤ 1) :
    (a1=2 ∧ F=1 ∧ T=0) ∨ (a1=3 ∧ F=0 ∧ T ≤ 1) := by omega

/-- In the width-one exceptional case, the two distinct late entries
cannot both be positive. -/
theorem width_one_exception (a1 wprev w0 w1 : Int)
    (ha : a1=3) (h0 : 0 ≤ -w0+2*wprev)
    (h1 : 0 ≤ 4-2*a1-w1+2*w0)
    (hw1 : 0 ≤ w1) (hb : wprev+w0 ≤ 1) : False := by omega

/-- Critical slope sign and final correction in the m=2k two-unit case.
The convolution negative mass is bounded by 32, and for k>=3 the
slope is at least 2^(2k)-2^k-2^(k-s)+1. -/
theorem even_slope (X Y : Int) (hX : 8 ≤ X) (hY : 0 ≤ Y) (hXY : 2*Y ≤ X) :
    32 < X*X-X-Y+1 := by
  have h := Int.mul_le_mul_of_nonneg_right hX (by omega : 0 ≤ X)
  omega

/-- The m=2k+1 case (k>=2) has positive final correction even at
one unit below the critical coefficient. -/
theorem odd_slope (X : Int) (hX : 4 ≤ X) :
    16 < 2*X*X-4*X+4 := by
  have h := Int.mul_le_mul_of_nonneg_right hX (by omega : 0 ≤ X)
  have h' : 4*X ≤ X*X := by simpa using h
  rw [Int.mul_assoc]
  omega

/-- A negative critical entry with nonnegative slope excludes every
terminal at or above the critical terminal. -/
theorem excludes_critical (g slope delta : Int)
    (hg : g < 0) (hs : 0 ≤ slope) (hd : delta ≤ 0) :
    g+delta*slope < 0 := by
  have h := Int.mul_nonpos_of_nonpos_of_nonneg hd hs
  omega

/-- One positive unit of terminal correction covers a bounded critical
deficit, and all lower terminals do as well. -/
theorem final_correction (g slope delta : Int)
    (hs : 0 ≤ slope) (hd : 1 ≤ delta) (hg : 0 ≤ g+slope) :
    0 ≤ g+delta*slope := by
  have h := Int.mul_le_mul_of_nonneg_right hd hs
  omega

#print axioms no_width_ge_two_full
#print axioms no_width_ge_two_empty
#print axioms width_one
#print axioms width_one_exception
#print axioms even_slope
#print axioms odd_slope
#print axioms excludes_critical
#print axioms final_correction

end SignedEndpoint120
