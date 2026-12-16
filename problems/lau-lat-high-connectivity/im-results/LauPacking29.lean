import Std

namespace LauPacking29

-- A finite pigeonhole principle, followed by a least-missing witness.
theorem missingAux (used : List Nat) (n : Nat) :
    (∀ x < n, x ∈ used) ∨ ∃ a < n, a ∉ used ∧ ∀ x < a, x ∈ used := by
  induction n with
  | zero => exact Or.inl (by omega)
  | succ n ih =>
    rcases ih with h | ⟨a, ha, hnot, hmin⟩
    · by_cases hm : n ∈ used
      · left
        intro x hx
        by_cases he : x = n
        · simpa [he] using hm
        · exact h x (by omega)
      · exact Or.inr ⟨n, by omega, hm, h⟩
    · exact Or.inr ⟨a, by omega, hnot, hmin⟩

theorem leastMissing (used : List Nat) :
    ∃ a ≤ used.length, a ∉ used ∧ ∀ x < a, x ∈ used := by
  rcases missingAux used (used.length + 1) with h | ⟨a, ha, hn, hm⟩
  · have hs : List.range (used.length + 1) ⊆ used := by
      intro x hx
      exact h x (List.mem_range.mp hx)
    have hb := List.Nodup.length_le_of_subset List.nodup_range hs
    simp only [List.length_range] at hb
    omega
  · exact ⟨a, by omega, hn, hm⟩

def endpoints (ps : List (Nat × Nat)) : List Nat :=
  ps.flatMap (fun p => [p.1, p.2])

def gap (p : Nat × Nat) : Nat := p.2 - p.1

@[simp] theorem endpoints_cons (p : Nat × Nat) (ps : List (Nat × Nat)) :
    endpoints (p :: ps) = p.1 :: p.2 :: endpoints ps := by
  simp [endpoints]

@[simp] theorem length_endpoints (ps : List (Nat × Nat)) :
    (endpoints ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp only [endpoints_cons, List.length_cons, ih]; omega

theorem mem_endpoints (x : Nat) (ps : List (Nat × Nat)) :
    x ∈ endpoints ps ↔ ∃ p ∈ ps, x = p.1 ∨ x = p.2 := by
  simp [endpoints, List.mem_flatMap]

-- Input gaps are in decreasing order, since the recursion packs the tail
-- (smaller gaps) first. The invariant certifies every smaller integer up to
-- each previous first endpoint was already used. No greedy collision is possible.
theorem differencePacking (gs : List Nat) (D : Nat) (hD : 0 < D)
    (hs : gs.Pairwise (fun a b => b ≤ a))
    (hp : ∀ g ∈ gs, 0 < g ∧ g ≤ D) :
    ∃ ps : List (Nat × Nat),
      ps.map gap = gs ∧ (endpoints ps).Nodup ∧
      (∀ p ∈ ps, p.1 < p.2) ∧
      (∀ p ∈ ps, ∀ x ≤ p.1, x ∈ endpoints ps) ∧
      (∀ x ∈ endpoints ps, x < 2 * gs.length + D - 1) := by
  induction gs with
  | nil =>
    refine ⟨[], rfl, ?_, ?_, ?_, ?_⟩ <;> simp [endpoints]
  | cons m gs ih =>
    have hm := hp m (by simp)
    have hs' := List.pairwise_cons.mp hs
    obtain ⟨ps, hmap, hnd, hpos, hcov, hbound⟩ :=
      ih hs'.2 (fun g hg => hp g (by simp [hg]))
    obtain ⟨a, ha, hnot, hmin⟩ := leastMissing (endpoints ps)
    have hlen : ps.length = gs.length := by
      have hh := congrArg List.length hmap
      simpa using hh
    have ha' : a ≤ 2 * gs.length := by simpa [hlen] using ha
    have hfirst : ∀ p ∈ ps, p.1 < a := by
      intro p hmem
      by_cases hn : p.1 < a
      · exact hn
      · exact False.elim (hnot (hcov p hmem a (by omega)))
    have hsecond : ∀ p ∈ ps, p.2 < a + m := by
      intro p hmem
      have hh : gap p ∈ gs := by
        rw [← hmap]
        exact List.mem_map_of_mem hmem
      have hgap := hs'.1 (gap p) hh
      have hf := hfirst p hmem
      have hpo := hpos p hmem
      unfold gap at hgap
      omega
    have hbnot : a + m ∉ endpoints ps := by
      intro hmem
      obtain ⟨p, hp', he | he⟩ := (mem_endpoints _ _).mp hmem
      · have := hfirst p hp'; omega
      · have := hsecond p hp'; omega
    refine ⟨(a, a+m) :: ps, ?_, ?_, ?_, ?_, ?_⟩
    · simp [gap, hmap]
    · simp only [endpoints_cons, List.nodup_cons]
      refine ⟨?_, hbnot, hnd⟩
      simp only [List.mem_cons, not_or]
      exact ⟨by omega, hnot⟩
    · intro p hmem
      rcases List.mem_cons.mp hmem with he | he
      · subst p; simp; omega
      · exact hpos p he
    · intro p hmem x hx
      rcases List.mem_cons.mp hmem with he | he
      · subst p
        by_cases hxa : x = a
        · simp [hxa]
        · have hh := hmin x (by omega)
          simp [hh]
      · have hh := hcov p he x hx
        simp [hh]
    · intro x hx
      simp only [endpoints_cons, List.mem_cons] at hx
      rcases hx with he | he | he
      · subst x; simp only [List.length_cons]; omega
      · subst x; simp only [List.length_cons]; omega
      · have := hbound x he
        simp only [List.length_cons]; omega

-- Separation of lower and upper endpoints for sorted sum requests. All
-- endpoints fit in [0,Q), and the reserved middle interval is untouched.
theorem sumEndpoint (Q C n i j ci cj : Nat)
    (hQ : 2*n + C ≤ Q) (hi : i < n) (hj : j < n)
    (hc : 1 ≤ ci ∧ ci ≤ C) (hcj : 1 ≤ cj ∧ cj ≤ C)
    (hij : i < j) (hs : ci ≤ cj) :
    n ≤ Q-ci-i ∧ Q-ci-i < Q ∧ Q-C-n < Q-ci-i ∧
    Q-cj-j < Q-ci-i ∧ (i + (Q-ci-i) = Q-ci) := by omega

-- A single bound simultaneously guarantees the sum pairs and the interval
-- needed for the greedy differences, even after padding to h pairs.
theorem middleCapacity (h ns nd Q C D : Nat)
    (hC : 1 ≤ C) (hD : 2 ≤ D) (hcount : ns+nd ≤ h)
    (hQ : 2*h + C + D - 2 ≤ Q) :
    2*ns + C ≤ Q ∧ 2*nd + D - 1 ≤ Q-C-2*ns+1 := by omega

theorem sumBounds (Q C n i c : Nat)
    (hQ : 2*n + C ≤ Q) (hi : i < n) (hc : 1 ≤ c ∧ c ≤ C) :
    n ≤ Q-c-i ∧ Q-c-i < Q ∧ Q-C-n < Q-c-i ∧
    i + (Q-c-i) = Q-c := by omega

theorem quarterBudget (n : Nat) : (3*n+3)/4 + n/4 = n := by omega

theorem labelBudget (d k h C D Q : Nat)
    (_hk : k ≤ d) (hh : h + k + 2 ≤ 3*d)
    (hCD : C+D ≤ k+6) (hQ : 6*d ≤ Q+k) :
    2*h+C+D-2 ≤ Q ∧ d+h ≤ Q := by omega

theorem physicalBudget (d k h H Q : Nat)
    (_hk : 1 ≤ k ∧ k ≤ d) (hH : H+3 ≤ 3*d) (hh : H+1 = h+k)
    (hQ : 6*d ≤ Q+k) : H+h ≤ Q := by omega

theorem smallClassBudget (d k h H Q : Nat)
    (hk : 1 ≤ k ∧ k ≤ d) (hh : h < d) (hH : H+1 = h+k)
    (hQ : 6*d ≤ Q+k) : H+h ≤ Q ∧ 2*h+d-1 ≤ Q := by omega

#print axioms leastMissing
#print axioms differencePacking
#print axioms sumEndpoint
#print axioms middleCapacity
#print axioms sumBounds
#print axioms quarterBudget
#print axioms labelBudget
#print axioms physicalBudget
#print axioms smallClassBudget
end LauPacking29
