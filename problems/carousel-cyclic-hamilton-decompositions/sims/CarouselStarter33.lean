import Std

namespace CarouselStarter33

/-- The arithmetic starter condition, with the original positive half of the
cyclic group, and all prefixes excluding the full sum. -/
def Starter (n : Nat) (xs : List Nat) : Prop :=
  0 < xs.length ∧ xs.Nodup ∧
  (∀ d ∈ xs, 1 ≤ d ∧ d ≤ (n-1)/2) ∧
  Nat.gcd xs.sum n = xs.length ∧
  (∀ i j, i < xs.length → j < xs.length →
    (xs.take i).sum % xs.length = (xs.take j).sum % xs.length → i = j)

/-- A partition of every positive difference exactly once. -/
def StarterPartition (n : Nat) (blocks : List (List Nat)) : Prop :=
  blocks.flatten.Perm (List.range' 1 ((n-1)/2)) ∧ ∀ b ∈ blocks, Starter n b

theorem lengthDvd {n : Nat} {xs : List Nat} (h : Starter n xs) : xs.length ∣ n := by
  rw [← h.2.2.2.1]
  exact Nat.gcd_dvd_right _ _

theorem sumDvd {n : Nat} {xs : List Nat} (h : Starter n xs) : xs.length ∣ xs.sum := by
  rw [← h.2.2.2.1]
  exact Nat.gcd_dvd_left _ _

/-- No difference in a nonsingleton starter may be divisible by its size.
Includes the final difference, using closure of the prefix residues. -/
theorem noMultiple {n d : Nat} {xs : List Nat} (h : Starter n xs)
    (hk : 1 < xs.length) (hd : d ∈ xs) : ¬ xs.length ∣ d := by
  intro hdiv
  have hmod := Nat.dvd_iff_mod_eq_zero.mp hdiv
  have hsum := Nat.dvd_iff_mod_eq_zero.mp (sumDvd h)
  obtain ⟨i, hi, he⟩ := List.mem_iff_getElem.mp hd
  have heq : (xs.take (i+1)).sum % xs.length = (xs.take i).sum % xs.length := by
    rw [List.take_succ_eq_append_getElem hi, List.sum_append, List.sum_singleton, he,
        Nat.add_mod, hmod, Nat.add_zero, Nat.mod_mod]
  by_cases hn : i+1 < xs.length
  · have := h.2.2.2.2 (i+1) i hn hi heq
    omega
  · have heqLen : i+1 = xs.length := by omega
    rw [heqLen, List.take_length, hsum] at heq
    have hz : (xs.take i).sum % xs.length = (xs.take 0).sum % xs.length := by
      simpa using heq.symm
    have := h.2.2.2.2 i 0 hi (by omega) hz
    omega

/-- A singleton starter is exactly a permissible difference coprime to n. -/
theorem singletonCoprime {n d : Nat} {xs : List Nat} (h : Starter n xs)
    (hk : xs.length = 1) (hd : d ∈ xs) : Nat.gcd d n = 1 := by
  obtain ⟨a, ha⟩ := List.length_eq_one_iff.mp hk
  subst xs
  have he : d = a := by simpa using hd
  subst d
  simpa using h.2.2.2.1

/-- Primality without additional library dependencies. -/
def Prime (p : Nat) : Prop := 1 < p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

theorem properDivisorPrimePow {p e k : Nat} (hp : Prime p)
    (hk : k ∣ p^(e+1)) (hproper : k < p^(e+1)) : k ∣ p^e := by
  have hpgt := hp.1
  obtain ⟨j,hj⟩ := hk
  have hjgt : 1 < j := by
    by_cases h : j = 0
    · have hpz : p^(e+1) = 0 := by rw [hj,h,Nat.mul_zero]
      exact False.elim (Nat.ne_of_gt (Nat.pow_pos (by omega : 0 < p)) hpz)
    · by_cases he : j = 1
      · simp [he] at hj
        omega
      · omega
  have hjdiv : j ∣ p^(e+1) := ⟨k, by simpa [Nat.mul_comm] using hj⟩
  have hg := hp.2 (Nat.gcd j p) (Nat.gcd_dvd_right j p)
  rcases hg with he | he
  · have hcop : Nat.Coprime j p := he
    have hpow : Nat.Coprime j (p^(e+1)) := hcop.pow_right _
    have heq : Nat.gcd j (p^(e+1)) = j := Nat.gcd_eq_left_iff_dvd.mpr hjdiv
    change Nat.gcd j (p^(e+1)) = 1 at hpow
    omega
  · have hpd : p ∣ j := he ▸ Nat.gcd_dvd_left j p
    obtain ⟨q,hq⟩ := hpd
    have hmul : p^e * p = k * (p*q) := by simpa [Nat.pow_succ,hq] using hj
    have hm : p * p^e = p * (k*q) := by simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc] using hmul
    exact ⟨q, Nat.eq_of_mul_eq_mul_left (by omega : 0 < p) hm⟩

theorem blockLengthLe {n : Nat} {blocks : List (List Nat)} {b : List Nat}
    (h : StarterPartition n blocks) (hb : b ∈ blocks) : b.length ≤ (n-1)/2 := by
  have hlen := h.1.length_eq
  rw [List.length_range'] at hlen
  have hsub : b.Sublist blocks.flatten := by
    clear h hlen
    induction blocks with
    | nil => simp at hb
    | cons c cs ih =>
      rw [List.flatten_cons]
      rcases List.mem_cons.mp hb with rfl | hin
      · exact List.sublist_append_left _ _
      · exact (ih hin).trans (List.sublist_append_right _ _)
  have hle := hsub.length_le
  omega

theorem covered {n d : Nat} {blocks : List (List Nat)}
    (h : StarterPartition n blocks) (hd : 1 ≤ d) (hu : d ≤ (n-1)/2) :
    ∃ b ∈ blocks, d ∈ b := by
  have hm : d ∈ List.range' 1 ((n-1)/2) := List.mem_range'.mpr ⟨d-1,by omega,by omega⟩
  exact List.mem_flatten.mp (h.1.mem_iff.mpr hm)

/-- Every odd nonprime prime power fails the literal starter condition. -/
theorem noPrimePow (p e : Nat) (hp : Prime p) (hp3 : 3 ≤ p) (he : 0 < e) :
    ¬ ∃ blocks, StarterPartition (p^(e+1)) blocks := by
  rintro ⟨blocks,h⟩
  have hpos : 0 < p^e := Nat.pow_pos (by omega)
  have hmul : p^(e+1) = p^e * p := Nat.pow_succ _ _
  have hle : p^e ≤ (p^(e+1)-1)/2 := by
    have hm : p^e * 3 ≤ p^e * p := Nat.mul_le_mul_left _ hp3
    omega
  obtain ⟨b,hb,hd⟩ := covered h (by omega : 1 ≤ p^e) hle
  have hs := h.2 b hb
  have hk := blockLengthLe h hb
  have hdiv := lengthDvd hs
  have hproper : b.length < p^(e+1) := by omega
  by_cases hone : b.length = 1
  · have hg := singletonCoprime hs hone hd
    have hdvd : p^e ∣ p^(e+1) := ⟨p,hmul⟩
    have heq := Nat.gcd_eq_left_iff_dvd.mpr hdvd
    have hp_le : p ≤ p^e := by
      have hpdiv : p^1 ∣ p^e := (Nat.pow_dvd_pow_iff_le_right hp.1).mpr he
      simpa using Nat.le_of_dvd hpos hpdiv
    omega
  · have hbgt : 1 < b.length := by have := hs.1; omega
    exact noMultiple hs hbgt hd (properDivisorPrimePow hp hdiv hproper)

theorem twoBlockLength {blocks : List (List Nat)} {a b : List Nat}
    (ha : a ∈ blocks) (hb : b ∈ blocks) (hne : a ≠ b) :
    a.length + b.length ≤ blocks.flatten.length := by
  have hbe : b ∈ blocks.erase a := (List.mem_erase_of_ne hne.symm).mpr hb
  have hperm := (List.perm_cons_erase ha).trans ((List.perm_cons_erase hbe).cons a)
  have hlen := hperm.flatten.length_eq
  simp only [List.flatten_cons,List.length_append] at hlen
  omega

theorem sumPerm {a b : List Nat} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem twoBlockSum {blocks : List (List Nat)} {a b : List Nat}
    (ha : a ∈ blocks) (hb : b ∈ blocks) (hne : a ≠ b)
    (hlen : a.length + b.length = blocks.flatten.length) :
    a.sum + b.sum = blocks.flatten.sum := by
  have hbe : b ∈ blocks.erase a := (List.mem_erase_of_ne hne.symm).mpr hb
  have hp := ((List.perm_cons_erase ha).trans ((List.perm_cons_erase hbe).cons a)).flatten
  have hl := hp.length_eq
  simp only [List.flatten_cons,List.length_append] at hl
  have hz : ((blocks.erase a).erase b).flatten.length = 0 := by omega
  have he := List.eq_nil_of_length_eq_zero hz
  have hs := sumPerm hp
  simp [List.flatten_cons,List.sum_append,he] at hs
  omega

private theorem len15 {blocks : List (List Nat)} (h : StarterPartition 15 blocks)
    {b : List Nat} (hb : b ∈ blocks) : b.length = 1 ∨ b.length = 3 ∨ b.length = 5 := by
  have hsmall := blockLengthLe h hb
  have hp := (h.2 b hb).1
  have hd := lengthDvd (h.2 b hb)
  have hfin : ∀ i : Fin 8, 0 < i.val → i.val ∣ 15 → i.val = 1 ∨ i.val = 3 ∨ i.val = 5 := by decide
  exact hfin ⟨b.length,by omega⟩ hp hd

/-- The order-15 exclusion uses incompatible required block lengths, not search. -/
theorem no15 : ¬ ∃ blocks, StarterPartition 15 blocks := by
  rintro ⟨blocks,h⟩
  obtain ⟨a,ha,ham⟩ := covered h (by decide : 1 ≤ 3) (by decide)
  obtain ⟨b,hb,hbm⟩ := covered h (by decide : 1 ≤ 5) (by decide)
  have sa := h.2 a ha
  have sb := h.2 b hb
  have hla : a.length = 5 := by
    rcases len15 h ha with h1 | h3 | h5
    · have hbad := singletonCoprime sa h1 ham
      contradiction
    · exact False.elim (noMultiple sa (by omega) ham (by rw [h3]; exact Nat.dvd_refl _))
    · exact h5
  have hlb : b.length = 3 := by
    rcases len15 h hb with h1 | h3 | h5
    · have hbad := singletonCoprime sb h1 hbm
      contradiction
    · exact h3
    · exact False.elim (noMultiple sb (by omega) hbm (by rw [h5]; exact Nat.dvd_refl _))
  have hne : a ≠ b := by intro he; simp [he] at hla; omega
  have hle := twoBlockLength ha hb hne
  have hl := h.1.length_eq
  rw [List.length_range'] at hl
  omega

private theorem len21 {blocks : List (List Nat)} (h : StarterPartition 21 blocks)
    {b : List Nat} (hb : b ∈ blocks) : b.length = 1 ∨ b.length = 3 ∨ b.length = 7 := by
  have hsmall := blockLengthLe h hb
  have hp := (h.2 b hb).1
  have hd := lengthDvd (h.2 b hb)
  have hfin : ∀ i : Fin 11, 0 < i.val → i.val ∣ 21 → i.val = 1 ∨ i.val = 3 ∨ i.val = 7 := by decide
  exact hfin ⟨b.length,by omega⟩ hp hd

private theorem tripleSumBounds {a : List Nat} (h : Starter 21 a)
    (hl : a.length = 3) (h7 : 7 ∈ a) : 7 ≤ a.sum ∧ a.sum ≤ 26 := by
  obtain ⟨x, y, z, he⟩ : ∃ x y z, a = [x,y,z] := by
    cases a with
    | nil => simp at hl
    | cons x xs =>
      cases xs with
      | nil => simp at hl
      | cons y ys =>
        cases ys with
        | nil => simp at hl
        | cons z zs =>
          have hz : zs = [] := by simpa using hl
          exact ⟨x,y,z,by simp [hz]⟩
  subst a
  have hx := h.2.2.1 x (by simp)
  have hy := h.2.2.1 y (by simp)
  have hz := h.2.2.1 z (by simp)
  have hnd := h.2.1
  simp at hnd h7
  simp
  rcases h7 with rfl | rfl | rfl <;> omega

/-- The order-21 exclusion is the literal 3+7 partition sum obstruction. -/
theorem no21 : ¬ ∃ blocks, StarterPartition 21 blocks := by
  rintro ⟨blocks,h⟩
  obtain ⟨a,ha,ham⟩ := covered h (by decide : 1 ≤ 7) (by decide)
  obtain ⟨b,hb,hbm⟩ := covered h (by decide : 1 ≤ 3) (by decide)
  have sa := h.2 a ha
  have sb := h.2 b hb
  have hla : a.length = 3 := by
    rcases len21 h ha with h1 | h3 | h7
    · have hbad := singletonCoprime sa h1 ham
      contradiction
    · exact h3
    · exact False.elim (noMultiple sa (by omega) ham (by rw [h7]; exact Nat.dvd_refl _))
  have hlb : b.length = 7 := by
    rcases len21 h hb with h1 | h3 | h7
    · have hbad := singletonCoprime sb h1 hbm
      contradiction
    · exact False.elim (noMultiple sb (by omega) hbm (by rw [h3]; exact Nat.dvd_refl _))
    · exact h7
  have hne : a ≠ b := by intro he; simp [he] at hla; omega
  have hl := h.1.length_eq
  rw [List.length_range'] at hl
  have hs := twoBlockSum ha hb hne (by omega)
  have ht := sumPerm h.1
  change blocks.flatten.sum = 55 at ht
  have hd3 := sumDvd sa
  have hd7 := sumDvd sb
  rw [hla] at hd3
  rw [hlb] at hd7
  have hbound := tripleSumBounds sa hla ham
  omega

theorem singletonStarter {n d : Nat} (hd : 1≤d ∧ d≤(n-1)/2)
    (hg : Nat.gcd d n=1) : Starter n [d] := by
  refine ⟨by simp,by simp,?_,by simpa using hg,?_⟩
  · intro a ha
    simp at ha
    exact ha ▸ hd
  · intro i j hi hj _
    simp at hi hj
    omega

theorem singletonPartition {n : Nat}
    (h : ∀ d, 1≤d → d≤(n-1)/2 → Nat.gcd d n=1) :
    ∃ blocks, StarterPartition n blocks := by
  let ds := List.range' 1 ((n-1)/2)
  let blocks := ds.map fun d => [d]
  refine ⟨blocks,?_,?_⟩
  · have he : ∀ l : List Nat, (l.map (fun d => [d])).flatten=l := by
      intro l; induction l <;> simp_all
    rw [show blocks.flatten=ds from he ds]
  · intro b hb
    obtain ⟨d,hd,he⟩ := List.mem_map.mp hb
    have hbnd : 1≤d ∧ d≤(n-1)/2 := by
      obtain ⟨i,hi,he'⟩ := List.mem_range'.mp hd
      simp at he'
      omega
    exact he ▸ singletonStarter hbnd (h d hbnd.1 hbnd.2)

theorem primePartition (p : Nat) (hp : Prime p) : ∃ blocks, StarterPartition p blocks := by
  apply singletonPartition
  intro d hd hlt
  rcases hp.2 (Nat.gcd d p) (Nat.gcd_dvd_right _ _) with h1 | h2
  · exact h1
  · have hle := Nat.le_of_dvd (by omega : 0<d) (h2 ▸ Nat.gcd_dvd_left d p)
    have hpgt := hp.1
    omega

#print axioms primePartition
#print axioms noMultiple
#print axioms properDivisorPrimePow
#print axioms noPrimePow
#print axioms no15
#print axioms no21

end CarouselStarter33
