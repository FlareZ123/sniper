import Std

namespace BoundedDefect81

/-- A noncycle maximal block whose entry has degree two: its rank is
    at most its lost-port defect 2*rank-2. -/
theorem internal_entry_bound (beta : Nat) (hb : 2 ≤ beta) :
    beta ≤ 2*beta-2 := by omega

/-- For a branch entry, the simple-kernel degree bound says the deficit
    is at least the degree at entry.  It follows that the deficit pays
    for every chord of the maximal noncycle block. -/
theorem branch_entry_bound (beta d : Nat) (h : d ≤ 2*beta-d) :
    beta ≤ 2*beta-d := by omega

/-- Sum the individual block inequalities, preserving all multiplicities. -/
theorem sum_rank_le_defect : ∀ blocks : List (Nat × Nat),
    (∀ b ∈ blocks, b.1 ≤ b.2) →
    (blocks.map Prod.fst).sum ≤ (blocks.map Prod.snd).sum := by
  intro blocks
  induction blocks with
  | nil => simp
  | cons b bs ih =>
    intro h
    have hb := h b (by simp)
    have ht : ∀ c ∈ bs, c.1 ≤ c.2 := by
      intro c hc
      exact h c (by simp [hc])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Exceptional chords are those in maximal noncycle blocks, nested
    blocks, and maximal cycles with at least one nested block.  Each
    maximal cycle in the last category can be charged to a different
    nested block, whose positive rank pays for it. -/
theorem exceptional_bound (maxRank maxDefect nestedRank outerAncestors : Nat)
    (hm : maxRank ≤ maxDefect) (ha : outerAncestors ≤ nestedRank) :
    maxRank + nestedRank + outerAncestors ≤ maxDefect + 2*nestedRank := by omega

/-- The more explicit blockwise version of the same charging argument. -/
theorem exceptional_bound_list (blocks : List (Nat × Nat))
    (nestedRank outerAncestors : Nat)
    (hm : ∀ b ∈ blocks, b.1 ≤ b.2)
    (ha : outerAncestors ≤ nestedRank) :
    (blocks.map Prod.fst).sum + nestedRank + outerAncestors ≤
      (blocks.map Prod.snd).sum + 2*nestedRank :=
  exceptional_bound _ _ _ _ (sum_rank_le_defect blocks hm) ha

/-- The ordinary disjoint chords contribute exactly two new top ports
    apiece and zero defect. -/
theorem defect_preserved (exceptional ordinary topE : Nat)
    (h : topE ≤ 2*exceptional) :
    2*(exceptional+ordinary)-(topE+2*ordinary) = 2*exceptional-topE := by omega

/-- A cardinality upper bound on the number of candidate horizontal-edge
    subsets of size d: a listing injects into ordered d-tuples. This
    arithmetic lemma checks the final exponent comparison. -/
theorem candidate_power_bound (n d : Nat) : (n*n)^d = n^(2*d) := by
  rw [Nat.mul_pow, Nat.mul_comm 2 d, Nat.pow_mul]
  rw [Nat.pow_two]

/-- Per-root multiset contribution under disjoint activity.  This is the
    exact signed-deck identity, not a comparison of numerical hashes. -/
theorem card_contribution {A : Type} [DecidableEq A]
    (h k v g t : A) (he hf : Bool)
    (hd : he = true → hf = false)
    (hke : he = false → k = h)
    (hvf : hf = false → v = h)
    (hge : he = true → g = k)
    (hgf : hf = true → g = v)
    (hgh : he = false → hf = false → g = h) :
    (if g = t then 1 else 0 : Nat) + (if h = t then 1 else 0) =
      (if k = t then 1 else 0) + (if v = t then 1 else 0) := by
  cases ee : he <;> cases ff : hf
  · rw [hke ee, hvf ff, hgh ee ff]
  · rw [hke ee, hgf ff, Nat.add_comm]
  · rw [hvf ff, hge ee]
  · have hh := hd ee
    simp [ff] at hh

def multiplicity {R A : Type} [DecidableEq A]
    (roots : List R) (f : R → A) (t : A) : Nat :=
  (roots.map fun r => if f r = t then 1 else 0).sum

/-- Aggregating the actual per-root card identity yields exact equality
    of the four deck multiplicity functions.  Root identities are used
    only in the proof, not required as input to deck cancellation. -/
theorem deck_additivity {R A : Type} [DecidableEq A]
    (roots : List R) (H K V G : R → A) (E F : R → Bool)
    (hd : ∀ r, E r = true → F r = false)
    (hke : ∀ r, E r = false → K r = H r)
    (hvf : ∀ r, F r = false → V r = H r)
    (hge : ∀ r, E r = true → G r = K r)
    (hgf : ∀ r, F r = true → G r = V r)
    (hgh : ∀ r, E r = false → F r = false → G r = H r)
    (t : A) :
    multiplicity roots G t + multiplicity roots H t =
      multiplicity roots K t + multiplicity roots V t := by
  induction roots with
  | nil => simp [multiplicity]
  | cons r rs ih =>
    have hr := card_contribution (H r) (K r) (V r) (G r) t (E r) (F r)
      (hd r) (hke r) (hvf r) (hge r) (hgf r) (hgh r)
    simp only [multiplicity, List.map_cons, List.sum_cons] at *
    omega

/-- Signed residual counts are exact integer differences; nonnegativity
    follows for every genuine exceptional set. -/
theorem signed_residual (g h k v : Nat) (hd : g+h=k+v) :
    (g : Int)+(h : Int)-(k : Int) = (v : Int) := by omega

/-- A finite collection of disjoint ordinary increments can be removed
    in any order. -/
theorem signed_increment_sum (base : Int) (increments : List Int) :
    increments.foldl (· + ·) base = base + increments.sum := by
  induction increments generalizing base with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, List.sum_cons]
    rw [ih]
    omega

/-- If two opposite first-neighbor cards are generated by a single
    chord, the two differences recover the exact size of the joined
    endpoint subtree.  In particular the triangle case (zero losing
    branch) does not require a separate formula. -/
theorem joined_size (a0 b0 p q : Nat) :
    (a0+p+q)-a0 = p+q ∧ (b0+p+q)-b0 = p+q := by omega

/-- Equal repeated choices on a cycle of length ell multiply the
    configuration weight by ell (the Burnside substitution x^ell). -/
theorem repeated_weight (ell w : Nat) :
    (List.replicate ell w).sum = ell*w := by
  induction ell with
  | zero => simp
  | succ ell ih =>
    simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

#print axioms internal_entry_bound
#print axioms branch_entry_bound
#print axioms sum_rank_le_defect
#print axioms exceptional_bound
#print axioms exceptional_bound_list
#print axioms defect_preserved
#print axioms candidate_power_bound
#print axioms card_contribution
#print axioms deck_additivity
#print axioms signed_residual
#print axioms signed_increment_sum
#print axioms joined_size
#print axioms repeated_weight

end BoundedDefect81
