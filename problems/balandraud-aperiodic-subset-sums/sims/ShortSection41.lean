import Std

namespace ShortSection41

/-- Agreement of short distinct-term lifts. In an additive group this is
    implied by the absence of a signed nonzero kernel relation on at most b
    distinct terms: cancel common terms of the two lists. -/
def ShortAgree {S G Q : Type} (sum : List S → G) (pi : G → Q) (b : Nat) : Prop :=
  ∀ xs ys : List S, xs.Nodup → ys.Nodup → xs.length + ys.length ≤ b →
    pi (sum xs) = pi (sum ys) → sum xs = sum ys

/-- A list sum with explicit additive operation and neutral element. -/
def listSum {S G : Type} (z : G) (plus : G → G → G) (value : S → G) : List S → G
  | [] => z
  | s :: xs => plus (value s) (listSum z plus value xs)

def onlyIn {S : Type} [DecidableEq S] (xs ys : List S) : List S :=
  xs.filter (fun x => decide (x ∉ ys))

def common {S : Type} [DecidableEq S] (xs ys : List S) : List S :=
  xs.filter (fun x => decide (x ∈ ys))

theorem sum_perm {S G : Type} (z : G) (plus : G → G → G) (value : S → G)
    (assoc : ∀ a b c, plus (plus a b) c = plus a (plus b c))
    (comm : ∀ a b, plus a b = plus b a) {xs ys : List S} (h : xs.Perm ys) :
    listSum z plus value xs = listSum z plus value ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [listSum, ih]
  | swap x y l =>
    simp only [listSum]
    rw [← assoc, comm (value y) (value x), assoc]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem sum_partition {S G : Type} [DecidableEq S]
    (z : G) (plus : G → G → G) (value : S → G)
    (left0 : ∀ a, plus z a = a)
    (assoc : ∀ a b c, plus (plus a b) c = plus a (plus b c))
    (comm : ∀ a b, plus a b = plus b a) (xs ys : List S) :
    listSum z plus value xs =
      plus (listSum z plus value (onlyIn xs ys)) (listSum z plus value (common xs ys)) := by
  induction xs with
  | nil => simp [onlyIn, common, listSum, left0]
  | cons x xs ih =>
    by_cases h : x ∈ ys
    · simp [onlyIn, common, h, listSum] at ih ⊢
      rw [ih, ← assoc, comm (value x), assoc]
    · simp [onlyIn, common, h, listSum] at ih ⊢
      rw [ih, assoc]

theorem common_perm {S : Type} [DecidableEq S] {xs ys : List S}
    (hx : xs.Nodup) (hy : ys.Nodup) : (common xs ys).Perm (common ys xs) := by
  apply (List.perm_ext_iff_of_nodup (List.Pairwise.filter _ hx) (List.Pairwise.filter _ hy)).mpr
  intro a
  simp [List.mem_filter, and_comm]

/-- The exact symmetric-difference size, not the sum of representation
    lengths, suffices. Formalizes the cancellation from the signed
    distinct-term relation premise used in BGGH. -/
theorem exactDifferenceAgreement {S G Q : Type} [DecidableEq S]
    (z : G) (plus : G → G → G) (value : S → G)
    (qplus : Q → Q → Q) (pi : G → Q)
    (left0 : ∀ a, plus z a = a)
    (assoc : ∀ a b c, plus (plus a b) c = plus a (plus b c))
    (comm : ∀ a b, plus a b = plus b a)
    (hpi : ∀ a b, pi (plus a b) = qplus (pi a) (pi b))
    (cancelQ : ∀ a b c, qplus a c = qplus b c → a = b)
    (b : Nat)
    (disjointAgree : ∀ xs ys : List S, xs.Nodup → ys.Nodup →
      (∀ s, s ∈ xs → s ∉ ys) → xs.length + ys.length ≤ b →
      pi (listSum z plus value xs) = pi (listSum z plus value ys) →
      listSum z plus value xs = listSum z plus value ys)
    (xs ys : List S) (hx : xs.Nodup) (hy : ys.Nodup)
    (hsize : (onlyIn xs ys).length + (onlyIn ys xs).length ≤ b)
    (heq : pi (listSum z plus value xs) = pi (listSum z plus value ys)) :
    listSum z plus value xs = listSum z plus value ys := by
  have h1 := sum_partition z plus value left0 assoc comm xs ys
  have h2 := sum_partition z plus value left0 assoc comm ys xs
  have hcommon := sum_perm z plus value assoc comm (common_perm hx hy)
  rw [← hcommon] at h2
  rw [h1, h2, hpi, hpi] at heq
  have hdiff := cancelQ _ _ _ heq
  have hdis : ∀ s, s ∈ onlyIn xs ys → s ∉ onlyIn ys xs := by
    intro s h hs
    simp only [onlyIn, List.mem_filter, decide_eq_true_eq] at h hs
    exact h.2 hs.1
  have hsum := disjointAgree (onlyIn xs ys) (onlyIn ys xs)
    (List.Pairwise.filter _ hx) (List.Pairwise.filter _ hy) hdis hsize hdiff
  rw [h1, h2, hsum]

/-- Standard total-length version follows by filtering. -/
theorem shortAgreeOfDisjoint {S G Q : Type} [DecidableEq S]
    (z : G) (plus : G → G → G) (value : S → G)
    (qplus : Q → Q → Q) (pi : G → Q)
    (left0 : ∀ a, plus z a = a)
    (assoc : ∀ a b c, plus (plus a b) c = plus a (plus b c))
    (comm : ∀ a b, plus a b = plus b a)
    (hpi : ∀ a b, pi (plus a b) = qplus (pi a) (pi b))
    (cancelQ : ∀ a b c, qplus a c = qplus b c → a = b)
    (b : Nat)
    (disjointAgree : ∀ xs ys : List S, xs.Nodup → ys.Nodup →
      (∀ s, s ∈ xs → s ∉ ys) → xs.length + ys.length ≤ b →
      pi (listSum z plus value xs) = pi (listSum z plus value ys) →
      listSum z plus value xs = listSum z plus value ys) :
    ShortAgree (listSum z plus value) pi b := by
  intro xs ys hx hy hsize heq
  apply exactDifferenceAgreement z plus value qplus pi left0 assoc comm hpi cancelQ b disjointAgree xs ys hx hy _ heq
  have h1 := List.length_filter_le (fun x => decide (x ∉ ys)) xs
  have h2 := List.length_filter_le (fun x => decide (x ∉ xs)) ys
  exact Nat.le_trans (Nat.add_le_add h1 h2) hsize

/-- A fixed short lift for each quotient point, with compatible short
    edge witnesses. The size condition may vary by edge. This generalizes
    the uniform one-deletion coverage lemma. No bound on the length or
    distinctness of the generating word is required. -/
theorem edgeSectionImpossible {S G Q : Type}
    (z : G) (sum : List S → G) (pi : G → Q)
    (step : S → G → G) (next : S → Q → Q)
    (hs0 : sum [] = z)
    (hs : ∀ s xs, sum (s :: xs) = step s (sum xs))
    (hpi : ∀ s g, pi (step s g) = next s (pi g))
    (hgen : ∀ g, ∃ xs, sum xs = g)
    (hkernel : ∃ g, pi g = pi z ∧ g ≠ z)
    (b : Nat) (agree : ShortAgree sum pi b)
    (rep : Q → List S)
    (hrep : ∀ q, (rep q).Nodup ∧ (rep q).length ≤ b ∧ pi (sum (rep q)) = q)
    (hedge : ∀ (s : S) (q : Q), ∃ xs : List S,
      xs.Nodup ∧ s ∉ xs ∧ pi (sum xs) = q ∧
      xs.length + (rep q).length ≤ b ∧
      xs.length + 1 + (rep (next s q)).length ≤ b) : False := by
  let f : Q → G := fun q => sum (rep q)
  have hf0 : f (pi z) = z := by
    change sum (rep (pi z)) = z
    have hzero : sum (rep (pi z)) = sum [] := by
      apply agree
      · exact (hrep (pi z)).1
      · simp
      · simpa using (hrep (pi z)).2.1
      · rw [(hrep (pi z)).2.2, hs0]
    exact hzero.trans hs0
  have hfstep (s : S) (q : Q) : f (next s q) = step s (f q) := by
    obtain ⟨xs, hnd, hnot, hq, hsize, hsize'⟩ := hedge s q
    have heq : sum xs = f q := by
      apply agree xs (rep q) hnd (hrep q).1 hsize
      rw [hq, (hrep q).2.2]
    have heq' : sum (s :: xs) = f (next s q) := by
      apply agree (s :: xs) (rep (next s q))
      · exact List.nodup_cons.mpr ⟨hnot, hnd⟩
      · exact (hrep (next s q)).1
      · simp only [List.length_cons]; omega
      · rw [hs, hpi, hq, (hrep (next s q)).2.2]
    rw [← heq', hs, heq]
  have hword : ∀ xs, f (pi (sum xs)) = sum xs := by
    intro xs
    induction xs with
    | nil => simpa only [hs0] using hf0
    | cons s xs ih => rw [hs, hpi, hfstep, ih]
  obtain ⟨g, hg, hneq⟩ := hkernel
  obtain ⟨xs, hxs⟩ := hgen g
  have h := hword xs
  rw [hxs, hg, hf0] at h
  exact hneq h.symm

/-- The uniform one-deletion short-sum section criterion used in A94's
    finite rank-two BGGH reduction. -/
theorem robustSectionImpossible {S G Q : Type} [Nonempty S]
    (z : G) (sum : List S → G) (pi : G → Q)
    (step : S → G → G) (next : S → Q → Q)
    (hs0 : sum [] = z)
    (hs : ∀ s xs, sum (s :: xs) = step s (sum xs))
    (hpi : ∀ s g, pi (step s g) = next s (pi g))
    (hgen : ∀ g, ∃ xs, sum xs = g)
    (hkernel : ∃ g, pi g = pi z ∧ g ≠ z)
    (k b : Nat) (hb : 2*k+1 ≤ b) (agree : ShortAgree sum pi b)
    (cover : ∀ (s : S) (q : Q), ∃ xs : List S,
      xs.Nodup ∧ s ∉ xs ∧ xs.length ≤ k ∧ pi (sum xs) = q) : False := by
  let s0 : S := Classical.choice (inferInstance : Nonempty S)
  let rep : Q → List S := fun q => Classical.choose (cover s0 q)
  have hrep (q : Q) : (rep q).Nodup ∧ (rep q).length ≤ k ∧ pi (sum (rep q)) = q := by
    have h := Classical.choose_spec (cover s0 q)
    exact ⟨h.1, h.2.2.1, h.2.2.2⟩
  apply edgeSectionImpossible z sum pi step next hs0 hs hpi hgen hkernel b agree rep
  · intro q
    obtain ⟨hnd, hlen, hq⟩ := hrep q
    exact ⟨hnd, by omega, hq⟩
  · intro s q
    obtain ⟨xs, hnd, hnot, hlen, hq⟩ := cover s q
    have h1 := (hrep q).2.1
    have h2 := (hrep (next s q)).2.1
    exact ⟨xs, hnd, hnot, hq, by omega, by omega⟩

#print axioms sum_perm
#print axioms sum_partition
#print axioms common_perm
#print axioms exactDifferenceAgreement
#print axioms shortAgreeOfDisjoint
#print axioms edgeSectionImpossible
#print axioms robustSectionImpossible
end ShortSection41
