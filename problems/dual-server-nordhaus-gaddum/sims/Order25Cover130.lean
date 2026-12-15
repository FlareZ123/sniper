import Std

namespace Order25Cover130

-- A finite bipartite incidence relation; lists may be treated as labeled slots.
def count {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | a :: as => (if p a then 1 else 0) + count p as

theorem count_eq_filter {α : Type} (p : α → Bool) (as : List α) :
    count p as = (as.filter p).length := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    cases h : p a <;> simp [count, h, ih, Nat.add_comm]

def row {α β : Type} (R : α → β → Bool) (ts : List β) (c : α) :=
  count (R c) ts

def col {α β : Type} (R : α → β → Bool) (cs : List α) (z : β) :=
  count (fun c => R c z) cs

def incidence {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) :=
  (cs.map (row R ts)).sum

theorem sum_row_cons {α β : Type} (R : α → β → Bool) (cs : List α)
    (z : β) (ts : List β) :
    incidence R cs (z :: ts) = col R cs z + incidence R cs ts := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [incidence, List.map_cons, List.sum_cons, row, count, col] at *
    omega

theorem double_count {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) :
    incidence R cs ts = (ts.map (col R cs)).sum := by
  induction ts with
  | nil =>
    induction cs with
    | nil => rfl
    | cons c cs ih => simp [incidence, row, count, incidence] at *; exact ih
  | cons z ts ih => rw [sum_row_cons, ih]; rfl

theorem sum_lower {α : Type} (f : α → Nat) (xs : List α) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ f a) : k * xs.length ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, Nat.mul_succ, List.map_cons, List.sum_cons]
    omega

theorem sum_upper {α : Type} (f : α → Nat) (xs : List α) (k : Nat)
    (h : ∀ a ∈ xs, f a ≤ k) : (xs.map f).sum ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, Nat.mul_succ, List.map_cons, List.sum_cons]
    omega

theorem incidence_lower {α β : Type} (R : α → β → Bool) (cs : List α)
    (ts : List β) (h : ∀ z ∈ ts, 7 ≤ col R cs z) :
    7 * ts.length ≤ incidence R cs ts := by
  rw [double_count]
  exact sum_lower _ _ _ h

theorem high_row {α β : Type} (R : α → β → Bool) (cs : List α)
    (ts : List β) (k : Nat) (h : ∀ z ∈ ts, 7 ≤ col R cs z)
    (big : k * cs.length < 7 * ts.length) :
    ∃ c ∈ cs, k < row R ts c := by
  classical
  by_cases hn : ∃ c ∈ cs, k < row R ts c
  · exact hn
  · have hb : ∀ c ∈ cs, row R ts c ≤ k := by
      intro c hc
      by_cases hlt : k < row R ts c
      · exact False.elim (hn ⟨c, hc, hlt⟩)
      · omega
    have hu := sum_upper (row R ts) cs k hb
    have hl := incidence_lower R cs ts h
    unfold incidence at hl
    omega

def remainder {α β : Type} (R : α → β → Bool) (c : α) (ts : List β) :=
  ts.filter (fun z => !R c z)

theorem split_length {α β : Type} (R : α → β → Bool) (c : α) (ts : List β) :
    (remainder R c ts).length + row R ts c = ts.length := by
  induction ts with
  | nil => rfl
  | cons z zs ih => cases h : R c z <;> simp [remainder, row, count, h] at * <;> omega

theorem rem_mem {α β : Type} {R : α → β → Bool} {c : α} {ts : List β}
    {z : β} (h : z ∈ remainder R c ts) : z ∈ ts ∧ R c z = false := by
  simpa [remainder] using h

def covers {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) :=
  ∀ z ∈ ts, ∃ c ∈ cs, R c z = true

def pairCompatible {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) :=
  ∀ z ∈ ts, ∀ w ∈ ts, ∃ c ∈ cs, R c z = true ∧ R c w = true

theorem pair_cover {α β : Type} (R : α → β → Bool) (cs : List α) :
    ∀ ts : List β, pairCompatible R cs ts →
      ∃ ss : List α, 2 * ss.length ≤ ts.length + 1 ∧ (∀ c ∈ ss, c ∈ cs) ∧ covers R ss ts
  | [], _ => ⟨[], by simp, by simp, by simp [covers]⟩
  | [z], h => by
    obtain ⟨c, hc, hz, _⟩ := h z (by simp) z (by simp)
    refine ⟨[c], by simp, by simpa using hc, ?_⟩
    intro w hw
    simp only [List.mem_singleton] at hw
    subst w
    exact ⟨c, by simp, hz⟩
  | z :: w :: ts, h => by
    obtain ⟨c, hc, hz, hw⟩ := h z (by simp) w (by simp)
    obtain ⟨ss, hs, hsub, hcov⟩ := pair_cover R cs ts
      (fun a ha b hb => h a (by simp [ha]) b (by simp [hb]))
    refine ⟨c :: ss, by simp only [List.length_cons] at *; omega, ?_, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hc
      · exact hsub a ha
    intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | rfl | ha
    · exact ⟨c, by simp, hz⟩
    · exact ⟨c, by simp, hw⟩
    · obtain ⟨d, hd, had⟩ := hcov a ha
      exact ⟨d, by simp [hd], had⟩

theorem restrict_pair {α β : Type} {R : α → β → Bool} {cs : List α}
    {ts us : List β} (h : pairCompatible R cs ts)
    (sub : ∀ z ∈ us, z ∈ ts) : pairCompatible R cs us :=
  fun z hz w hw => h z (sub z hz) w (sub w hw)

theorem extend_cover {α β : Type} {R : α → β → Bool} {c : α}
    {ts : List β} {ss : List α} (h : covers R ss (remainder R c ts)) :
    covers R (c :: ss) ts := by
  intro z hz
  cases hcz : R c z
  · have hzr : z ∈ remainder R c ts := by simp [remainder, hz, hcz]
    obtain ⟨d, hd, hdz⟩ := h z hzr
    exact ⟨d, by simp [hd], hdz⟩
  · exact ⟨c, by simp, hcz⟩

-- If one candidate covers none of the remaining targets, erase a single
-- occurrence of it from the candidate list without changing column counts.
theorem count_erase_zero {α : Type} [DecidableEq α] (p : α → Bool)
    (cs : List α) (c : α) (h : p c = false) :
    count p (cs.erase c) = count p cs := by
  induction cs with
  | nil => rfl
  | cons d ds ih =>
    by_cases hdc : d = c
    · subst d; simp [count, h]
    · simp [hdc, count, ih]

-- The actual order-25 packing theorem: no more than nine targets,
-- at most eighteen candidate slots, seven closed incidences per target,
-- and pair compatibility imply a three-candidate cover.
theorem nine_cover {α β : Type} [DecidableEq α] (R : α → β → Bool)
    (cs : List α) (ts : List β) (hc : cs.length ≤ 18) (ht : ts.length ≤ 9)
    (deg : ∀ z ∈ ts, 7 ≤ col R cs z) (pair : pairCompatible R cs ts) :
    ∃ ss : List α, ss.length ≤ 3 ∧ (∀ c ∈ ss, c ∈ cs) ∧ covers R ss ts := by
  classical
  by_cases small : ts.length ≤ 6
  · obtain ⟨ss, hs, hsub, hcov⟩ := pair_cover R cs ts pair
    exact ⟨ss, by omega, hsub, hcov⟩
  by_cases eight : ts.length ≤ 8
  · let k : Nat := if ts.length = 7 then 2 else 3
    have big : k * cs.length < 7 * ts.length := by
      by_cases h7 : ts.length = 7 <;> simp [k, h7] <;> omega
    obtain ⟨c, hcm, hrow⟩ := high_row R cs ts k deg big
    have len := split_length R c ts
    have hrem : (remainder R c ts).length ≤ 4 := by
      by_cases h7 : ts.length = 7 <;> simp [k, h7] at hrow <;> omega
    obtain ⟨ss, hs, hsub, hcov⟩ := pair_cover R cs (remainder R c ts)
      (restrict_pair pair (fun z hz => (rem_mem hz).1))
    refine ⟨c :: ss, by simp only [List.length_cons]; omega, ?_, extend_cover hcov⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hcm
    · exact hsub a ha
  have t9 : ts.length = 9 := by omega
  obtain ⟨c, hcm, hrow⟩ := high_row R cs ts 3 deg (by omega)
  have len := split_length R c ts
  by_cases h5 : 5 ≤ row R ts c
  · obtain ⟨ss, hs, hsub, hcov⟩ := pair_cover R cs (remainder R c ts)
      (restrict_pair pair (fun z hz => (rem_mem hz).1))
    refine ⟨c :: ss, by simp only [List.length_cons]; omega, ?_, extend_cover hcov⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hcm
    · exact hsub a ha
  have r5 : (remainder R c ts).length = 5 := by omega
  have cs17 : (cs.erase c).length ≤ 17 := by
    rw [List.length_erase_of_mem hcm]; omega
  have drem : ∀ z ∈ remainder R c ts, 7 ≤ col R (cs.erase c) z := by
    intro z hz
    have hh := rem_mem hz
    unfold col
    rw [count_erase_zero (fun a => R a z) cs c hh.2]
    exact deg z hh.1
  obtain ⟨d, hdm, hrd⟩ := high_row R (cs.erase c) (remainder R c ts) 2 drem (by omega)
  have len2 := split_length R d (remainder R c ts)
  have sub2 : ∀ z ∈ remainder R d (remainder R c ts), z ∈ ts :=
    fun z hz => (rem_mem (rem_mem hz).1).1
  obtain ⟨ss, hs, hsub, hcov⟩ := pair_cover R cs (remainder R d (remainder R c ts))
    (restrict_pair pair sub2)
  refine ⟨c :: d :: ss, by simp only [List.length_cons]; omega, ?_, ?_⟩
  · intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | rfl | ha
    · exact hcm
    · exact List.mem_of_mem_erase hdm
    · exact hsub a ha
  · exact extend_cover (extend_cover hcov)

-- Scalar cores of the new degree-nine incidence contradiction.
theorem reference_pair_contradiction (k S I : Nat) (Ile : I ≤ 1)
    (hlo : 48 + k ≤ S + 2 * I) (hhi : S ≤ 44 + k) : False := by omega

theorem coverage_contradiction (h delta sumc : Nat)
    (hd : delta + h ≥ 25) (hu : sumc + delta ≤ 133)
    (hl : sumc ≥ 110 + h) : False := by omega

#print axioms double_count
#print axioms pair_cover
#print axioms nine_cover
#print axioms reference_pair_contradiction
#print axioms coverage_contradiction
end Order25Cover130
