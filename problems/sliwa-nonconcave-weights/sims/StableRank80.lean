import Std

/-! Finite combinatorial core of the stabilized rank criterion. Ordinal ranks,
well-foundedness and transfinite pruning are proved separately on paper. -/
namespace StableRank80

structure Step where
  remaining : Nat
  mass : Rat
  allowance : Rat

def valid (c : Nat) : List Step → Prop
  | [] => True
  | s :: ss => s.remaining ≤ c ∧ 0 ≤ s.allowance ∧
      (if s.remaining < c then s.mass ≤ 1 else s.mass ≤ s.allowance) ∧
      valid s.remaining ss

def mass (ss : List Step) : Rat := (ss.map Step.mass).sum
def allow (ss : List Step) : Rat := (ss.map Step.allowance).sum

def charges (c : Nat) : List Step → Nat
  | [] => 0
  | s :: ss => (if s.remaining < c then 1 else 0) + charges s.remaining ss

theorem charges_le (c : Nat) (ss : List Step) (h : valid c ss) :
    charges c ss ≤ c := by
  induction ss generalizing c with
  | nil => simp [charges]
  | cons s ss ih =>
    obtain ⟨hc, _, _, ht⟩ := h
    have hb := ih s.remaining ht
    simp only [charges]
    split <;> omega

-- The rank coefficient can pay for at most c unit contributions; every
-- non-drop contribution is covered by its prescribed small allowance.
theorem mass_le_charges (c : Nat) (ss : List Step) (h : valid c ss) :
    mass ss ≤ (charges c ss : Rat) + allow ss := by
  induction ss generalizing c with
  | nil => simp [mass, allow, charges] <;> grind
  | cons s ss ih =>
    obtain ⟨hc, ha, hm, ht⟩ := h
    have hb := ih s.remaining ht
    by_cases hd : s.remaining < c
    · simp [hd] at hm
      simp only [mass, allow, charges, List.map_cons, List.sum_cons, hd,
        ite_eq_left, Rat.natCast_add, Rat.natCast_ofNat] at *
      grind
    · simp [hd] at hm
      simp only [mass, allow, charges, List.map_cons, List.sum_cons, hd,
        ] at *
      grind

theorem mass_le_budget (c : Nat) (ss : List Step) (h : valid c ss) :
    mass ss ≤ (c : Rat) + allow ss := by
  have hc := (Rat.natCast_le_natCast).mpr (charges_le c ss h)
  have hm := mass_le_charges c ss h
  grind

-- When the very first nonempty block is a strict rank drop, its margin
-- pays for every later non-drop block, giving the exact unit cap.
theorem first_drop_cap (k : Nat) (s : Step) (ss : List Step) (margin : Rat)
    (hd : s.remaining < k) (hm : 0 < margin)
    (hfirst : s.mass ≤ 1-margin) (ht : valid s.remaining ss)
    (hallow : allow ss ≤ margin/2) : mass (s :: ss) < (k : Rat) := by
  have hn : s.remaining + 1 ≤ k := by omega
  have hc := (Rat.natCast_le_natCast).mpr hn
  have hb := mass_le_budget s.remaining ss ht
  simp only [Rat.natCast_add, Rat.natCast_ofNat] at hc
  change s.mass + mass ss < (k : Rat)
  grind

-- Finite average used at the successor stage of ordinal separation.
theorem average_small (c m : Nat) (ss : List Step) (eps : Rat)
    (h : valid c ss) (hm : 0 < m)
    (hbudget : (c : Rat) + allow ss < eps * (m : Rat)) :
    mass ss / (m : Rat) < eps := by
  have hpos : (0 : Rat) < (m : Rat) := by exact Rat.natCast_pos.mpr hm
  apply (Rat.div_lt_iff hpos).mpr
  have hb := mass_le_budget c ss h
  grind

-- A list appended with a new largest point has only old sublists or
-- old sublists followed by the new point.
theorem sublist_snoc_cases {s xs : List Nat} {n : Nat}
    (h : s.Sublist (xs ++ [n])) :
    s.Sublist xs ∨ ∃ t, t.Sublist xs ∧ s = t ++ [n] := by
  obtain ⟨l, r, he, hl, hr⟩ := List.sublist_append_iff.mp h
  rcases List.sublist_cons_iff.mp hr with hz | ⟨a, ha, hb⟩
  · have hnil := List.sublist_nil.mp hz
    left
    simpa [he, hnil] using hl
  · have hnil := List.sublist_nil.mp hb
    right
    exact ⟨l, hl, by simp [he, ha, hnil]⟩

-- Finite simultaneous eventual conditions, with an explicit threshold.
theorem finite_threshold (xs : List Nat) (P : List Nat → Nat → Prop)
    (h : ∀ s, s.Sublist xs → ∃ N, ∀ n ≥ N, P s n) :
    ∃ N, ∀ n ≥ N, ∀ s, s.Sublist xs → P s n := by
  induction xs generalizing P with
  | nil =>
    obtain ⟨N, hN⟩ := h [] (List.nil_sublist [])
    exact ⟨N, fun n hn s hs => by simpa [List.sublist_nil.mp hs] using hN n hn⟩
  | cons a xs ih =>
    obtain ⟨N, hN⟩ := ih P (fun s hs => h s (hs.cons a))
    obtain ⟨M, hM⟩ := ih (fun s n => P (a :: s) n)
      (fun s hs => h (a :: s) (hs.cons_cons a))
    refine ⟨max N M, ?_⟩
    intro n hn s hs
    rcases List.sublist_cons_iff.mp hs with hs | ⟨t, ht, hsub⟩
    · exact hN n (Nat.le_trans (Nat.le_max_left N M) hn) s hs
    · rw [ht]
      exact hM n (Nat.le_trans (Nat.le_max_right N M) hn) t hsub

-- Abstract rank comparison. I(s) means that whenever s lies in the
-- smaller family it lies in the larger one with strictly larger rank.
-- The eventual-child hypothesis is supplied by the stable-rank lemma.
def Good (I : List Nat → Prop) (xs : List Nat) : Prop :=
  ∀ s, s.Sublist xs → I s

theorem extension (I : List Nat → Prop) (B : Nat → Prop)
    (unbounded : ∀ N, ∃ n ≥ N, B n)
    (eventual : ∀ s, I s → ∃ N, ∀ n ≥ N, I (s ++ [n]))
    (xs : List Nat) (hg : Good I xs) (lower : Nat) :
    ∃ n ≥ lower, B n ∧ Good I (xs ++ [n]) := by
  obtain ⟨N, hN⟩ := finite_threshold xs (fun s n => I (s ++ [n]))
    (fun s hs => eventual s (hg s hs))
  obtain ⟨n, hn, hb⟩ := unbounded (max N lower)
  refine ⟨n, Nat.le_trans (Nat.le_max_right N lower) hn, hb, ?_⟩
  intro s hs
  rcases sublist_snoc_cases hs with hs | ⟨t, ht, he⟩
  · exact hg s hs
  · rw [he]
    exact hN n (Nat.le_trans (Nat.le_max_left N lower) hn) t ht

-- Make the rank comparison genuinely infinite using dependent recursion.
noncomputable def chain (I : List Nat → Prop) (B : Nat → Prop)
    (unbounded : ∀ N, ∃ n ≥ N, B n)
    (eventual : ∀ s, I s → ∃ N, ∀ n ≥ N, I (s ++ [n]))
    (h0 : I []) : Nat → {xs : List Nat // Good I xs ∧ xs.Pairwise (· < ·) ∧ ∀ x ∈ xs, B x}
  | 0 => ⟨[], by
      refine ⟨?_, by simp, by simp⟩
      intro s hs
      simpa [List.sublist_nil.mp hs] using h0⟩
  | m+1 => by
      let prev := chain I B unbounded eventual h0 m
      let lower := prev.val.foldl max 0 + 1
      let ex := extension I B unbounded eventual prev.val prev.property.1 lower
      let n := Classical.choose ex
      have hn := Classical.choose_spec ex
      refine ⟨prev.val ++ [n], hn.2.2, ?_, ?_⟩
      · rw [List.pairwise_append]
        refine ⟨prev.property.2.1, by simp, ?_⟩
        intro a ha b hb
        have hb' : b = n := by simpa using hb
        rw [hb']
        have hfold : ∀ (xs : List Nat) (start a : Nat), a ∈ xs → a ≤ xs.foldl max start := by
          intro xs
          induction xs with
          | nil => simp
          | cons x xs ih =>
            intro start a ha
            simp only [List.mem_cons, List.foldl_cons] at *
            rcases ha with rfl | ha
            · have hh : ∀ (ys : List Nat) (s : Nat), s ≤ ys.foldl max s := by
                intro ys
                induction ys with
                | nil => simp
                | cons y ys ih =>
                  intro s
                  simp only [List.foldl_cons]
                  exact Nat.le_trans (Nat.le_max_left s y) (ih (max s y))
              exact Nat.le_trans (Nat.le_max_right start a) (hh xs (max start a))
            · exact ih (max start x) a ha
        have ha' := hfold prev.val 0 a ha
        have hlow : prev.val.foldl max 0 + 1 ≤ n := hn.1
        omega
      · intro x hx
        rcases List.mem_append.mp hx with hx | hx
        · exact prev.property.2.2 x hx
        · have hx' : x = n := by simpa using hx
          simpa [hx'] using hn.2.1

-- Successive prefixes in the dependent construction really extend one another.
theorem chain_succ (I : List Nat → Prop) (B : Nat → Prop)
    (unbounded : ∀ N, ∃ n ≥ N, B n)
    (eventual : ∀ s, I s → ∃ N, ∀ n ≥ N, I (s ++ [n]))
    (h0 : I []) (m : Nat) :
    ∃ n, (chain I B unbounded eventual h0 (m+1)).val =
      (chain I B unbounded eventual h0 m).val ++ [n] := by
  let prev := chain I B unbounded eventual h0 m
  let n := Classical.choose (extension I B unbounded eventual prev.val prev.property.1 (prev.val.foldl max 0 + 1))
  exact ⟨n, rfl⟩

theorem chain_length (I : List Nat → Prop) (B : Nat → Prop)
    (unbounded : ∀ N, ∃ n ≥ N, B n)
    (eventual : ∀ s, I s → ∃ N, ∀ n ≥ N, I (s ++ [n]))
    (h0 : I []) (m : Nat) :
    (chain I B unbounded eventual h0 m).val.length = m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    obtain ⟨n, hn⟩ := chain_succ I B unbounded eventual h0 m
    rw [hn]
    simp [ih]

-- All finite subsets of the selected increasing sequence obey I:
-- here the sequence is represented by coherent finite prefixes of every size.
theorem comparison_prefixes (I : List Nat → Prop) (B : Nat → Prop)
    (unbounded : ∀ N, ∃ n ≥ N, B n)
    (eventual : ∀ s, I s → ∃ N, ∀ n ≥ N, I (s ++ [n]))
    (h0 : I []) :
    ∃ f : Nat → List Nat,
      (∀ m, (f m).length = m ∧ Good I (f m) ∧
          (f m).Pairwise (· < ·) ∧ ∀ x ∈ f m, B x) ∧
      (∀ m, ∃ n, f (m+1) = f m ++ [n]) := by
  let f := fun m => (chain I B unbounded eventual h0 m).val
  refine ⟨f, ?_, ?_⟩
  · intro m
    exact ⟨chain_length I B unbounded eventual h0 m,
      (chain I B unbounded eventual h0 m).property⟩
  · exact chain_succ I B unbounded eventual h0

#print axioms charges_le
#print axioms mass_le_charges
#print axioms mass_le_budget
#print axioms first_drop_cap
#print axioms average_small
#print axioms sublist_snoc_cases
#print axioms finite_threshold
#print axioms extension
#print axioms chain
#print axioms chain_succ
#print axioms chain_length
#print axioms comparison_prefixes
end StableRank80
