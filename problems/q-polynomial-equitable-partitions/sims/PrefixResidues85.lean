import Std

set_option warningAsError true
namespace PrefixResidues85

variable {A : Type}

-- Unordered pairs with multiplicity; works without decidable equality.
def PairEq (a b c d : A) : Prop := (a=c ∧ b=d) ∨ (a=d ∧ b=c)

theorem pair_cancel (a b c : A) (h : PairEq a b b c) : a=c := by
  rcases h with h | h <;> grind

theorem pair_scalar (a b c : A) (h : PairEq a b c c) : a=c ∧ b=c := by
  rcases h with h | h <;> grind

-- A two-step gap compared to a consecutive pair forces adjacent equality.
theorem two_gap_collapse (a b c d : A)
    (h : PairEq a c c d) (hb : b=d) : a=b := by
  have ha := pair_cancel a c d h
  exact ha.trans hb.symm

-- Two-step equalities generate the alternating prefix, including M=0.
theorem alternating_prefix (f : Nat → A) (M : Nat)
    (hbase : f 1=f 3)
    (hstep : ∀ i, 1<=i → i<=M → f (i+1)=f (i+3)) :
    ∀ i, 1<=i → i<=M+3 → f i = (if i%2=1 then f 1 else f 2) := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hmax
    by_cases h1 : i=1
    · subst i; simp
    by_cases h2 : i=2
    · subst i; simp
    have h3 : 3<=i := by omega
    have he : f (i-2)=f i := by
      by_cases hh : i=3
      · subst i; simpa using hbase
      · have ht := hstep (i-3) (by omega) (by omega)
        have e1 : i-3+1=i-2 := by omega
        have e2 : i-3+3=i := by omega
        simpa [e1,e2] using ht
    have hf := ih (i-2) (by omega) (by omega) (by omega)
    have hp : (i-2)%2=i%2 := by omega
    rw [hp] at hf
    exact he.symm.trans hf

-- An adjacent equality anywhere in an alternating interval merges its colors.
theorem adjacent_merges (f : Nat → A) (M i : Nat)
    (hbase : f 1=f 3)
    (hstep : ∀ j, 1<=j → j<=M → f (j+1)=f (j+3))
    (hi : 1<=i) (hj : i+1<=M+3) (h : f i=f (i+1)) : f 1=f 2 := by
  have h0 := alternating_prefix f M hbase hstep i hi (by omega)
  have h1 := alternating_prefix f M hbase hstep (i+1) (by omega) hj
  by_cases hp : i%2=1
  · have hq : (i+1)%2≠1 := by omega
    rw [ite_eq_left hp] at h0
    rw [ite_eq_right hq] at h1
    exact h0.symm.trans (h.trans h1)
  · have hq : (i+1)%2=1 := by omega
    rw [ite_eq_right hp] at h0
    rw [ite_eq_left hq] at h1
    exact h1.symm.trans (h.symm.trans h0)

-- If the colors are different then a longer sheet-minimum tail is impossible.
theorem unequal_colors_no_tail (f : Nat → A) (M L : Nat)
    (hm : M<=L) (hbase : f 1=f 3)
    (hstep : ∀ j, 1<=j → j<=M → f (j+1)=f (j+3))
    (htail : ∀ j, M<j → j<=L → f j=f (j+1))
    (hne : f 1≠f 2) : L=M := by
  apply Classical.byContradiction
  intro h
  have hlt : M+1<=L := by omega
  have h := htail (M+1) (by omega) hlt
  exact hne (adjacent_merges f M (M+1) hbase hstep (by omega) (by omega) h)

-- Contiguous adjacent equalities extend an already constant prefix.
theorem constant_tail (f : Nat → A) (B L : Nat) (c : A)
    (hbase : f B=c)
    (hstep : ∀ j, B<=j → j<L → f j=f (j+1)) :
    ∀ i, B<=i → i<=L → f i=c := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hil
    by_cases h : i=B
    · subst i; exact hbase
    have hb : B<=i-1 := by omega
    have hprev := ih (i-1) (by omega) hb (by omega)
    have hnext := hstep (i-1) hb (by omega)
    have he : i-1+1=i := by omega
    rw [he] at hnext
    exact hnext.symm.trans hprev

-- Scalar-vs-mixed shift comparisons propagate the common residue from grade 1.
theorem scalar_prefix (f : Nat → A) (M : Nat)
    (hbase : f 1=f 2)
    (hstep : ∀ i, 1<=i → i<=M → f (i+1)=f (i+2)) :
    ∀ i, 1<=i → i<=M+2 → f i=f 1 := by
  apply constant_tail f 1 (M+2) (f 1) rfl
  intro j hj hmax
  by_cases h : j=1
  · subst j; exact hbase
  have h := hstep (j-1) (by omega) (by omega)
  have e1 : j-1+1=j := by omega
  have e2 : j-1+2=j+1 := by omega
  simpa [e1,e2] using h

-- A first scalar grade cannot jump over the mixed-prefix interval.
theorem first_scalar_bound (M L s : Nat)
    (hs : 1<=s ∧ s<=L) (hm : M<=L)
    (hcover : ∀ i, 1<=i → i<=L → i<=M ∨ s<=i) : s<=M+1 := by
  apply Classical.byContradiction
  intro h
  have hML : M+1<=L := by omega
  have hh := hcover (M+1) (by omega) hML
  omega

-- If the principal energy diagonal gap is a multiple of n, it is extreme.
theorem diagonal_extreme (n r eta : Int)
    (hn : 0<n) (hr : 0<=r ∧ r<n)
    (he : -r<=eta ∧ eta<=r) (hd : n ∣ r-eta) :
    eta=r ∨ eta=r-n := by
  obtain ⟨q,hq⟩ := hd
  have h0 : 0<=r-eta := by omega
  have h2 : r-eta<2*n := by omega
  have hq0 : 0<=q := by
    apply Classical.byContradiction
    intro h
    have hp := Int.mul_neg_of_pos_of_neg hn (show q<0 by omega)
    omega
  have hq2 : q<2 := by
    apply Classical.byContradiction
    intro h
    have hp := Int.mul_le_mul_of_nonneg_left (show 2<=q by omega) (show 0<=n by omega)
    omega
  have hc : q=0 ∨ q=1 := by omega
  rcases hc with h | h <;> simp [h] at hq <;> omega

#print axioms pair_cancel
#print axioms pair_scalar
#print axioms two_gap_collapse
#print axioms alternating_prefix
#print axioms adjacent_merges
#print axioms unequal_colors_no_tail
#print axioms constant_tail
#print axioms scalar_prefix
#print axioms first_scalar_bound
#print axioms diagonal_extreme
end PrefixResidues85
