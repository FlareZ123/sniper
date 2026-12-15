import Std

/-!
The cyclic sum coloring of an odd complete graph has row map
j ↦ i+j (mod q) and missing-label map i ↦ 2i (mod q).
These kernel-checked lemmas formalize row uniqueness, exact local palette coverage,
the odd/even boundary for the missing-label permutation, and the two injectivity facts used by
the odd-order cyclic seed and by the even-clique attachment template.
-/

namespace BlockVD43Cyclic

theorem add_mod_injective_right {q i j k : Nat}
    (hq : 0 < q) (hj : j < q) (hk : k < q)
    (h : (i + j) % q = (i + k) % q) : j = k := by
  by_cases hjk : j ≤ k
  · have hjq := Nat.mod_add_div (i + j) q
    have hkq := Nat.mod_add_div (i + k) q
    have hquot : (i + j) / q ≤ (i + k) / q :=
      Nat.div_le_div_right (by omega)
    let d := (i + k) / q - (i + j) / q
    have hmul : q * d = k - j := by
      dsimp [d]
      rw [Nat.mul_sub_left_distrib]
      omega
    have hdlt : d < 1 := by
      have : q * d < q := by omega
      exact (Nat.mul_lt_mul_left hq).mp (by simpa using this)
    have hd : d = 0 := by omega
    have hdiff : k - j = 0 := by simpa [hd] using hmul.symm
    omega
  · have hkj : k ≤ j := by omega
    have hjq := Nat.mod_add_div (i + j) q
    have hkq := Nat.mod_add_div (i + k) q
    have hquot : (i + k) / q ≤ (i + j) / q :=
      Nat.div_le_div_right (by omega)
    let d := (i + j) / q - (i + k) / q
    have hmul : q * d = j - k := by
      dsimp [d]
      rw [Nat.mul_sub_left_distrib]
      omega
    have hdlt : d < 1 := by
      have : q * d < q := by omega
      exact (Nat.mul_lt_mul_left hq).mp (by simpa using this)
    have hd : d = 0 := by omega
    have hdiff : j - k = 0 := by simpa [hd] using hmul.symm
    omega

theorem double_mod_injective {q i j : Nat} (hq : q % 2 = 1)
    (hi : i < q) (hj : j < q)
    (h : (2 * i) % q = (2 * j) % q) : i = j := by
  have hqpos : 0 < q := by omega
  by_cases hij : i ≤ j
  · have hiq := Nat.mod_add_div (2 * i) q
    have hjq := Nat.mod_add_div (2 * j) q
    have hquot : 2 * i / q ≤ 2 * j / q := Nat.div_le_div_right (by omega)
    let k := 2 * j / q - 2 * i / q
    have hmul : q * k = 2 * (j - i) := by
      dsimp [k]
      rw [Nat.mul_sub_left_distrib]
      omega
    have hklt : k < 2 := by
      have : q * k < q * 2 := by omega
      exact (Nat.mul_lt_mul_left hqpos).mp this
    have hmod : (q * k) % 2 = k % 2 := by
      rw [Nat.mul_mod, hq]
      simp
    have hkeven : k % 2 = 0 := by rw [← hmod, hmul]; omega
    have hkzero : k = 0 := by omega
    have hdelta2 : 2 * (j - i) = 0 := by simpa [hkzero] using hmul.symm
    have hdelta : j - i = 0 := by omega
    omega
  · have hji : j ≤ i := by omega
    have hiq := Nat.mod_add_div (2 * i) q
    have hjq := Nat.mod_add_div (2 * j) q
    have hquot : 2 * j / q ≤ 2 * i / q := Nat.div_le_div_right (by omega)
    let k := 2 * i / q - 2 * j / q
    have hmul : q * k = 2 * (i - j) := by
      dsimp [k]
      rw [Nat.mul_sub_left_distrib]
      omega
    have hklt : k < 2 := by
      have : q * k < q * 2 := by omega
      exact (Nat.mul_lt_mul_left hqpos).mp this
    have hmod : (q * k) % 2 = k % 2 := by
      rw [Nat.mul_mod, hq]
      simp
    have hkeven : k % 2 = 0 := by rw [← hmod, hmul]; omega
    have hkzero : k = 0 := by omega
    have hdelta2 : 2 * (i - j) = 0 := by simpa [hkzero] using hmul.symm
    have hdelta : i - j = 0 := by omega
    omega

theorem cyclic_row_injective {q : Nat} (hq : 0 < q) (i : Fin q) :
    Function.Injective (fun j : Fin q => (i.val + j.val) % q) := by
  intro j k h
  apply Fin.ext
  exact add_mod_injective_right hq j.isLt k.isLt h

theorem cyclic_missing_injective {q : Nat} (hq : q % 2 = 1) :
    Function.Injective (fun i : Fin q => (2 * i.val) % q) := by
  intro i j h
  apply Fin.ext
  exact double_mod_injective hq i.isLt j.isLt h

theorem cyclic_add_inverse {q i c : Nat}
    (hi : i < q) (hc : c < q) :
    (i + ((c + q - i) % q)) % q = c := by
  have hsum : i + (c + q - i) = c + q := by omega
  have h1 : (i + ((c + q - i) % q)) % q = (i + (c + q - i)) % q := by
    simp [Nat.add_mod, Nat.mod_eq_of_lt hi]
  have h2 : (i + (c + q - i)) % q = c := by
    rw [hsum, Nat.add_mod_right, Nat.mod_eq_of_lt hc]
  exact h1.trans h2

theorem local_row_cover {q u c : Nat} (huq : u < q)
    (hc : c < q) (hcu : c ≠ u) (hc2 : c ≠ (2 * u) % q) :
    ∃ v, 0 < v ∧ v < q ∧ v ≠ u ∧ (u + v) % q = c := by
  have hq : 0 < q := by omega
  let v := (c + q - u) % q
  have hvlt : v < q := Nat.mod_lt _ hq
  have hval : (u + v) % q = c := cyclic_add_inverse huq hc
  have hv0 : v ≠ 0 := by
    intro hv
    have heq : u = c := by simpa [v, hv, Nat.mod_eq_of_lt huq] using hval
    exact hcu heq.symm
  have hvu : v ≠ u := by
    intro hv
    have heq : (2 * u) % q = c := by simpa [v, hv, Nat.two_mul] using hval
    exact hc2 heq.symm
  exact ⟨v, Nat.pos_of_ne_zero hv0, hvlt, hvu, hval⟩

theorem anchor_row_cover {q c : Nat} (hq3 : 3 ≤ q)
    (hc : c < q) (hc1 : c ≠ 1) (hc2 : c ≠ 2) :
    ∃ v, 2 ≤ v ∧ v < q ∧ (1 + v) % q = c := by
  have hq : 0 < q := by omega
  have h1q : 1 < q := by omega
  let v := (c + q - 1) % q
  have hvlt : v < q := Nat.mod_lt _ hq
  have hval : (1 + v) % q = c := cyclic_add_inverse h1q hc
  have hv0 : v ≠ 0 := by
    intro hv
    have heq : 1 = c := by simpa [v, hv, Nat.mod_eq_of_lt h1q] using hval
    exact hc1 heq.symm
  have hv1 : v ≠ 1 := by
    intro hv
    have heq : 2 = c := by simpa [v, hv, Nat.mod_eq_of_lt (by omega : 1 < q), Nat.mod_eq_of_lt (by omega : 2 < q)] using hval
    exact hc2 heq.symm
  exact ⟨v, by omega, hvlt, hval⟩

theorem local_row_unique {q u c : Nat} (huq : u < q)
    (hc : c < q) (hcu : c ≠ u) (hc2 : c ≠ (2 * u) % q) :
    ∃ v, (0 < v ∧ v < q ∧ v ≠ u ∧ (u + v) % q = c) ∧
      ∀ w, (0 < w ∧ w < q ∧ w ≠ u ∧ (u + w) % q = c) → w = v := by
  obtain ⟨v, hv0, hvq, hvu, hvc⟩ := local_row_cover huq hc hcu hc2
  refine ⟨v, ⟨hv0, hvq, hvu, hvc⟩, ?_⟩
  have hq : 0 < q := by omega
  intro w hw
  exact (add_mod_injective_right hq hvq hw.2.1 (hvc.trans hw.2.2.2.symm)).symm

theorem anchor_row_unique {q c : Nat} (hq3 : 3 ≤ q)
    (hc : c < q) (hc1 : c ≠ 1) (hc2 : c ≠ 2) :
    ∃ v, (2 ≤ v ∧ v < q ∧ (1 + v) % q = c) ∧
      ∀ w, (2 ≤ w ∧ w < q ∧ (1 + w) % q = c) → w = v := by
  obtain ⟨v, hv2, hvq, hvc⟩ := anchor_row_cover hq3 hc hc1 hc2
  refine ⟨v, ⟨hv2, hvq, hvc⟩, ?_⟩
  have hq : 0 < q := by omega
  intro w hw
  exact (add_mod_injective_right hq hvq hw.2.1 (hvc.trans hw.2.2.symm)).symm

theorem double_mod_ne_self {q i : Nat} (hq : 0 < q)
    (hi : i < q) (hiz : i ≠ 0) : (2 * i) % q ≠ i := by
  intro h
  have hdiv := Nat.mod_add_div (2 * i) q
  have hmul : q * (2 * i / q) = i := by omega
  have hquot : 2 * i / q < 1 := by
    have : q * (2 * i / q) < q := by omega
    exact (Nat.mul_lt_mul_left hq).mp (by simpa using this)
  have hz : 2 * i / q = 0 := Nat.eq_zero_of_not_pos (by omega)
  have hi0 : i = 0 := by simpa [hz] using hmul.symm
  exact hiz hi0

theorem full_row_cover {q i c : Nat} (hi : i < q)
    (hc : c < q) (hc2 : c ≠ (2 * i) % q) :
    ∃ j, j < q ∧ j ≠ i ∧ (i + j) % q = c := by
  have hq : 0 < q := by omega
  let j := (c + q - i) % q
  have hjq : j < q := Nat.mod_lt _ hq
  have hval : (i + j) % q = c := cyclic_add_inverse hi hc
  have hji : j ≠ i := by
    intro h
    have heq : (2 * i) % q = c := by simpa [j, h, Nat.two_mul] using hval
    exact hc2 heq.symm
  exact ⟨j, hjq, hji, hval⟩

theorem full_row_unique {q i c : Nat} (hi : i < q)
    (hc : c < q) (hc2 : c ≠ (2 * i) % q) :
    ∃ j, (j < q ∧ j ≠ i ∧ (i + j) % q = c) ∧
      ∀ k, (k < q ∧ k ≠ i ∧ (i + k) % q = c) → k = j := by
  obtain ⟨j, hjq, hji, hjc⟩ := full_row_cover hi hc hc2
  refine ⟨j, ⟨hjq, hji, hjc⟩, ?_⟩
  have hq : 0 < q := by omega
  intro k hk
  exact (add_mod_injective_right hq hjq hk.1 (hjc.trans hk.2.2.symm)).symm

theorem local_omissions_distinct {q u : Nat}
    (hu : u < q) (hu0 : u ≠ 0) : u ≠ (2 * u) % q := by
  exact (double_mod_ne_self (by omega) hu hu0).symm

theorem double_mod_surjective {q c : Nat} (hq : q % 2 = 1)
    (hc : c < q) : ∃ i, i < q ∧ (2 * i) % q = c := by
  have hqpos : 0 < q := by omega
  have hq1 : (q + 1) % 2 = 0 := by omega
  have hdiv : 2 ∣ q + 1 := Nat.dvd_of_mod_eq_zero hq1
  have hmul : 2 * ((q + 1) / 2) = q + 1 := Nat.mul_div_cancel' hdiv
  let a := (q + 1) / 2
  let i := (a * c) % q
  have hi : i < q := Nat.mod_lt _ hqpos
  have hdouble : 2 * (a * c) = (q + 1) * c := by
    dsimp [a]
    rw [← Nat.mul_assoc, hmul]
  have hmodprod : (2 * ((a * c) % q)) % q = (2 * (a * c)) % q := by
    simp [Nat.mul_mod]
  have hsum : (q + 1) * c = q * c + c := by rw [Nat.add_mul]; simp
  have hqc : (q * c) % q = 0 := by simp
  have hbase : ((q + 1) * c) % q = c := by
    rw [hsum, Nat.add_mod, hqc]
    simp [Nat.mod_eq_of_lt hc]
  have hval : (2 * i) % q = c := by
    dsimp [i]
    rw [hmodprod, hdouble, hbase]
  exact ⟨i, hi, hval⟩

theorem spare_index_exists {q c : Nat} (hq : q % 2 = 1)
    (hq3 : 3 ≤ q) (hc : c < q) (hc0 : c ≠ 0) (hc2 : c ≠ 2) :
    ∃ u, 2 ≤ u ∧ u < q ∧ (2 * u) % q = c := by
  obtain ⟨u, hu, huc⟩ := double_mod_surjective hq hc
  have hu0 : u ≠ 0 := by
    intro hu0
    have hcEq : c = 0 := by simpa [hu0] using huc.symm
    exact hc0 hcEq
  have hu1 : u ≠ 1 := by
    intro hu1
    have htwo : (2 * 1) % q = 2 := Nat.mod_eq_of_lt (by omega)
    have hcEq : c = 2 := by simpa [hu1, htwo] using huc.symm
    exact hc2 hcEq
  exact ⟨u, by omega, hu, huc⟩

theorem spare_index_unique {q c : Nat} (hq : q % 2 = 1)
    (hq3 : 3 ≤ q) (hc : c < q) (hc0 : c ≠ 0) (hc2 : c ≠ 2) :
    ∃ u, (2 ≤ u ∧ u < q ∧ (2 * u) % q = c) ∧
      ∀ v, (2 ≤ v ∧ v < q ∧ (2 * v) % q = c) → v = u := by
  obtain ⟨u, hu2, hu, huc⟩ := spare_index_exists hq hq3 hc hc0 hc2
  refine ⟨u, ⟨hu2, hu, huc⟩, ?_⟩
  intro v hv
  exact double_mod_injective hq hv.2.1 hu (hv.2.2.trans huc.symm)

theorem double_mod_not_injective_of_even {q : Nat}
    (hq0 : q % 2 = 0) (hq2 : 2 ≤ q) :
    ∃ i j, i < q ∧ j < q ∧ i ≠ j ∧ (2 * i) % q = (2 * j) % q := by
  have hdiv : 2 ∣ q := Nat.dvd_of_mod_eq_zero hq0
  have hmul : 2 * (q / 2) = q := Nat.mul_div_cancel' hdiv
  have hjpos : 0 < q / 2 := by
    have hle : 1 ≤ q / 2 := (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
    omega
  refine ⟨0, q / 2, ?_, ?_, ?_, ?_⟩
  · omega
  · omega
  · omega
  · simp [hmul]

theorem cyclic_missing_injective_iff_odd {q : Nat} (hq2 : 2 ≤ q) :
    Function.Injective (fun i : Fin q => (2 * i.val) % q) ↔ q % 2 = 1 := by
  constructor
  · intro hinj
    by_cases hodd : q % 2 = 1
    · exact hodd
    · have hq0 : q % 2 = 0 := by omega
      obtain ⟨i, j, hi, hj, hij, heq⟩ := double_mod_not_injective_of_even hq0 hq2
      have hfin : (⟨i, hi⟩ : Fin q) = ⟨j, hj⟩ := hinj heq
      exact False.elim (hij (congrArg Fin.val hfin))
  · intro hodd
    exact cyclic_missing_injective hodd

theorem double_mod_ne_zero {q i : Nat} (hq : q % 2 = 1)
    (hi : i < q) (hiz : i ≠ 0) : (2 * i) % q ≠ 0 := by
  intro h
  have hzero : (2 * 0) % q = 0 := by simp
  have heq : (2 * i) % q = (2 * 0) % q := by simpa [hzero] using h
  have := double_mod_injective hq hi (by omega) heq
  exact hiz this

theorem double_mod_ne_two {q i : Nat} (hq : q % 2 = 1)
    (hq3 : 3 ≤ q) (hi : i < q) (hi1 : i ≠ 1) : (2 * i) % q ≠ 2 := by
  intro h
  have htwo : (2 * 1) % q = 2 := Nat.mod_eq_of_lt (by omega)
  have heq : (2 * i) % q = (2 * 1) % q := by simpa [htwo] using h
  have := double_mod_injective hq hi (by omega) heq
  exact hi1 this

end BlockVD43Cyclic

#print axioms BlockVD43Cyclic.double_mod_ne_self
#print axioms BlockVD43Cyclic.full_row_cover
#print axioms BlockVD43Cyclic.full_row_unique
#print axioms BlockVD43Cyclic.local_omissions_distinct
#print axioms BlockVD43Cyclic.double_mod_surjective
#print axioms BlockVD43Cyclic.spare_index_exists
#print axioms BlockVD43Cyclic.spare_index_unique
#print axioms BlockVD43Cyclic.cyclic_add_inverse
#print axioms BlockVD43Cyclic.local_row_cover
#print axioms BlockVD43Cyclic.anchor_row_cover
#print axioms BlockVD43Cyclic.local_row_unique
#print axioms BlockVD43Cyclic.anchor_row_unique
#print axioms BlockVD43Cyclic.add_mod_injective_right
#print axioms BlockVD43Cyclic.double_mod_injective
#print axioms BlockVD43Cyclic.cyclic_row_injective
#print axioms BlockVD43Cyclic.cyclic_missing_injective
#print axioms BlockVD43Cyclic.double_mod_ne_zero
#print axioms BlockVD43Cyclic.double_mod_ne_two
#print axioms BlockVD43Cyclic.double_mod_not_injective_of_even
#print axioms BlockVD43Cyclic.cyclic_missing_injective_iff_odd
