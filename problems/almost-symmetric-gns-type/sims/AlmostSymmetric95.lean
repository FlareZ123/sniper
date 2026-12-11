import Std

/-! Logical and arithmetic cores of the Bhardwaj–Cisto proof.
The structural generator classification and standard one-dimensional
numerical-semigroup theorems are handled in the accompanying manuscript. -/
namespace AlmostSymmetric95

abbrev NS := Nat → Prop

def PF (T : NS) (p : Nat) : Prop :=
  ¬ T p ∧ ∀ s, 0 < s → T s → T (p+s)

def Double (T : NS) (F n : Nat) : Prop := n ≤ F ∧ ¬ T n ∧ ¬ T (F-n)

/-- Every gap is dominated by a pseudo-Frobenius gap. -/
theorem dominated_by_pf (T : NS) (F : Nat) (zeroT : T 0)
    (addT : ∀ a b, T a → T b → T (a+b))
    (cofinite : ∀ n, F < n → T n) :
    ∀ n, ¬ T n → ∃ p, PF T p ∧ n ≤ p ∧ T (p-n) := by
  intro n hn
  have aux : ∀ k n, n+k=F → ¬ T n → ∃ p, PF T p ∧ n ≤ p ∧ T (p-n) := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro n hsum hn
      by_cases hp : PF T n
      · exact ⟨n,hp,Nat.le_refl _,by simpa using zeroT⟩
      · unfold PF at hp
        have hs : ∃ s, 0 < s ∧ T s ∧ ¬ T (n+s) := by
          apply Classical.byContradiction
          intro h
          apply hp
          refine ⟨hn, ?_⟩
          intro s hs ht
          apply Classical.byContradiction
          intro hh
          exact h ⟨s,hs,ht,hh⟩
        obtain ⟨s,hs,ht,hgap⟩ := hs
        have hbound : n+s ≤ F := by
          apply Classical.byContradiction
          intro h
          exact hgap (cofinite (n+s) (by omega))
        obtain ⟨p,hpf,hpge,hmem⟩ := ih (k-s) (by omega) (n+s) (by omega) hgap
        refine ⟨p,hpf,by omega,?_⟩
        have he : p-n=(p-(n+s))+s := by omega
        rw [he]
        exact addT _ _ hmem ht
  have hbound : n ≤ F := by
    apply Classical.byContradiction
    intro h
    exact hn (cofinite n (by omega))
  exact aux (F-n) n (by omega) hn

/-- If the only PF gaps are F and F-1, all paired gaps lie immediately
 after members, and are dominated by F-1. -/
theorem adjacent_pf_double (T : NS) (F n : Nat)
    (coverage : ∀ x, ¬ T x → ∃ p, PF T p ∧ x ≤ p ∧ T (p-x))
    (only : ∀ p, PF T p → p=F ∨ p=F-1)
    (h : Double T F n) : T (n-1) ∧ T (F-n-1) ∧ n ≤ F-1 := by
  obtain ⟨hle,hn,hn'⟩ := h
  obtain ⟨p,hp,hpn,hmem⟩ := coverage n hn
  have hp' : p=F-1 := by
    rcases only p hp with hF | hF
    · subst p; exact False.elim (hn' hmem)
    · exact hF
  obtain ⟨q,hq,hqn,hmem'⟩ := coverage (F-n) hn'
  have hq' : q=F-1 := by
    rcases only q hq with hF | hF
    · subst q; have he : F-(F-n)=n := by omega
      rw [he] at hmem'; exact False.elim (hn hmem')
    · exact hF
  subst p; subst q
  have he : F-1-(F-n)=n-1 := by omega
  have he' : F-1-n=F-n-1 := by omega
  rw [he] at hmem'; rw [he'] at hmem
  exact ⟨hmem',hmem,hpn⟩

/-- A gap-slice profile with unique maximum has a full height for any
 index whose reflected index is in the axial semigroup. -/
theorem ordinary_gap_full_height (L : Nat → Nat) (F n : Nat)
    (h : n ≤ F) (cap : L n ≤ L F) (reflection_zero : L (F-n)=0)
    (subadd : L (n+(F-n)) ≤ L n+L (F-n)) : L n=L F := by
  have he : n+(F-n)=F := by omega
  rw [he,reflection_zero] at subadd
  omega

/-- Two mirrored nonempty slices have a double gap exactly when their
 heights sum to more than the maximum height. -/
theorem double_interval (K A B : Nat) (ha : A ≤ K) (hb : B ≤ K)
    (hk : 0 < K) :
    (∃ y, y < A ∧ y ≤ K-1 ∧ K-1-y < B) ↔ K < A+B := by
  constructor
  · rintro ⟨y,hy,hy',hz⟩
    omega
  · intro hs
    refine ⟨A-1, ?_, ?_, ?_⟩ <;> omega

/-- If every double gap must occur only at the top of its slice (because
 the transverse unit belongs to the semigroup), at most one is possible. -/
theorem double_interval_top (K A B : Nat) (ha : A ≤ K) (hb : B ≤ K)
    (hk : 0 < K)
    (top : ∀ y, y < A → y ≤ K-1 → K-1-y < B → y+1=A) : A+B ≤ K+1 := by
  apply Classical.byContradiction
  intro h
  have hsum : K+1 < A+B := by omega
  have ht := top (A-2) (by omega) (by omega) (by omega)
  omega

/-- At height 2b, two paired indices of height at most b cannot yield a
 double gap, independent of all remaining numerical-semigroup data. -/
theorem no_double_at_twice (b A B : Nat) (ha : A ≤ b) (hb : B ≤ b)
    (y : Nat) (hy : y < A) (_hy' : y ≤ 2*b-1) : ¬ (2*b-1-y < B) := by omega

/-- An adjacent-PF numerical semigroup with paired heights b and
 maximum c<2b cannot have two distinct paired indices if each top gap
 is PF and all paired indices are dominated by F-1. -/
theorem paired_indices_collapse (T : NS) (F b : Nat)
    (hb : 0<b)
    (D : Nat → Prop) (L : Nat → Nat)
    (hlast : L (F-1)=b)
    (hD : ∀ n, D n → D (F-n) ∧ n ≤ F-1 ∧ T (F-1-n))
    (hPF : ∀ n, D n → ∀ s, 0<s → T s → L (n+s) ≤ b-1) :
    ∀ n, D n → n=F-1 := by
  intro n hn
  obtain ⟨_,hnle,hs⟩ := hD n hn
  apply Classical.byContradiction
  intro hne
  have hp := hPF n hn (F-1-n) (by omega) hs
  have he : n+(F-1-n)=F-1 := by omega
  rw [he] at hp
  rw [hlast] at hp
  omega

#print axioms dominated_by_pf
#print axioms adjacent_pf_double
#print axioms ordinary_gap_full_height
#print axioms double_interval
#print axioms double_interval_top
#print axioms no_double_at_twice
#print axioms paired_indices_collapse

end AlmostSymmetric95
