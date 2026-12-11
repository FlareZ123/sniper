import Std

namespace PseudoMatricial114

/-- The source middle-conductor interval is exactly this family. -/
def Family (m n : Nat) : Prop := n = 0 ∨ (m ≤ n ∧ n ≤ 2*m-3) ∨ 2*m-1 ≤ n

theorem middle_family (S : Nat → Prop) (m F h : Nat)
    (hm : 0 < m) (h0 : S 0) (hSm : S m)
    (hmin : ∀ n, 0 < n → n < m → ¬ S n)
    (hmF : m ≤ F) (hFbound : F < 2*m) (hF : ¬ S F)
    (hhalf : F = 2*h)
    (hpseudo : ∀ x, x ≤ F → ¬ S x → x ≠ h → S (F-x))
    (htail : ∀ n, F < n → S n) :
    m = h+1 ∧ 3 ≤ m ∧ F = 2*m-2 ∧ ∀ n, S n ↔ Family m n := by
  have hlt : h < m := by omega
  have hmF' : m < F := by
    apply Classical.byContradiction
    intro he
    have heq : m = F := by omega
    exact hF (heq ▸ hSm)
  have hh : 2 ≤ h := by omega
  have hi : ¬ S (h-1) := hmin _ (by omega) (by omega)
  have hs : S (h+1) := by
    have hs' := hpseudo (h-1) (by omega) hi (by omega)
    have he : F-(h-1)=h+1 := by omega
    simpa [he] using hs'
  have hme : m=h+1 := by
    apply Classical.byContradiction
    intro hne
    have hh1 : h+1 < m := by omega
    exact hmin _ (by omega) hh1 hs
  refine ⟨hme, by omega, by omega, ?_⟩
  intro n
  unfold Family
  constructor
  · intro hn
    by_cases hz : n=0
    · exact Or.inl hz
    · have hnm : m≤n := by
        apply Classical.byContradiction
        intro hc
        exact hmin _ (by omega) (by omega) hn
      have hnF : n≠F := fun he => hF (he ▸ hn)
      omega
  · rintro (rfl | ⟨hn1,hn2⟩ | hn)
    · exact h0
    · have hx : ¬ S (F-n) := hmin _ (by omega) (by omega)
      have hs' := hpseudo (F-n) (by omega) hx (by omega)
      have he : F-(F-n)=n := by omega
      simpa [he] using hs'
    · exact htail _ (by omega)

/-- Converse: the explicit family is an additive monoid. -/
theorem family_closed (m x y : Nat) (hm : 3 ≤ m)
    (hx : Family m x) (hy : Family m y) : Family m (x+y) := by
  rcases hx with rfl | ⟨hx1,hx2⟩ | hx
  · simpa using hy
  · rcases hy with rfl | ⟨hy1,hy2⟩ | hy
    · exact Or.inr (Or.inl ⟨by omega,by omega⟩)
    · exact Or.inr (Or.inr (by omega))
    · exact Or.inr (Or.inr (by omega))
  · exact Or.inr (Or.inr (by omega))

/-- The exact exponent test for the explicit weighted cyclotomic basis.
    Omit residue m-1; the maximal basis weight is 2*m-1.
    All coordinates at residue m-1 have that weight as their maximum. -/
def WeightTest (m n : Nat) : Prop :=
  n % m = 0 ∨
    (0 < n % m ∧ n % m ≤ m-3 ∧ m + n % m ≤ n) ∨
    (m-2 ≤ n % m ∧ 2*m-1 ≤ n)

theorem weightTest_iff_family (m n : Nat) (hm : 3 ≤ m) :
    WeightTest m n ↔ Family m n := by
  unfold WeightTest Family
  have hp : 0 < m := by omega
  have hr : n%m < m := Nat.mod_lt n hp
  constructor
  · rintro (h0 | ⟨h1,h2,h3⟩ | ⟨h1,h2⟩)
    · by_cases hn : n=0
      · exact Or.inl hn
      · have hd : m ∣ n := Nat.dvd_of_mod_eq_zero h0
        obtain ⟨q,hq⟩ := hd
        have hqpos : 0 < q := by
          apply Classical.byContradiction
          intro hh
          have he : q=0 := by omega
          simp [he] at hq
          exact hn hq
        by_cases hqo : q=1
        · simp [hqo] at hq
          exact Or.inr (Or.inl ⟨by omega,by omega⟩)
        · have hq2 : 2 ≤ q := by omega
          have hmul := Nat.mul_le_mul_left m hq2
          exact Or.inr (Or.inr (by omega))
    · by_cases hn : 2*m-1 ≤ n
      · exact Or.inr (Or.inr hn)
      · have hnm : m≤n := by omega
        have he : n = m + (n-m) := by omega
        have hsub : n-m<m := by omega
        have hmod : n%m=n-m := by
          calc
            n%m = (m+(n-m))%m := congrArg (fun x => x%m) he
            _ = n-m := by simp [Nat.mod_eq_of_lt hsub]
        exact Or.inr (Or.inl ⟨hnm,by omega⟩)
    · exact Or.inr (Or.inr h2)
  · rintro (rfl | ⟨hn1,hn2⟩ | hn)
    · exact Or.inl (Nat.zero_mod _)
    · have he : n = m+(n-m) := by omega
      have hsub : n-m<m := by omega
      have hmod : n%m=n-m := by
        calc
          n%m = (m+(n-m))%m := congrArg (fun x => x%m) he
          _ = n-m := by simp [Nat.mod_eq_of_lt hsub]
      by_cases hz : n%m=0
      · exact Or.inl hz
      · exact Or.inr (Or.inl ⟨by omega,by omega,by omega⟩)
    · by_cases hz : n%m=0
      · exact Or.inl hz
      · by_cases hi : n%m≤m-3
        · exact Or.inr (Or.inl ⟨by omega,hi,by omega⟩)
        · exact Or.inr (Or.inr ⟨by omega,hn⟩)

/-- The source lower-bound obstruction: m-2 consecutive positive members
    immediately precede the last gap, uniformly in m. -/
theorem lower_run (m d : Nat) (hm : 3 ≤ m) (_hd : 1 ≤ d) (hd' : d ≤ m-2) :
    ¬ Family m (2*m-2) ∧ ∀ j, 1 ≤ j → j ≤ d → Family m (2*m-2-j) := by
  constructor
  · unfold Family
    omega
  · intro j hj hjd
    unfold Family
    omega

/-- The diagonal basis omits the largest Apéry residue.  The only change
    to its power-integrality test is the threshold at that residue. -/
def AperyTest (m : Nat) (w : Nat → Nat) (n : Nat) : Prop := w (n%m) ≤ n

def OmitTest (m : Nat) (w : Nat → Nat) (rstar wsecond n : Nat) : Prop :=
  if n%m = rstar then wsecond ≤ n else w (n%m) ≤ n

theorem omitTest_exact_iff (m F rstar wsecond : Nat) (w : Nat → Nat)
    (hm : 0 < m) (hrstar : F%m = rstar)
    (hmax : w rstar = F+m) (hsecond : wsecond ≤ w rstar)
    (htail : ∀ n, F<n → AperyTest m w n) :
    (∀ n, OmitTest m w rstar wsecond n ↔ AperyTest m w n) ↔ F<wsecond := by
  constructor
  · intro he
    have hF : ¬ AperyTest m w F := by
      unfold AperyTest
      rw [hrstar,hmax]
      omega
    have ho : ¬ OmitTest m w rstar wsecond F := fun h => hF ((he F).mp h)
    unfold OmitTest at ho
    simp [hrstar] at ho
    omega
  · intro hs n
    unfold OmitTest AperyTest
    split
    · rename_i hres
      rw [hres]
      by_cases hn : F<n
      · have ht := htail n hn
        unfold AperyTest at ht
        rw [hres] at ht
        omega
      · omega
    · rfl

/-- The last complete block before the Frobenius gap contains one number
    from each residue other than the gap residue. -/
theorem preceding_residue (m F r : Nat) (hm : 0<m) (hF : m≤F)
    (hr : r<m) (hne : r ≠ F%m) :
    ∃ n, F-m<n ∧ n<F ∧ n%m=r := by
  have hrem : F%m<m := Nat.mod_lt F hm
  have hbase : F = F/m*m + F%m := by
    simpa [Nat.mul_comm, Nat.add_comm] using (Nat.mod_add_div F m).symm
  by_cases hlt : r<F%m
  · let n := F/m*m+r
    have hmod : n%m=r := by
      simp [n, Nat.mod_eq_of_lt hr]
    exact ⟨n,by dsimp [n]; omega,by dsimp [n]; omega,hmod⟩
  · have hq : 0<F/m := Nat.div_pos hF hm
    let n := (F/m-1)*m+r
    have hprod : (F/m-1)*m + m = F/m*m := by
      calc
        (F/m-1)*m+m = ((F/m-1)+1)*m := by rw [Nat.add_mul, Nat.one_mul]
        _ = F/m*m := by congr 1; omega
    have hmod : n%m=r := by
      simp [n, Nat.mod_eq_of_lt hr]
    exact ⟨n,by dsimp [n]; omega,by dsimp [n]; omega,hmod⟩

#print axioms middle_family
#print axioms family_closed
#print axioms weightTest_iff_family
#print axioms lower_run
#print axioms omitTest_exact_iff
#print axioms preceding_residue
end PseudoMatricial114
