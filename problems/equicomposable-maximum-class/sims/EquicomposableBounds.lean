import Std

namespace EquicomposableBounds

/-! Finite packing consequences of the effective cyclotomic support lemmas.
The hypotheses encode those lemmas, not the original word-polynomial theorem. -/

theorem boundedInjection {k b : Nat} (f : Fin k → Nat)
    (inj : ∀ i j, f i = f j → i = j)
    (pos : ∀ i, 0 < f i) (cap : ∀ i, f i ≤ b) : k ≤ b := by
  have hnd : ((List.finRange k).map (fun i => f i - 1)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange k)).imp
    intro i j hne heq
    apply hne
    apply inj
    have hi := pos i
    have hj := pos j
    omega
  have hs : (List.finRange k).map (fun i => f i - 1) ⊆ List.range b := by
    intro x hx
    obtain ⟨i, _, hi⟩ := List.mem_map.mp hx
    apply List.mem_range.mpr
    have hp := pos i
    have hc := cap i
    omega
  simpa using hnd.length_le_of_subset hs

/-- Small-q packing. P is the maximum pure index (0 if absent); Q is
one plus the maximum q-bearing index (0 if absent). M is the largest
pure-dominant index, or 0 if no such block exists. -/
theorem smallPacking {k a r M : Nat} (P Q : Fin k → Nat)
    (hr : 1 ≤ r) (hM : M ≤ a)
    (_hP : ∀ i, P i ≤ a) (hQ : ∀ i, Q i ≤ a + 1)
    (hnonempty : ∀ i, P i > 0 ∨ Q i > 0)
    (hPinj : ∀ i j, P i > 0 → P i = P j → i = j)
    (hQinj : ∀ i j, Q i > 0 → Q i = Q j → i = j)
    (hdom : ∀ i, Q i ≤ P i → P i ≤ M)
    (hlow : ∀ i, P i < Q i → Q i + r ≤ M + 1 → P i > 0) :
    k ≤ a + r := by
  let choosePure (i : Fin k) := Q i ≤ P i ∨ Q i + r ≤ M + 1
  let f (i : Fin k) := if choosePure i then P i else Q i + r - 1
  have hlo (i : Fin k) (hi : choosePure i) : 0 < P i ∧ P i ≤ M := by
    have hn := hnonempty i
    unfold choosePure at hi
    by_cases hd : Q i ≤ P i
    · have h := hdom i hd
      omega
    · have hlt : P i < Q i := by omega
      have hh : Q i + r ≤ M + 1 := by omega
      have hp := hlow i hlt hh
      omega
  have hhi (i : Fin k) (hi : ¬ choosePure i) :
      Q i > 0 ∧ M < Q i + r - 1 ∧ Q i + r - 1 ≤ a + r := by
    unfold choosePure at hi
    have h := hQ i
    omega
  apply boundedInjection f
  · intro i j he
    by_cases hi : choosePure i <;> by_cases hj : choosePure j
    · apply hPinj i j (hlo i hi).1
      simpa [f, hi, hj] using he
    · have h1 := hlo i hi
      have h2 := hhi j hj
      simp [f, hi, hj] at he
      omega
    · have h1 := hhi i hi
      have h2 := hlo j hj
      simp [f, hi, hj] at he
      omega
    · have h1 := hhi i hi
      have h2 := hhi j hj
      simp [f, hi, hj] at he
      apply hQinj i j h1.1
      omega
  · intro i
    by_cases hi : choosePure i
    · simpa [f, hi] using (hlo i hi).1
    · have h := hhi i hi
      simp [f, hi]
      omega
  · intro i
    by_cases hi : choosePure i
    · have h := hlo i hi
      simp [f, hi]
      omega
    · simpa [f, hi] using (hhi i hi).2.2

/-- Large-q packing in the case where at least one pure-only block exists.
m is its minimum pure index (zero on q-bearing blocks); H is the maximum
positive q index (zero on pure-only blocks). -/
theorem largePacking {k a s M : Nat} (m H : Fin k → Nat)
    (hs : 1 ≤ s) (hM : M ≤ a)
    (hm : ∀ i, m i ≤ M) (hH : ∀ i, H i ≤ a)
    (hn : ∀ i, H i = 0 → m i > 0)
    (hminj : ∀ i j, m i > 0 → m i = m j → i = j)
    (hHinj : ∀ i j, H i > 0 → H i = H j → i = j)
    (hlow : ∀ i, 0 < H i → H i < M → H i < s) : k ≤ a + s := by
  let f (i : Fin k) := if H i = 0 then m i else if M ≤ H i then H i + 1 else a + 1 + H i
  have slot (i : Fin k) : 0 < f i ∧ f i ≤ a + s := by
    have hmi := hm i
    have hHi := hH i
    by_cases h0 : H i = 0
    · have hp := hn i h0
      simp [f, h0]
      omega
    · by_cases hh : M ≤ H i
      · simp [f, h0, hh]
        omega
      · have hb := hlow i (by omega) (by omega)
        simp [f, h0, hh]
        omega
  apply boundedInjection f
  · intro i j he
    have hmi := hm i
    have hmj := hm j
    have hHi := hH i
    have hHj := hH j
    by_cases hi : H i = 0 <;> by_cases hj : H j = 0
    · apply hminj i j (hn i hi)
      simpa [f, hi, hj] using he
    · by_cases hjh : M ≤ H j <;> simp [f, hi, hj, hjh] at he <;> omega
    · by_cases hih : M ≤ H i <;> simp [f, hi, hj, hih] at he <;> omega
    · apply hHinj i j (by omega)
      by_cases hih : M ≤ H i <;> by_cases hjh : M ≤ H j <;>
        simp [f, hi, hj, hih, hjh] at he <;> omega
  · exact fun i => (slot i).1
  · exact fun i => (slot i).2

/-- Degree obstruction in the small-q argument, with h the q-only maximum. -/
theorem smallDegreeExclusion {p q r h M d : Nat}
    (hp : 0 < p) (hr : 1 ≤ r)
    (hq : q - 1 ≤ (p - 1) * p ^ (r - 1))
    (hgap : h + r ≤ M) (hd : d ≤ (q - 1) * p ^ h)
    (hmiss : (p - 1) * p ^ (M - 1) < d) : False := by
  have he : r - 1 + h ≤ M - 1 := by omega
  have hpw := Nat.pow_le_pow_right hp he
  have hh := Nat.mul_le_mul_right (p ^ h) hq
  rw [Nat.mul_assoc, ← Nat.pow_add] at hh
  have hh2 := Nat.mul_le_mul_left (p - 1) hpw
  omega

/-- Degree obstruction in the large-q argument. d is the degree of the
pure-only block with minimum index M; i is a missed positive q index. -/
theorem largeDegreeExclusion {p q a s M i d : Nat}
    (hp : 0 < p) (hM : 2 ≤ M) (hi : s ≤ i)
    (hq : p ^ a - p ≤ (q - 1) * (p - 1) * p ^ (s - 1))
    (hd : d ≤ p ^ a - p ^ (M - 1))
    (hmiss : (q - 1) * (p - 1) * p ^ (i - 1) < d) : False := by
  have he : s - 1 ≤ i - 1 := by omega
  have hpw := Nat.pow_le_pow_right hp he
  have hh := Nat.mul_le_mul_left ((q - 1) * (p - 1)) hpw
  have he2 : 1 ≤ M - 1 := by omega
  have hpw2 := Nat.pow_le_pow_right hp he2
  rw [Nat.pow_one] at hpw2
  omega

/-- All blocks containing a q-bearing order already give the bound a+1. -/
theorem noPureBound {k a : Nat} (Q : Fin k → Nat)
    (hp : ∀ i, Q i > 0) (hc : ∀ i, Q i ≤ a+1)
    (hinj : ∀ i j, Q i > 0 → Q i = Q j → i = j) : k ≤ a+1 :=
  boundedInjection Q (fun i j => hinj i j (hp i)) hp hc

/-- The arithmetic/spectral interface for the small-q theorem. Each pure-only
index is P; Q is the positive q-rank described above. The two degree premises
apply only to q-only blocks below the maximum pure-dominant index. -/
theorem smallBound {k a p q r M : Nat} (P Q d : Fin k → Nat)
    (hp : 0 < p) (hr : 1 ≤ r) (hq : q-1 ≤ (p-1)*p^(r-1))
    (hM : M ≤ a) (hP : ∀ i, P i ≤ a) (hQ : ∀ i, Q i ≤ a+1)
    (hnonempty : ∀ i, P i > 0 ∨ Q i > 0)
    (hPinj : ∀ i j, P i > 0 → P i = P j → i = j)
    (hQinj : ∀ i j, Q i > 0 → Q i = Q j → i = j)
    (hdom : ∀ i, Q i ≤ P i → P i ≤ M)
    (hdeg : ∀ i, P i = 0 → d i ≤ (q-1)*p^(Q i-1))
    (hmiss : ∀ i, P i = 0 → Q i > 0 → Q i ≤ M →
      (p-1)*p^(M-1) < d i) : k ≤ a+r := by
  apply smallPacking P Q hr hM hP hQ hnonempty hPinj hQinj hdom
  intro i hlt hgap
  by_cases hz : P i = 0
  · have hpos : Q i > 0 := by omega
    have hh : Q i - 1 + r ≤ M := by omega
    have hm : Q i ≤ M := by omega
    exact False.elim (smallDegreeExclusion hp hr hq hh (hdeg i hz) (hmiss i hz hpos hm))
  · omega

/-- The large-q theorem's arithmetic/spectral interface, in the nonempty
pure-only case. d is the degree of the witness pure-only block. -/
theorem largeBound {k a p q s M d : Nat} (m H : Fin k → Nat)
    (hp : 0 < p) (hs : 1 ≤ s)
    (hq : p^a-p ≤ (q-1)*(p-1)*p^(s-1))
    (hM : M ≤ a) (hm : ∀ i, m i ≤ M) (hH : ∀ i, H i ≤ a)
    (hn : ∀ i, H i = 0 → m i > 0)
    (hminj : ∀ i j, m i > 0 → m i = m j → i = j)
    (hHinj : ∀ i j, H i > 0 → H i = H j → i = j)
    (hd : d ≤ p^a-p^(M-1))
    (hmiss : ∀ i, 0 < H i → H i < M → (q-1)*(p-1)*p^(H i-1) < d) :
    k ≤ a+s := by
  apply largePacking m H hs hM hm hH hn hminj hHinj
  intro i hi hlow
  by_cases hlt : H i < s
  · exact hlt
  · have hM2 : 2 ≤ M := by omega
    have hh : s ≤ H i := by omega
    exact False.elim (largeDegreeExclusion hp hM2 hh hq hd (hmiss i hi hlow))

/-- The two parameter ranges cover every q when 2*t-1 >= a. -/
theorem thresholdsCover {p q a t : Nat} (hp : 3 ≤ p) (ht : 1 ≤ t)
    (ha : a ≤ 2*t-1) :
    q-1 ≤ (p-1)*p^(t-1) ∨ p^a-p ≤ (q-1)*(p-1)*p^(t-1) := by
  by_cases h : q-1 ≤ (p-1)*p^(t-1)
  · exact Or.inl h
  · right
    have hpp : p ≤ (p-1)*(p-1) := by
      have hh : 2 ≤ p-1 := by omega
      have hmul := Nat.mul_le_mul_left (p-1) hh
      omega
    have hbound : p^a ≤ (p-1)*p^(t-1)*((p-1)*p^(t-1)) := by
      have he : a ≤ 1 + (t-1 + (t-1)) := by omega
      calc
        p^a ≤ p^(1+(t-1+(t-1))) := Nat.pow_le_pow_right (by omega) he
        _ = p * (p^(t-1)*p^(t-1)) := by rw [Nat.pow_add, Nat.pow_one, Nat.pow_add]
        _ ≤ ((p-1)*(p-1)) * (p^(t-1)*p^(t-1)) := Nat.mul_le_mul_right _ hpp
        _ = (p-1)*p^(t-1)*((p-1)*p^(t-1)) := by ac_rfl
    have hmul := Nat.mul_le_mul_right ((p-1)*p^(t-1)) (Nat.le_of_lt (Nat.lt_of_not_ge h))
    calc
      p^a-p ≤ p^a := Nat.sub_le _ _
      _ ≤ (p-1)*p^(t-1)*((p-1)*p^(t-1)) := hbound
      _ ≤ (q-1)*((p-1)*p^(t-1)) := hmul
      _ = (q-1)*(p-1)*p^(t-1) := by rw [Nat.mul_assoc]

#print axioms boundedInjection
#print axioms smallPacking
#print axioms largePacking
#print axioms smallDegreeExclusion
#print axioms largeDegreeExclusion
#print axioms noPureBound
#print axioms smallBound
#print axioms largeBound
#print axioms thresholdsCover

end EquicomposableBounds
