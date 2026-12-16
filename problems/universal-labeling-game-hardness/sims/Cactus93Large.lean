import Std

namespace Cactus93

/-- A list of forbidden labels shorter than a distinct candidate list cannot cover it. -/
theorem exists_unforbidden (xs bad : List Nat) (hn : xs.Nodup)
    (hl : bad.length < xs.length) : ∃ t, t ∈ xs ∧ t ∉ bad := by
  classical
  by_cases h : ∃ t, t ∈ xs ∧ t ∉ bad
  · exact h
  · exfalso
    have hs : xs ⊆ bad := by
      intro t ht
      by_cases hb : t ∈ bad
      · exact hb
      · exact False.elim (h ⟨t, ht, hb⟩)
    exact (Nat.not_le_of_lt hl) (hn.length_le_of_subset hs)

/-- A consecutive interval of positive tags of length n. -/
def tags (lo n : Nat) : List Nat := List.range' lo n

theorem tag_interval {lo n t : Nat} (h : t ∈ tags lo n) : lo ≤ t ∧ t < lo+n := by
  unfold tags at h
  obtain ⟨i, hi, he⟩ := List.mem_range'.mp h
  simp at he
  omega

theorem exists_interval_tag (lo n : Nat) (bad : List Nat)
    (hl : bad.length < n) : ∃ t, lo ≤ t ∧ t < lo+n ∧ t ∉ bad := by
  have hn : (tags lo n).Nodup := List.nodup_range' 1
  have hlen : (tags lo n).length = n := List.length_range'
  obtain ⟨t, hm, hb⟩ := exists_unforbidden (tags lo n) bad hn (by omega)
  exact ⟨t, (tag_interval hm).1, (tag_interval hm).2, hb⟩

/-- Positive differences to a frozen list, including harmless zero entries. -/
def diffs (S : Nat) (P : List Nat) : List Nat := P.map (fun p => p-S)

theorem avoid_diffs {S t : Nat} {P : List Nat} (ht : 0<t)
    (ha : t ∉ diffs S P) : ∀ p ∈ P, S+t ≠ p := by
  intro p hp he
  apply ha
  apply List.mem_map.mpr
  exact ⟨p,hp,by omega⟩

/-- At most two parent differences and one high-child comparison leave a large label. -/
theorem positive_tag (k S b : Nat) (P : List Nat) (hk : 7≤k)
    (hp : P.length≤2) : ∃ t, k-3≤t ∧ t≤k ∧ S≠b+t ∧ ∀ p∈P, S+t≠p := by
  let bad := (S-b) :: diffs S P
  have hl : bad.length < 4 := by simp [bad,diffs]; omega
  obtain ⟨t, ht, hu, hb⟩ := exists_interval_tag (k-3) 4 bad hl
  refine ⟨t, ht, by omega, ?_, ?_⟩
  · intro he
    apply hb
    simp [bad]
    left
    omega
  · apply avoid_diffs (by omega)
    intro hm
    apply hb
    simp [bad,hm]

/-- If A is below b, the top three candidates already suffice, since outward equality is impossible. -/
theorem first_tag_low (k A b : Nat) (P : List Nat) (hk : 7≤k)
    (hab : A<b) (hp : P.length≤2) : ∃ t, k-2≤t ∧ t≤k ∧ A≠b+t ∧ ∀ p∈P, A+t≠p := by
  obtain ⟨t,ht,hu,hb⟩ := exists_interval_tag (k-2) 3 (diffs A P) (by simp [diffs]; omega)
  exact ⟨t,ht,by omega,by omega,avoid_diffs (by omega) hb⟩

/-- The special k=7,A=0 state after the first inward spoke can omit tag 4. -/
theorem positive_exception (S : Nat) (P : List Nat) (hs : S≤7) (hp : P.length≤2) :
    ∃ t, 5≤t ∧ t≤7 ∧ S≠4+t ∧ ∀ p∈P, S+t≠p := by
  obtain ⟨t,ht,hu,hb⟩ := exists_interval_tag 5 3 (diffs S P) (by simp [diffs]; omega)
  exact ⟨t,ht,by omega,by omega,avoid_diffs (by omega) hb⟩

/-- First inward spoke produces a sum different from the low positive leaf and all earlier high leaves. -/
theorem first_inward (k A t : Nat) (hk : 7≤k)
    (ht : k-3≤t) (htlow : A < (if A=4 then 5 else 4) → k-2≤t) :
    let b := if A=4 then 5 else 4
    b < A+t ∧ k-2≤A+t ∧ A+t≠b+t := by
  dsimp
  by_cases ha : A=4
  · simp [ha] at *
    omega
  · simp [ha] at *
    by_cases h : A<4
    · have h' := htlow h
      omega
    · omega

/-- The second inward spoke jumps over both the earlier high value and the current high value. -/
theorem second_inward {A t0 b t : Nat} (hS : b<A+t0)
    (hgap : b<A+t) : t0+b<A+t0+t ∧ t+b<A+t0+t := by omega

/-- A later inward spoke jumps over all previously lower values and the current high value. -/
theorem later_inward {S b t : Nat} {C : List Nat} (hb : b<S) (ht : 0<t)
    (hC : ∀ c∈C, c<S ∨ c=b+t) : ∀ c∈C, c<S+t := by
  intro c hc
  rcases hC c hc with h|h <;> omega

/-- A list of forbidden labels, filtered to the actual legal interval. -/
def inInterval (lo k : Nat) (xs : List Nat) : List Nat := xs.filter (fun t => lo≤t && t≤k)

theorem outside_interval_not_mem {lo k t : Nat} {xs : List Nat}
    (h : t ∈ xs) (ho : t<lo ∨ k<t) : t ∉ inInterval lo k xs := by
  simp [inInterval,h]
  omega

theorem avoid_filtered {lo k t : Nat} {xs : List Nat}
    (hl : lo≤t) (hk : t≤k) (ha : t ∉ inInterval lo k xs) : t ∉ xs := by
  intro hm
  apply ha
  simp [inInterval,hm,hl,hk]

/-- A positive label for the zero-spoke phase: allow arbitrary frozen values, but only two above S. -/
theorem zero_tag_from_cover (k S b lo : Nat) (P H : List Nat)
    (hlo : 1≤lo) (hlk : lo≤k)
    (hlen : (inInterval lo k (diffs S P)).length + H.length + 2 < k-lo+1) :
    ∃ t, lo≤t ∧ t≤k ∧ t≠S ∧ t≠b ∧
      (∀ p∈P, S+t≠p) ∧ (∀ c∈H, S+t≠c) := by
  let bad := S :: b :: (inInterval lo k (diffs S P)) ++ diffs S H
  have hdlen : (diffs S H).length = H.length := by simp [diffs]
  have hbad : bad.length < k-lo+1 := by
    simp only [bad,List.length_cons,List.length_append,hdlen]
    omega
  obtain ⟨t,ht,hu,hb⟩ := exists_interval_tag lo (k-lo+1) bad hbad
  have htk : t≤k := by omega
  have hs : t≠S := by intro he; apply hb; simp [bad,he]
  have hbb : t≠b := by intro he; apply hb; simp [bad,he]
  have hp : t ∉ inInterval lo k (diffs S P) := by
    intro hm; apply hb; simp [bad,hm]
  have hh : t ∉ diffs S H := by intro hm; apply hb; simp [bad,hm]
  exact ⟨t,ht,htk,hs,hbb,avoid_diffs (by omega) (avoid_filtered ht htk hp),avoid_diffs (by omega) hh⟩

/-- At S>=7, six forbidden values cannot exhaust the jump-above-k interval. -/
theorem zero_large (k S b : Nat) (P H : List Nat)
    (hk : 7≤k) (hs : 7≤S) (hp : P.length≤2) (hh : H.length≤2) :
    ∃ t, 1≤t ∧ t≤k ∧ k<S+t ∧ t≠S ∧ t≠b ∧
      (∀ p∈P,S+t≠p) ∧ (∀ c∈H,S+t≠c) := by
  let lo := k-S+1
  have hlo : 1≤lo := by dsimp [lo]; omega
  have hlk : lo≤k := by dsimp [lo]; omega
  have hfilter : (inInterval lo k (diffs S P)).length ≤ P.length := by
    have := List.length_filter_le (l:=diffs S P) (p:=fun t => lo≤t && t≤k)
    simpa [inInterval,diffs] using this
  have hlenInterval : 7 ≤ k-lo+1 := by dsimp [lo]; omega
  have hlen : (inInterval lo k (diffs S P)).length + H.length + 2 < k-lo+1 := by omega
  obtain ⟨t,ht,hu,h1,h2,h3,h4⟩ := zero_tag_from_cover k S b lo P H hlo hlk hlen
  exact ⟨t,by omega,hu,by dsimp [lo] at ht; omega,h1,h2,h3,h4⟩

/-- All small exceptional states reduce to explicit filtered-parent-list cardinalities. -/
theorem zero_small (k S b : Nat) (P H : List Nat)
    (hcase : (k=7 ∧ S=5) ∨ (k=8 ∧ S=6) ∨ (k=7 ∧ S=6))
    (hh : H.length≤2)
    (hp : (inInterval (k-S+1) k (diffs S P)).length ≤ (if S=5 then 0 else if k=8 then 0 else 1)) :
    ∃ t, 1≤t ∧ t≤k ∧ k<S+t ∧ t≠S ∧ t≠b ∧
      (∀ p∈P,S+t≠p) ∧ (∀ c∈H,S+t≠c) := by
  let lo := k-S+1
  have hlo : 1≤lo := by dsimp [lo]; omega
  have hlk : lo≤k := by dsimp [lo]; omega
  have hlen : (inInterval lo k (diffs S P)).length + H.length + 2 < k-lo+1 := by
    have hlenInterval : k-lo+1 = S := by dsimp [lo]; omega
    have hfilter : (inInterval lo k (diffs S P)).length ≤ (if S=5 then 0 else if k=8 then 0 else 1) := hp
    have hnum : (if S=5 then 0 else if k=8 then 0 else 1) + H.length + 2 < S := by
      rcases hcase with h|h|h
      · obtain ⟨hk,hs⟩ := h
        simp [hs]
        omega
      · obtain ⟨hk,hs⟩ := h
        simp [hk,hs]
        omega
      · obtain ⟨hk,hs⟩ := h
        simp [hk,hs]
        omega
    omega
  obtain ⟨t,ht,hu,h1,h2,h3,h4⟩ := zero_tag_from_cover k S b lo P H hlo hlk hlen
  exact ⟨t,by omega,hu,by dsimp [lo] at ht; omega,h1,h2,h3,h4⟩

/-- If no low leaves exist, one high difference and two parents plus S exclude at most four tags. -/
theorem zero_no_low (k S : Nat) (P H : List Nat) (hk : 7≤k)
    (hp : P.length≤2) (hh : H.length≤1) :
    ∃ t, 1≤t ∧ t≤k ∧ t≠S ∧ (∀ p∈P,S+t≠p) ∧ (∀ c∈H,S+t≠c) := by
  let bad := S :: diffs S P ++ diffs S H
  have hl : bad.length < k := by simp [bad,diffs]; omega
  obtain ⟨t,ht,hu,hb⟩ := exists_interval_tag 1 k bad hl
  refine ⟨t,ht,by omega,?_,?_,?_⟩
  · intro he; apply hb; simp [bad,he]
  · apply avoid_diffs (by omega); intro hm; apply hb; simp [bad,hm]
  · apply avoid_diffs (by omega); intro hm; apply hb; simp [bad,hm]

/-- Strictly increasing zero-stage initial tags, excluding the parent list. -/
theorem zero_initial_capacity (k : Nat) (P : List Nat)
    (hp : P.length≤k) : ∃ L : List Nat, L.Pairwise (· < ·) ∧ k-P.length≤L.length ∧
      (∀ t∈L, 1≤t ∧ t≤k ∧ t∉P) := by
  let L := (tags 1 k).filter (fun t => !(P.contains t))
  have hn : L.Pairwise (· < ·) := (List.pairwise_lt_range' (s:=1) (n:=k) 1).filter _
  have hsub : tags 1 k ⊆ L++P := by
    intro t ht
    by_cases hm : t∈P
    · simp [hm]
    · simp [L,ht,hm]
  have hh := (List.nodup_range' (s:=1) (n:=k) 1).length_le_of_subset hsub
  have hh' : k≤L.length+P.length := by simpa [tags] using hh
  refine ⟨L,hn,by omega,?_⟩
  intro t ht
  have ht' : t∈tags 1 k ∧ t∉P := by simpa [L] using ht
  have hi := tag_interval ht'.1
  exact ⟨hi.1,by omega,ht'.2⟩

/-- In a fixed zero phase, prior zero sums lower than S or equal to t are all below S+t after an inward move. -/
theorem zero_inward_jump {S t : Nat} {D : List Nat} (hs : 0<S) (ht : 0<t)
    (hd : ∀ d∈D, d<S ∨ d=t) : ∀ d∈D, d<S+t := by
  intro d hm
  rcases hd d hm with h|h <;> omega

/-- Classification of all possible small positive sums immediately after the first inward spoke. -/
theorem small_first_cases (k A t0 : Nat) (hk : 7≤k) (ht : k-3≤t0)
    (hlow : A < (if A=4 then 5 else 4) → k-2≤t0) (hs : A+t0<7) :
    (k=7 ∧ A=0 ∧ t0=5) ∨ (k=8 ∧ A=0 ∧ t0=6) ∨
    (k=7 ∧ A=0 ∧ t0=6) ∨ (k=7 ∧ A=1 ∧ t0=5) := by
  by_cases ha : A=4
  · simp [ha] at *; omega
  · simp [ha] at hlow
    by_cases h : A<4
    · have h' := hlow h
      omega
    · omega

/-- A list of length at most two containing distinct a,b has precisely those entries. -/
theorem two_members {P : List Nat} {a b : Nat} (hp : P.length≤2)
    (ha : a∈P) (hb : b∈P) (hab : a≠b) : P=[a,b] ∨ P=[b,a] := by
  cases P with
  | nil => simp at ha
  | cons x P =>
    cases P with
    | nil => simp at ha hb; omega
    | cons y P =>
      have hn : P.length=0 := by simp only [List.length_cons] at hp; omega
      have he : P=[] := List.length_eq_zero_iff.mp hn
      subst P
      simp at ha hb ⊢
      omega

/-- If a list has an excluded member, its filter is strictly shorter. -/
theorem filter_strict {xs : List Nat} {p : Nat → Bool} {x : Nat}
    (hm : x∈xs) (hf : p x=false) : (xs.filter p).length < xs.length := by
  have hl := List.length_filter_le (l:=xs) p
  by_cases he : (xs.filter p).length = xs.length
  · have hh := (List.length_filter_eq_length_iff.mp he) x hm
    simp [hf] at hh
  · omega

/-- Maximal initial tag forces the exact parent exclusions in all small states. -/
theorem small_parent_filter (k A t0 : Nat) (P : List Nat) (hk : 7≤k)
    (ht : k-3≤t0) (hp : P.length≤2)
    (hlow : A < (if A=4 then 5 else 4) → k-2≤t0)
    (hmax : ∀ u, t0<u → k-3≤u → u≤k →
      A+u∈P ∨ A=(if A=4 then 5 else 4)+u)
    (hs : A+t0<7) :
    let S := A+t0
    ((k=7 ∧ S=5) ∨ (k=8 ∧ S=6) ∨ (k=7 ∧ S=6)) ∧
    (inInterval (k-S+1) k (diffs S P)).length ≤ (if S=5 then 0 else if k=8 then 0 else 1) := by
  have hc := small_first_cases k A t0 hk ht hlow hs
  rcases hc with h|h|h|h <;> obtain ⟨hk',ha,ht'⟩ := h <;> subst k <;> subst A <;> subst t0
  · have h6 : 6∈P := by
      have h := hmax 6 (by decide) (by decide) (by decide)
      simpa using h
    have h7 : 7∈P := by
      have h := hmax 7 (by decide) (by decide) (by decide)
      simpa using h
    rcases two_members hp h6 h7 (by decide) with he|he <;> subst P <;> decide
  · have h7 : 7∈P := by
      have h := hmax 7 (by decide) (by decide) (by decide)
      simpa using h
    have h8 : 8∈P := by
      have h := hmax 8 (by decide) (by decide) (by decide)
      simpa using h
    rcases two_members hp h7 h8 (by decide) with he|he <;> subst P <;> decide
  · have h7 : 7∈P := by
      have h := hmax 7 (by decide) (by decide) (by decide)
      simpa using h
    have hm : 1∈diffs 6 P := by
      apply List.mem_map.mpr
      exact ⟨7,h7,by decide⟩
    have hl := filter_strict (p:=fun t => 2≤t && t≤7) hm (by decide)
    have hp' : (diffs 6 P).length≤2 := by simpa [diffs] using hp
    change ((7=7 ∧ 6=5) ∨ (7=8 ∧ 6=6) ∨ (7=7 ∧ 6=6)) ∧ (inInterval 2 7 (diffs 6 P)).length≤1
    refine ⟨by decide,?_⟩
    unfold inInterval
    omega
  · have h7 : 7∈P := by
      have h := hmax 6 (by decide) (by decide) (by decide)
      simpa using h
    have h8 : 8∈P := by
      have h := hmax 7 (by decide) (by decide) (by decide)
      simpa using h
    rcases two_members hp h7 h8 (by decide) with he|he <;> subst P <;> decide

#print axioms small_first_cases
#print axioms small_parent_filter
#print axioms exists_unforbidden
#print axioms positive_tag
#print axioms first_tag_low
#print axioms positive_exception
#print axioms first_inward
#print axioms second_inward
#print axioms later_inward
#print axioms zero_tag_from_cover
#print axioms zero_large
#print axioms zero_small
#print axioms zero_no_low
#print axioms zero_initial_capacity
#print axioms zero_inward_jump
end Cactus93
