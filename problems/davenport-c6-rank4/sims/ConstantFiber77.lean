import Std

namespace ConstantFiber77

/- The exact search keeps the set of attainable sums of the assigned nonbasis
   types, including the empty sum. All nonempty basis sums are forbidden at zero
   separately by basis independence. Each positive count is checked against
   the negative basis sum set. The invariant below works for any additive
   presentation; it needs no ring axioms. -/

def reach (add : G → G → G) (multiple : Nat → G → G)
    (S : List G) (n : Nat) (v : G) : List G :=
  S ++ (List.range n).flatMap (fun i => S.map (fun s => add s (multiple (i+1) v)))

def positiveReach (add : G → G → G) (multiple : Nat → G → G)
    (S : List G) (n : Nat) (v : G) : List G :=
  (List.range n).flatMap (fun i => S.map (fun s => add s (multiple (i+1) v)))

def permissible (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S : List G) (n : Nat) (v : G) : Prop :=
  ∀ s ∈ S, ∀ i < n, ¬ forbid (add s (multiple (i+1) v))

theorem mem_positiveReach (add : G → G → G) (multiple : Nat → G → G)
    (S : List G) (n : Nat) (v t : G) :
    t ∈ positiveReach add multiple S n v ↔
      ∃ s ∈ S, ∃ i < n, add s (multiple (i+1) v) = t := by
  simp only [positiveReach, List.mem_flatMap, List.mem_range, List.mem_map]
  constructor
  · rintro ⟨i, hi, s, hs, h⟩
    exact ⟨s, hs, i, hi, h⟩
  · rintro ⟨s, hs, i, hi, h⟩
    exact ⟨i, hi, s, hs, h⟩

theorem permissible_iff (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S : List G) (n : Nat) (v : G) :
    permissible add multiple forbid S n v ↔
      ∀ t ∈ positiveReach add multiple S n v, ¬ forbid t := by
  constructor
  · intro h t ht
    obtain ⟨s, hs, i, hi, eq⟩ := (mem_positiveReach add multiple S n v t).mp ht
    rw [← eq]; exact h s hs i hi
  · intro h s hs i hi
    apply h
    exact (mem_positiveReach add multiple S n v _).mpr ⟨s, hs, i, hi, rfl⟩

theorem permissible_union (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S T : List G) (n : Nat) (v : G) :
    permissible add multiple forbid (S ++ T) n v ↔
      permissible add multiple forbid S n v ∧ permissible add multiple forbid T n v := by
  simp only [permissible, List.mem_append]
  constructor
  · intro h; exact ⟨fun s hs i hi => h s (Or.inl hs) i hi,
                     fun s hs i hi => h s (Or.inr hs) i hi⟩
  · rintro ⟨hS,hT⟩ s (hs|ht) i hi
    · exact hS s hs i hi
    · exact hT s ht i hi

theorem permissible_congr (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S T : List G) (n : Nat) (v : G)
    (h : ∀ t, t ∈ S ↔ t ∈ T) :
    permissible add multiple forbid S n v ↔ permissible add multiple forbid T n v := by
  constructor
  · intro hs s ht i hi; exact hs s ((h s).mpr ht) i hi
  · intro ht s hs i hi; exact ht s ((h s).mp hs) i hi

/- Dedupe and intersect the stored domain only with new, previously unseen sums.
   The theorem is exact even when many different subsets give the same sum. -/
theorem incremental_domain (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S fresh : List G) (n k : Nat) (v w : G)
    (h : ∀ t, t ∈ reach add multiple S n v ↔ t ∈ S ++ fresh) :
    permissible add multiple forbid (reach add multiple S n v) k w ↔
      permissible add multiple forbid S k w ∧ permissible add multiple forbid fresh k w := by
  exact (permissible_congr add multiple forbid _ _ k w h).trans
    (permissible_union add multiple forbid S fresh k w)

/- The positive-count checks are precisely what is needed to prevent a
   nonempty subset of assigned nonbasis types from canceling a basis subset.
   Treat the already-checked prefix separately from the empty sum. -/
def nonemptySums (add : G → G → G) (multiple : Nat → G → G)
    (allS oldNonempty : List G) (n : Nat) (v : G) : List G :=
  oldNonempty ++ positiveReach add multiple allS n v

theorem exact_extension (add : G → G → G) (multiple : Nat → G → G)
    (forbid : G → Prop) (S oldNonempty : List G) (n : Nat) (v : G) :
    (∀ t ∈ nonemptySums add multiple S oldNonempty n v, ¬ forbid t) ↔
      (∀ t ∈ oldNonempty, ¬ forbid t) ∧ permissible add multiple forbid S n v := by
  constructor
  · intro h
    refine ⟨?_, (permissible_iff add multiple forbid S n v).mpr ?_⟩
    · intro t ht; exact h t (List.mem_append_left _ ht)
    · intro t ht; exact h t (List.mem_append_right _ ht)
  · rintro ⟨hOld,hNew⟩ t ht
    rw [nonemptySums, List.mem_append] at ht
    exact ht.elim (hOld t) ((permissible_iff add multiple forbid S n v).mp hNew t)

/- Independence of the four normalized odd basis labels means every zero odd
   sum of basis counts has each count divisible by five. Odd binary parity of
   any nonzero five-count then prohibits a zero in an independent high set. -/
theorem basis_counts (a b c d : Nat) (ha : a ≤ 7) (hb : b ≤ 7)
    (hc : c ≤ 7) (hd : d ≤ 7)
    (h1 : a % 5 = 0) (h2 : b % 5 = 0) (h3 : c % 5 = 0) (h4 : d % 5 = 0) :
    (a = 0 ∨ a = 5) ∧ (b = 0 ∨ b = 5) ∧ (c = 0 ∨ c = 5) ∧ (d = 0 ∨ d = 5) := by omega

theorem binary_odd_count (a : Nat) (h : a ≤ 7) (h5 : a % 5 = 0) (h2 : a % 2 = 0) : a = 0 := by omega

/- The linear residual relaxation is valid: 13 pair forms contribute a common
   scalar 2^13. Its inverse mod 5 is 3. -/
theorem scalar_normalization : (2^13 : Nat) % 5 = 2 ∧ (2*3 : Nat) % 5 = 1 := by decide

#print axioms mem_positiveReach
#print axioms permissible_iff
#print axioms permissible_union
#print axioms permissible_congr
#print axioms incremental_domain
#print axioms exact_extension
#print axioms basis_counts
#print axioms binary_odd_count
#print axioms scalar_normalization

end ConstantFiber77
