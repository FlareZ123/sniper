import SignedLadder63

/-! Agent 17: exact worst-case sharp component rejection budget for signed sums.
The original parser is imported unchanged. -/
namespace SharpSignedBasis17
open SignedLadder63 SignedLadder63.Atom SignedLadder63.Mode

def freshCount : List Mode → Nat
  | [] => 0
  | fresh :: ms => freshCount ms + 1
  | _ :: ms => freshCount ms

/-- An active singleton-run is redundant immediately before a plus slot. -/
theorem run_plus (ms : List Mode) (xs : List Atom) :
    accepts (run :: plus :: ms) xs = accepts (plus :: ms) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · simpa [accepts, step] using ih
    · rfl
    · rfl

/-- Prefixing the same active run preserves equality of residual languages. -/
theorem run_congr (ms ns : List Mode)
    (h : ∀ xs, accepts ms xs = accepts ns xs) (xs : List Atom) :
    accepts (run :: ms) xs = accepts (run :: ns) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · simpa [accepts, step] using ih
    · simpa [accepts, step] using h (dec :: xs)
    · simpa [accepts, step] using h (other :: xs)

/-- Reading an N component always spends an unused minus. -/
theorem other_decrease (ms ns : List Mode)
    (h : step ms other = some ns) : freshCount ns < freshCount ms := by
  induction ms with
  | nil => simp [step] at h
  | cons m ms ih =>
    cases m <;> simp only [step] at h
    · exact ih h
    · cases h; simp [freshCount]
    · exact ih h

/-- Reading D either spends a minus or leaves an equivalent plus-headed language. -/
theorem dec_dichotomy (ms ns : List Mode) (h : step ms dec = some ns) :
    freshCount ns < freshCount ms ∨
    (freshCount ns = freshCount ms ∧ (∃ tail, ns = plus :: tail) ∧
      ∀ xs, accepts ms xs = accepts ns xs) := by
  induction ms with
  | nil => simp [step] at h
  | cons m ms ih =>
    cases m <;> simp only [step] at h
    · cases h
      exact Or.inr ⟨rfl, ⟨ms, rfl⟩, fun _ => rfl⟩
    · cases h
      left; simp [freshCount]
    · rcases ih h with hlt | ⟨heq, ⟨tail, ht⟩, hlang⟩
      · exact Or.inl hlt
      · right
        refine ⟨heq, ⟨tail, ht⟩, ?_⟩
        intro xs
        calc
          accepts (run :: ms) xs = accepts (run :: ns) xs := run_congr ms ns hlang xs
          _ = accepts ns xs := by rw [ht]; exact run_plus tail xs

/-- A successful transition either reduces the number of fresh minus slots,
or leaves an identical residual language without spending a minus. -/
theorem step_fresh (ms ns : List Mode) (x : Atom)
    (h : step ms x = some ns) :
    freshCount ns < freshCount ms ∨
    (freshCount ns = freshCount ms ∧ ∀ xs, accepts ms xs = accepts ns xs) := by
  cases x
  · cases ms with
    | nil => simp [step] at h
    | cons m ms =>
      cases m <;> simp only [step] at h <;> cases h
      · exact Or.inr ⟨rfl, fun _ => rfl⟩
      · left; simp [freshCount]
      · exact Or.inr ⟨rfl, fun _ => rfl⟩
  · rcases dec_dichotomy ms ns h with hlt | ⟨heq, _, hlang⟩
    · exact Or.inl hlt
    · exact Or.inr ⟨heq, hlang⟩
  · exact Or.inl (other_decrease ms ns h)

/-- Sharp worst-case rejection bound: retain at most one atom per fresh minus,
plus the final rejected atom. This holds for arbitrary cursor lists. -/
theorem short_bad_subword_minus (ms : List Mode) (xs : List Atom)
    (h : accepts ms xs = false) :
    ∃ ys, ys.Sublist xs ∧ accepts ms ys = false ∧
      ys.length ≤ freshCount ms + 1 := by
  induction xs generalizing ms with
  | nil => simp [accepts] at h
  | cons x xs ih =>
    cases hs : step ms x with
    | none =>
      refine ⟨[x], List.Sublist.cons_cons x (List.nil_sublist _), ?_, by simp⟩
      simp [accepts, hs]
    | some ns =>
      have hn : accepts ns xs = false := by simpa [accepts, hs] using h
      obtain ⟨ys, hsub, hbad, hlen⟩ := ih ns hn
      rcases step_fresh ms ns x hs with hlt | ⟨heq, hlang⟩
      · refine ⟨x :: ys, List.Sublist.cons_cons x hsub, ?_, ?_⟩
        · simp [accepts, hs, hbad]
        · simp; omega
      · exact ⟨ys, List.Sublist.cons x hsub, (hlang ys).trans hbad, by omega⟩

#print axioms run_plus
#print axioms run_congr
#print axioms other_decrease
#print axioms dec_dichotomy
#print axioms step_fresh
#print axioms short_bad_subword_minus
end SharpSignedBasis17
