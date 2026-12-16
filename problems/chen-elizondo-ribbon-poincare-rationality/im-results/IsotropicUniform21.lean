import Std
namespace IsotropicUniform21

-- h is the dimension on a thickening of length n; w is the image in
-- the first Cartier layer of a section on a thickening of length n+1.
def Layered (h w : Nat → Nat → Nat) : Prop :=
  (∀ j, h 0 j = 0) ∧ (∀ n j, h (n+1) j = w n j + h n (j+1))
def Descending (w : Nat → Nat → Nat) : Prop :=
  ∀ n j, w (n+1) j ≤ w n j

theorem desc_le (w : Nat → Nat → Nat) (hw : Descending w)
    {a b : Nat} (hab : a ≤ b) (j : Nat) : w b j ≤ w a j := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    rw [he]
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · exact Nat.le_trans (hw b j) (ih (by omega))

-- A decreasing sequence of natural numbers attains its minimum.
theorem stabilize (w : Nat → Nat → Nat) (hw : Descending w) (j : Nat) :
    ∃ k, ∀ n, k ≤ n → w n j = w k j := by
  classical
  have aux : ∀ b : Nat, ∀ k, w k j ≤ b → ∃ t, ∀ n, t ≤ n → w n j = w t j := by
    intro b
    induction b with
    | zero =>
      intro k hk
      refine ⟨k, ?_⟩
      intro n hn
      have := desc_le w hw hn j
      omega
    | succ b ih =>
      intro k hk
      by_cases h : ∃ t, k ≤ t ∧ w t j ≤ b
      · obtain ⟨t, _, ht⟩ := h
        exact ih t ht
      · refine ⟨k, ?_⟩
        intro n hn
        have hu := desc_le w hw hn j
        have hn' : ¬ w n j ≤ b := fun hnb => h ⟨n, hn, hnb⟩
        omega
  exact aux (w 0 j) 0 (Nat.le_refl _)

-- Finite many starting exponents can be stabilized at a common thickness.
theorem finite_stabilize (w : Nat → Nat → Nat) (hw : Descending w) (r : Nat) :
    ∃ K, ∀ j, j < r → ∀ n, K ≤ n → w n j = w K j := by
  induction r with
  | zero => exact ⟨0, by omega⟩
  | succ r ih =>
    obtain ⟨K, hK⟩ := ih
    obtain ⟨T, hT⟩ := stabilize w hw r
    refine ⟨max K T, ?_⟩
    intro j hj n hn
    have hk : K ≤ max K T := Nat.le_max_left _ _
    have ht : T ≤ max K T := Nat.le_max_right _ _
    by_cases h : j < r
    · exact (hK j h n (Nat.le_trans hk hn)).trans (hK j h _ hk).symm
    · have he : j = r := by omega
      subst j
      exact (hT n (Nat.le_trans ht hn)).trans (hT _ ht).symm

theorem periodic_reduce (f : Nat → Nat) (r : Nat)
    (hp : ∀ j, f (j+r) = f j) (j : Nat) : f j = f (j % r) := by
  have aux : ∀ q a, f (a+r*q) = f a := by
    intro q
    induction q with
    | zero => intro a; simp
    | succ q ih =>
      intro a
      rw [Nat.mul_succ, ← Nat.add_assoc, hp, ih]
  calc
    f j = f (j%r+r*(j/r)) := by rw [Nat.mod_add_div]
    _ = f (j%r) := aux _ _

theorem uniform_stabilize (w : Nat → Nat → Nat) (hw : Descending w)
    (r : Nat) (hr : 0 < r) (hp : ∀ n j, w n (j+r) = w n j) :
    ∃ K, ∀ n j, K ≤ n → w n j = w K j := by
  obtain ⟨K, hK⟩ := finite_stabilize w hw r
  refine ⟨K, ?_⟩
  intro n j hn
  calc
    w n j = w n (j%r) := periodic_reduce (w n) r (hp n) j
    _ = w K (j%r) := hK _ (Nat.mod_lt _ hr) _ hn
    _ = w K j := (periodic_reduce (w K) r (hp K) j).symm

-- For finitely many thicknesses, critical density supplies one cutoff.
theorem finite_cutoff (h g : Nat → Nat → Nat)
    (he : ∀ n, ∃ J, ∀ j, J ≤ j → h n j = g n j) (K : Nat) :
    ∃ J, ∀ n, n ≤ K → ∀ j, J ≤ j → h n j = g n j := by
  induction K with
  | zero =>
    obtain ⟨J,hJ⟩ := he 0
    refine ⟨J, ?_⟩
    intro n hn j hj
    have : n=0 := by omega
    subst n
    exact hJ j hj
  | succ K ih =>
    obtain ⟨J,hJ⟩ := ih
    obtain ⟨T,hT⟩ := he (K+1)
    refine ⟨max J T, ?_⟩
    intro n hn j hj
    by_cases h : n ≤ K
    · exact hJ n h j (Nat.le_trans (Nat.le_max_left _ _) hj)
    · have : n=K+1 := by omega
      subst n
      exact hT j (Nat.le_trans (Nat.le_max_right _ _) hj)

-- Core theorem: fixed-thickness eventual genericity upgrades to a cutoff
-- uniform in *all* thicknesses. The only lower bound is semicontinuity.
theorem all_thicknesses_generic (h w g v : Nat → Nat → Nat)
    (hh : Layered h w) (hg : Layered g v) (hw : Descending w)
    (hv : Descending v) (r : Nat) (hr : 0 < r)
    (hp : ∀ n j, v n (j+r) = v n j)
    (hlower : ∀ n j, g n j ≤ h n j)
    (he : ∀ n, ∃ J, ∀ j, J ≤ j → h n j = g n j) :
    ∃ J, ∀ n j, J ≤ j → h n j = g n j := by
  obtain ⟨K,hK⟩ := uniform_stabilize v hv r hr hp
  obtain ⟨J,hJ⟩ := finite_cutoff h g he (K+1)
  have pref : ∀ n, n ≤ K → ∀ j, J ≤ j → w n j = v n j := by
    intro n hn j hj
    have h1 := hJ (n+1) (by omega) j hj
    have h2 := hJ n (by omega) (j+1) (by omega)
    rw [hh.2, hg.2, h2] at h1
    omega
  have bound : ∀ n j, J ≤ j → w n j ≤ v n j := by
    intro n j hj
    by_cases hn : n ≤ K
    · rw [pref n hn j hj]
      exact Nat.le_refl _
    · have hd := desc_le w hw (show K ≤ n by omega) j
      rw [pref K (Nat.le_refl _) j hj] at hd
      rw [hK n j (by omega)]
      exact hd
  refine ⟨J, ?_⟩
  intro n
  induction n with
  | zero => intro j _; rw [hh.1, hg.1]
  | succ n ih =>
    intro j hj
    have hu := bound n j hj
    have heq := ih (j+1) (by omega)
    have hl := hlower (n+1) j
    rw [hh.2, hg.2, heq] at hl ⊢
    omega

-- One full period of generic leading layers has a constant total increment.
def block (v : Nat → Nat → Nat) (K j : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => v K j + block v K (j+1) d

theorem dimension_periodic (g v : Nat → Nat → Nat) (hg : Layered g v)
    (r : Nat) (hp : ∀ n j, v n (j+r) = v n j) :
    ∀ n j, g n (j+r) = g n j := by
  intro n
  induction n with
  | zero => intro j; rw [hg.1, hg.1]
  | succ n ih =>
    intro j
    rw [hg.2, hg.2, hp]
    have hj : j+r+1 = j+1+r := by omega
    rw [hj, ih]

theorem stable_block (g v : Nat → Nat → Nat) (hg : Layered g v)
    (K : Nat) (hs : ∀ n j, K ≤ n → v n j = v K j) (n : Nat)
    (hn : K ≤ n) : ∀ d j,
    g (n+d) j = block v K j d + g n (j+d) := by
  intro d
  induction d with
  | zero => intro j; simp [block]
  | succ d ih =>
    intro j
    rw [show n+(d+1)=(n+d)+1 by omega, hg.2, hs (n+d) j (by omega), ih (j+1)]
    simp only [block]
    have he : j+1+d=j+(d+1) := by omega
    rw [he]
    omega

theorem generic_increment (g v : Nat → Nat → Nat) (hg : Layered g v)
    (K r : Nat) (hs : ∀ n j, K ≤ n → v n j = v K j)
    (hp : ∀ n j, v n (j+r) = v n j) (n j : Nat) (hn : K ≤ n) :
    g (n+r) j = block v K j r + g n j := by
  rw [stable_block g v hg K hs n hn r j, dimension_periodic g v hg r hp]

-- Finite initial (possibly exceptional) exponents only contribute a stable
-- constant to the long-thickening dimensions. This transfers the increment.
theorem stable_prefix_transfer (h w : Nat → Nat → Nat) (hh : Layered h w)
    (J K r c : Nat)
    (hs : ∀ j, j < J → ∀ n, K ≤ n → w n j = w K j)
    (htail : ∀ n, K ≤ n → h (n+r) J = c + h n J) :
    ∀ n, K+J ≤ n → h (n+r) 0 = c + h n 0 := by
  have aux : ∀ d, d ≤ J → ∀ n, K+d ≤ n →
      h (n+r) (J-d) = c + h n (J-d) := by
    intro d
    induction d with
    | zero => intro _ n hn; simpa using htail n (by omega)
    | succ d ih =>
      intro hd n hn
      have hnd : K+d ≤ n-1 := by omega
      have h0 : 0 < n := by omega
      have he : J-(d+1)+1 = J-d := by omega
      have hj : J-(d+1) < J := by omega
      have hi := ih (by omega) (n-1) hnd
      have hfirst := hs (J-(d+1)) hj (n-1+r) (by omega)
      have hsecond := hs (J-(d+1)) hj (n-1) (by omega)
      have hleft : h (n+r) (J-(d+1)) = w K (J-(d+1)) + h (n-1+r) (J-d) := by
        calc
          h (n+r) (J-(d+1)) = h ((n-1+r)+1) (J-(d+1)) := by congr 1; omega
          _ = _ := by rw [hh.2, hfirst, he]
      have hright : h n (J-(d+1)) = w K (J-(d+1)) + h (n-1) (J-d) := by
        calc
          h n (J-(d+1)) = h ((n-1)+1) (J-(d+1)) := by congr 1; omega
          _ = _ := by rw [hh.2, hsecond, he]
      rw [hleft, hright, hi]
      omega
  intro n hn
  have := aux J (Nat.le_refl _) n hn
  simpa using this

-- Full abstract conclusion, with no bound on the thickness or start index.
theorem eventual_increment (h w g v : Nat → Nat → Nat)
    (hh : Layered h w) (hg : Layered g v) (hw : Descending w)
    (hv : Descending v) (r : Nat) (hr : 0 < r)
    (hp : ∀ n j, v n (j+r) = v n j)
    (hlower : ∀ n j, g n j ≤ h n j)
    (he : ∀ n, ∃ J, ∀ j, J ≤ j → h n j = g n j) :
    ∃ T c, ∀ n, T ≤ n → h (n+r) 0 = c + h n 0 := by
  obtain ⟨J,hJ⟩ := all_thicknesses_generic h w g v hh hg hw hv r hr hp hlower he
  obtain ⟨K,hK⟩ := uniform_stabilize v hv r hr hp
  obtain ⟨L,hL⟩ := finite_stabilize w hw J
  let M := max K L
  let c := block v K J r
  refine ⟨M+J,c, ?_⟩
  apply stable_prefix_transfer h w hh J M r c
  · intro j hj n hn
    have hl : L ≤ M := Nat.le_max_right _ _
    exact (hL j hj n (Nat.le_trans hl hn)).trans (hL j hj M hl).symm
  · intro n hn
    rw [hJ (n+r) J (Nat.le_refl _), hJ n J (Nat.le_refl _)]
    exact generic_increment g v hg K r hK hp n J (Nat.le_trans (Nat.le_max_left _ _) hn)

theorem eventual_second_difference (f : Nat → Nat) (r T c : Nat)
    (h : ∀ n, T ≤ n → f (n+r) = c+f n) (n : Nat) (hn : T ≤ n) :
    f (n+r+r) + f n = 2*f (n+r) := by
  rw [h (n+r) (by omega)]
  have := h n hn
  omega

#print axioms stabilize
#print axioms uniform_stabilize
#print axioms finite_cutoff
#print axioms all_thicknesses_generic
#print axioms stable_block
#print axioms generic_increment
#print axioms stable_prefix_transfer
#print axioms eventual_increment
#print axioms eventual_second_difference
end IsotropicUniform21
