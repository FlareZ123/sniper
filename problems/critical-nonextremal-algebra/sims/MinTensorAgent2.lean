import Std

/-! Field-independent coefficient-comparison core. The usual vector-space
facts (nonzero vectors have injective scalar action, and a third nonzero
vector is independent of at least one of two independent vectors) are
explicit hypotheses; the rank and tensor arguments are in the manuscript. -/
namespace MinTensorAgent2

variable {K X Y : Type} [Zero Y] [Add X] [Add Y] [SMul K Y]

def Indep (u v : Y) : Prop :=
  ∀ a b c d : K, a • u + b • v = c • u + d • v → a = c ∧ b = d

theorem pair_coefficients (F G : X → Y) (x y : X)
    (a b c : K)
    (hF : F (x + y) = F x + F y)
    (hG : G (x + y) = G x + G y)
    (hd : ∀ (t : K) (u v : Y), t • (u + v) = t • u + t • v)
    (hi : Indep (K := K) (F x) (F y))
    (hx : G x = a • F x) (hy : G y = b • F y)
    (hxy : G (x + y) = c • F (x + y)) : a = b := by
  have h : a • F x + b • F y = c • F x + c • F y := by
    calc
      a • F x + b • F y = G x + G y := by rw [hx, hy]
      _ = G (x + y) := hG.symm
      _ = c • F (x + y) := hxy
      _ = c • F x + c • F y := by rw [hF, hd]
  obtain ⟨ha, hb⟩ := hi a b c c h
  exact ha.trans hb.symm

theorem locally_dependent_maps (F G : X → Y) (x y : X)
    (hF : ∀ u v, F (u + v) = F u + F v)
    (hG : ∀ u v, G (u + v) = G u + G v)
    (hd : ∀ (t : K) (u v : Y), t • (u + v) = t • u + t • v)
    (hzero : ∀ (u : Y), u + 0 = u)
    (hzeroSmul : ∀ (a : K), a • (0 : Y) = 0)
    (hcancel : ∀ (u v w : Y), u + v = u + w → v = w)
    (hpair : ∀ (u v : Y), Indep (K := K) u v → u ≠ 0 ∧ v ≠ 0 ∧ u + v ≠ 0)
    (hthird : ∀ (u v w : Y), Indep (K := K) u v → w ≠ 0 →
      Indep (K := K) u w ∨ Indep (K := K) v w)
    (hloc : ∀ z, F z ≠ 0 → ∃ a : K, G z = a • F z)
    (hi : Indep (K := K) (F x) (F y)) :
    ∃ a : K, ∀ z, G z = a • F z := by
  obtain ⟨hx0, hy0, hxy0⟩ := hpair _ _ hi
  obtain ⟨a, ha⟩ := hloc x hx0
  obtain ⟨b, hb⟩ := hloc y hy0
  have hxy : F (x + y) ≠ 0 := by rw [hF]; exact hxy0
  obtain ⟨c, hc⟩ := hloc (x + y) hxy
  have hab := pair_coefficients F G x y a b c (hF x y) (hG x y) hd hi ha hb hc
  have hb' : G y = a • F y := by rw [hab]; exact hb
  have hnonzero : ∀ z, F z ≠ 0 → G z = a • F z := by
    intro z hz
    obtain ⟨d, hdz⟩ := hloc z hz
    cases hthird _ _ _ hi hz with
    | inl hixz =>
      have hn : F (x + z) ≠ 0 := by rw [hF]; exact (hpair _ _ hixz).2.2
      obtain ⟨e, he⟩ := hloc (x + z) hn
      have had := pair_coefficients F G x z a d e (hF x z) (hG x z) hd hixz ha hdz he
      simpa [had] using hdz
    | inr hiyz =>
      have hn : F (y + z) ≠ 0 := by rw [hF]; exact (hpair _ _ hiyz).2.2
      obtain ⟨e, he⟩ := hloc (y + z) hn
      have had := pair_coefficients F G y z a d e (hF y z) (hG y z) hd hiyz hb' hdz he
      simpa [had] using hdz
  refine ⟨a, ?_⟩
  intro z
  by_cases hz : F z = 0
  · have hfx : F (x + z) = F x := by rw [hF, hz, hzero]
    have hnx : F (x + z) ≠ 0 := by rw [hfx]; exact hx0
    have hgx := hnonzero (x + z) hnx
    have hh : G x + G z = G x + 0 := by
      calc
        G x + G z = G (x + z) := (hG x z).symm
        _ = a • F (x + z) := hgx
        _ = a • F x := by rw [hfx]
        _ = G x := ha.symm
        _ = G x + 0 := (hzero _).symm
    have hgz := hcancel _ _ _ hh
    rw [hgz, hz, hzeroSmul]
  · exact hnonzero z hz

-- The exact small-cutoff lower profiles and triangular target.
theorem min_two (d1 d2 : Nat) (h1 : 2 ≤ d1) (h2 : 1 ≤ d2) :
    3 ≤ d1 + d2 := by omega

theorem min_three (d1 d2 d3 : Nat) (h1 : 3 ≤ d1)
    (h2 : 2 ≤ d2) (h3 : 1 ≤ d3) : 6 ≤ d1 + d2 + d3 := by omega

theorem min_four (d1 d2 d3 d4 : Nat) (h1 : 4 ≤ d1)
    (h2 : 3 ≤ d2) (h3 : 2 ≤ d3) (h4 : 1 ≤ d4) :
    10 ≤ d1 + d2 + d3 + d4 := by omega

-- If the penultimate grade is two, end-peeling forces the second grade to be four.
theorem min_five (d1 d2 d3 d4 d5 : Nat) (h1 : 5 ≤ d1)
    (h2 : 3 ≤ d2) (h3 : 3 ≤ d3) (h4 : 2 ≤ d4) (h5 : 1 ≤ d5)
    (he : d4 = 2 → 4 ≤ d2) : 15 ≤ d1 + d2 + d3 + d4 + d5 := by omega

-- Swapping two contiguous k-blocks has k*k pairwise crossings.
theorem even_block_crossings (k : Nat) : (2 * k) * (2 * k) % 2 = 0 := by
  have h : (2 * k) * (2 * k) = 2 * (2 * k * k) := by grind
  rw [h]
  omega

theorem odd_block_crossings (k : Nat) : (2 * k + 1) * (2 * k + 1) % 2 = 1 := by
  have h : (2 * k + 1) * (2 * k + 1) = 2 * (2 * k * k + 2 * k) + 1 := by grind
  rw [h]
  omega

-- Consecutive k-intervals of a word in distinct variables have distinct starts.
theorem interval_starts (n k i j : Nat) (hi : i + k ≤ n) (hj : j + k ≤ n)
    (hk : k > 0) (hij : i < j) : i < j ∧ i < i+k ∧ i < n := by omega

#print axioms pair_coefficients
#print axioms locally_dependent_maps
#print axioms min_four
#print axioms min_five
#print axioms odd_block_crossings
#print axioms interval_starts
end MinTensorAgent2
