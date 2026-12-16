import Std

/- Discrete core of A17's multi-row pure-flip rigidity.
   No topology or real-series formalization is claimed. -/
namespace AdjacentSpectrum17

variable {R : Type}

-- The two bit counts partition a list of indexed rows.
theorem bit_partition (rows : List R) (b : R → Bool) :
    rows.countP b + rows.countP (fun r => !(b r)) = rows.length := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    cases h : b r <;> simp [h] at * <;> omega

-- A Boolean inclusion preserves the count, with no row distinctness assumption.
theorem count_mono (rows : List R) (p q : R → Bool)
    (h : ∀ r ∈ rows, p r = true → q r = true) :
    rows.countP p ≤ rows.countP q := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have ht : ∀ s ∈ rs, p s = true → q s = true := by
      intro s hs hp
      exact h s (List.mem_cons_of_mem _ hs) hp
    have hi := ih ht
    have hr := h r (List.mem_cons_self)
    cases hp : p r <;> cases hq : q r <;>
      simp [hp, hq] at * <;> omega

-- A single point with many 0/1 rows transports those rows across an edge.
theorem pure_forward (rows : List R) (before after : R → Bool)
    (h : ∀ r ∈ rows, before r = false → after r = true) :
    rows.countP (fun r => !(before r)) ≤ rows.countP after := by
  apply count_mono
  intro r hr hb
  exact h r hr (by simpa using hb)

-- Arithmetic-progression components are bounded below. If a middle split
-- existed at a vertex, the backward edge would lead to another middle split
-- (or a predecessor whose forward edge already rules it out).
theorem no_middle_split (rows : List R) (d : Nat)
    (X : Nat → Prop) (b : Nat → R → Bool)
    (back : ∀ n, X n → d < rows.countP (b n) →
      ∃ m, n = m + 1 ∧ X m ∧
        rows.countP (b n) ≤ rows.countP (fun r => !(b m r)))
    (forward : ∀ n, X n → d < rows.countP (fun r => !(b n r)) →
      rows.countP (fun r => !(b n r)) ≤ rows.countP (b (n+1))) :
    ∀ n, X n → rows.countP (b n) ≤ d ∨ rows.countP (fun r => !(b n r)) ≤ d := by
  intro n
  induction n with
  | zero =>
    intro hx
    by_cases h : d < rows.countP (b 0)
    · obtain ⟨m, hm, _, _⟩ := back 0 hx h
      omega
    · omega
  | succ n ih =>
    intro hx
    by_cases h : d < rows.countP (b (n+1))
    · obtain ⟨m, hm, hxm, hback⟩ := back (n+1) hx h
      have hmn : m = n := by omega
      subst m
      have hp := ih hxm
      have hpart0 := bit_partition rows (b n)
      have hpart1 := bit_partition rows (b (n+1))
      have hz : d < rows.countP (fun r => !(b n r)) := by omega
      have hf := forward n hxm hz
      omega
    · omega

-- If at most d rows change, their removal from a majority leaves at least
-- q-2d original-majority rows. A target with at most d minority rows cannot
-- assign them the minority bit when q > 3d.
theorem majority_stability_count (q d oldAgree changed newAgree : Nat)
    (hq : 3*d < q) (ha : q-d ≤ oldAgree) (hc : changed ≤ d)
    (hretain : oldAgree ≤ newAgree + changed) : d < newAgree := by omega

-- General row-list retention inequality, used on the bit of another coordinate.
theorem retained_count (rows : List R) (old new changed : R → Bool)
    (h : ∀ r ∈ rows, old r = true → changed r = false → new r = true) :
    rows.countP old ≤ rows.countP new + rows.countP changed := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have ht : ∀ s ∈ rs, old s = true → changed s = false → new s = true := by
      intro s hs ho hc
      exact h s (List.mem_cons_of_mem _ hs) ho hc
    have hi := ih ht
    have hr := h r (List.mem_cons_self)
    cases ho : old r <;> cases hn : new r <;> cases hc : changed r <;>
      simp [ho, hn, hc] at * <;> omega

-- The exact rowwise majority-preservation step, including general d.
theorem majority_stability (rows : List R) (d : Nat)
    (old new changed : R → Bool) (hq : 3*d < rows.length)
    (ha : rows.length-d ≤ rows.countP old)
    (hc : rows.countP changed ≤ d)
    (hret : ∀ r ∈ rows, old r = true → changed r = false → new r = true)
    (hnew : rows.countP new ≤ d ∨ rows.countP (fun r => !(new r)) ≤ d) :
    rows.countP (fun r => !(new r)) ≤ d := by
  have hr := retained_count rows old new changed hret
  have hmore := majority_stability_count rows.length d (rows.countP old)
    (rows.countP changed) (rows.countP new) hq ha hc hr
  omega

section Encoding
variable {I X : Type} [DecidableEq I]

-- Abstract late-coordinate toggles: each flips its own majority bit and
-- preserves all others. A finite list of distinct toggles encodes membership.
def applyToggles (tau : I → X → X) : List I → X → X
  | [], x => x
  | i :: is, x => tau i (applyToggles tau is x)

theorem encode_finite (tau : I → X → X) (m : I → X → Bool)
    (self : ∀ i x, m i (tau i x) = !(m i x))
    (other : ∀ i j x, i ≠ j → m j (tau i x) = m j x)
    (z : X) (zero : ∀ j, m j z = false) :
    ∀ (is : List I), is.Nodup → ∀ j,
      m j (applyToggles tau is z) = decide (j ∈ is) := by
  intro is
  induction is with
  | nil => intro _ j; simp [applyToggles, zero]
  | cons i is ih =>
    intro hn j
    have hni : i ∉ is := (List.nodup_cons.mp hn).1
    have hnt : is.Nodup := (List.nodup_cons.mp hn).2
    by_cases h : i = j
    · subst j
      simp [applyToggles, self, ih hnt i, hni]
    · have hji : j ≠ i := Ne.symm h
      simp [applyToggles, other i j _ h, ih hnt j, hji]

theorem finite_encoding_injective (tau : I → X → X) (m : I → X → Bool)
    (self : ∀ i x, m i (tau i x) = !(m i x))
    (other : ∀ i j x, i ≠ j → m j (tau i x) = m j x)
    (z : X) (zero : ∀ j, m j z = false)
    (as bs : List I) (ha : as.Nodup) (hb : bs.Nodup)
    (heq : applyToggles tau as z = applyToggles tau bs z) :
    ∀ j, j ∈ as ↔ j ∈ bs := by
  intro j
  have h1 := encode_finite tau m self other z zero as ha j
  have h2 := encode_finite tau m self other z zero bs hb j
  rw [heq, h2] at h1
  simpa using h1.symm
end Encoding

#print axioms bit_partition
#print axioms count_mono
#print axioms pure_forward
#print axioms no_middle_split
#print axioms majority_stability_count
#print axioms retained_count
#print axioms majority_stability
#print axioms encode_finite
#print axioms finite_encoding_injective

end AdjacentSpectrum17
