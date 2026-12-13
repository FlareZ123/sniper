import Std

namespace GulatiRay12

-- The combinatorial extraction works over any decidable linear order.
-- The distinguished element `1` is only an upper endpoint, not a field unit.
section Ordered
variable {α : Type} [LE α] [LT α] [DecidableLE α] [DecidableLT α]
  [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OfNat α 1]

def above (A : List α) (t : α) : Nat :=
  (A.filter (fun x => decide (t < x))).length

def between (A : List α) (u v : α) : List α :=
  A.filter (fun x => decide (u < x ∧ x ≤ v))

def diff (A B : List α) (t : α) : Int :=
  (above B t : Int) - (above A t : Int)

omit [OfNat α 1] in
theorem aboveSplit (A : List α) (u v : α) (huv : u ≤ v) :
    above A u = above A v + (between A u v).length := by
  induction A with
  | nil => simp [above, between]
  | cons a A ih =>
    simp only [above, between, List.filter_cons] at *
    by_cases h1 : u < a <;> by_cases h2 : v < a
    · have h3 : ¬ a ≤ v := Std.not_le.mpr h2
      simp [h1,h2,h3,ih] <;> omega
    · have h3 : a ≤ v := Std.not_lt.mp h2
      simp [h1,h2,h3,ih] <;> omega
    · exact False.elim (h1 (Std.lt_of_le_of_lt huv h2))
    · simp [h1,h2,ih]

omit [OfNat α 1] in
theorem diffRise (A B : List α) (u v : α) (huv : u ≤ v) :
    diff A B v - diff A B u ≤ ((between A u v).length : Int) := by
  have hA := aboveSplit A u v huv
  have hB := aboveSplit B u v huv
  simp only [diff]
  omega

omit [OfNat α 1] in
theorem negPosTwo (A B : List α) (u v : α) (huv : u ≤ v)
    (hn : diff A B u < 0) (hp : 0 < diff A B v) :
    2 ≤ (between A u v).length := by
  have h := diffRise A B u v huv
  omega

omit [DecidableLE α] in
theorem aboveZero (A : List α) (h : ∀ a ∈ A, a ≤ 1) : above A 1 = 0 := by
  induction A with
  | nil => simp [above]
  | cons a A ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ A, b ≤ 1 := by
      intro b hb
      exact h b (by simp [hb])
    have hn : ¬ 1 < a := Std.not_lt.mpr ha
    simp only [above, List.filter_cons, decide_eq_true_eq, hn, ite_false]
    exact ih ht

omit [DecidableLE α] in
theorem endZero (A B : List α) (hA : ∀ a ∈ A, a ≤ 1)
    (hB : ∀ b ∈ B, b ≤ 1) : diff A B 1 = 0 := by
  simp [diff, aboveZero A hA, aboveZero B hB]

theorem negEndOne (A B : List α) (u : α) (hu : u ≤ 1)
    (hn : diff A B u < 0) (he : diff A B 1 = 0) :
    1 ≤ (between A u 1).length := by
  have h := diffRise A B u 1 hu
  omega

omit [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OfNat α 1] in
theorem betweenMem (A : List α) (u v a : α) (h : a ∈ between A u v) :
    a ∈ A ∧ u < a ∧ a ≤ v := by
  simpa [between] using h

-- A pair uses two genuinely available copies, even if its nodes coincide.
def PairCopies (A : List α) (a b : α) : Prop :=
  ([a,b].Sublist A) ∨ ([b,a].Sublist A)

omit [LE α] [LT α] [DecidableLE α] [DecidableLT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OfNat α 1] in
theorem pairCopyMem (A : List α) (a b : α) (h : PairCopies A a b) :
    a ∈ A ∧ b ∈ A := by
  rcases h with h | h <;> exact ⟨List.Sublist.mem (by simp) h, List.Sublist.mem (by simp) h⟩

omit [LE α] [LT α] [DecidableLE α] [DecidableLT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OfNat α 1] in
theorem pairCopyMultiplicity [BEq α] [LawfulBEq α] (A : List α) (a : α) (h : PairCopies A a a) :
    2 ≤ A.count a := by
  have hs : [a,a].Sublist A := h.elim id id
  have hh := hs.count_le a
  simpa using hh

omit [OfNat α 1] in
theorem chooseTwo (A : List α) (u v : α) (h : 2 ≤ (between A u v).length) :
    ∃ a b, u < a ∧ a ≤ b ∧ b ≤ v ∧ PairCopies A a b := by
  generalize he : between A u v = L at h
  cases L with
  | nil => simp at h
  | cons a L =>
    cases L with
    | nil => simp at h
    | cons b L =>
      have ha : a ∈ between A u v := by rw [he]; simp
      have hb : b ∈ between A u v := by rw [he]; simp
      have ma := betweenMem A u v a ha
      have mb := betweenMem A u v b hb
      have hs : [a,b].Sublist (a::b::L) :=
        List.Sublist.cons_cons a (List.Sublist.cons_cons b (List.nil_sublist L))
      have hf : (between A u v).Sublist A := List.filter_sublist
      rw [he] at hf
      have ht := hs.trans hf
      by_cases hab : a ≤ b
      · exact ⟨a,b,ma.2.1,hab,mb.2.2,Or.inl ht⟩
      · have hba : b ≤ a := Std.le_of_lt (Std.not_le.mp hab)
        exact ⟨b,a,mb.2.1,hba,ma.2.2,Or.inr ht⟩

omit [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OfNat α 1] in
theorem chooseOne (A : List α) (u v : α) (h : 1 ≤ (between A u v).length) :
    ∃ a, a ∈ A ∧ u < a ∧ a ≤ v := by
  generalize he : between A u v = L at h
  cases L with
  | nil => simp at h
  | cons a L =>
    have ha : a ∈ between A u v := by rw [he]; simp
    exact ⟨a,betweenMem A u v a ha⟩

-- A pattern of k alternating slots, starting negative. Every consecutive
-- negative-positive pair lies strictly before 1, may use a repeated node
-- only when two copies exist, and is strictly separated from all later pairs.
-- An odd terminal negative slot may use the endpoint 1.
inductive Pattern (A : List α) : α → Nat → Prop where
  | nil (l : α) : Pattern A l 0
  | last {l a : α} : l < a → a ≤ 1 → a ∈ A → Pattern A l 1
  | pair {l a b : α} {k : Nat} :
      l < a → a ≤ b → b < 1 → PairCopies A a b →
      Pattern A b k → Pattern A l (k+2)

omit [DecidableLE α] [DecidableLT α] in
theorem patternWeaken (A : List α) {l l' : α} {k : Nat}
    (hl : l' ≤ l) (h : Pattern A l k) : Pattern A l' k := by
  cases h with
  | nil => exact .nil l'
  | last ha hb hm => exact .last (Std.lt_of_le_of_lt hl ha) hb hm
  | pair ha hb hc hd ht => exact .pair (Std.lt_of_le_of_lt hl ha) hb hc hd ht

-- Literal alternating sample values of the difference function. Pairs are
-- ordered and have negative, then positive, values. An odd terminal negative
-- value is matched against the actual end value diff A B 1 = 0.
inductive Alternation (A B : List α) : α → Nat → Prop where
  | nil (l : α) : Alternation A B l 0
  | last {l u : α} : l ≤ u → u < 1 → diff A B u < 0 → Alternation A B l 1
  | pair {l u v : α} {k : Nat} :
      l ≤ u → u < v → v < 1 → diff A B u < 0 → 0 < diff A B v →
      Alternation A B v k → Alternation A B l (k+2)

-- This is the entire finite integer-count combinatorial extraction, at
-- arbitrary pattern length. No unproved sign-block assignment is assumed.
theorem extractPattern (A B : List α) (he : diff A B 1 = 0)
    {l : α} {k : Nat} (h : Alternation A B l k) : Pattern A l k := by
  induction h with
  | nil l => exact .nil l
  | @last l u hlu hu hn =>
    have ht := negEndOne A B u (Std.le_of_lt hu) hn he
    obtain ⟨a,ha,hu',ha1⟩ := chooseOne A u 1 ht
    exact .last (Std.lt_of_le_of_lt hlu hu') ha1 ha
  | @pair l u v k hlu huv hv hn hp ht ih =>
    have hh := negPosTwo A B u v (Std.le_of_lt huv) hn hp
    obtain ⟨a,b,hua,hab,hbv,hcopy⟩ := chooseTwo A u v hh
    exact .pair (Std.lt_of_le_of_lt hlu hua) hab (Std.lt_of_le_of_lt hbv hv) hcopy (patternWeaken A hbv ih)

-- Patterns are prefix-closed; hence a maximal pattern length suffices to
-- decide every smaller demand.
omit [DecidableLE α] [DecidableLT α] in
theorem patternPrefix (A : List α) {l : α} {k : Nat}
    (h : Pattern A l k) (j : Nat) (hj : j ≤ k) : Pattern A l j := by
  induction h generalizing j with
  | nil l =>
    have : j = 0 := by omega
    subst j
    exact .nil l
  | @last l a ha ha1 hm =>
    by_cases hz : j = 0
    · subst j; exact .nil l
    · have : j = 1 := by omega
      subst j; exact .last ha ha1 hm
  | @pair l a b k ha hab hb hc ht ih =>
    by_cases hz : j = 0
    · subst j; exact .nil l
    · by_cases ho : j = 1
      · subst j
        have hm := (pairCopyMem A a b hc).1
        exact .last ha (Std.le_trans hab (Std.le_of_lt hb)) hm
      · have hsub : j-2 ≤ k := by omega
        have hjeq : j-2+2 = j := by omega
        rw [← hjeq]
        exact .pair ha hab hb hc (ih (j-2) hsub)

end Ordered

-- The one-node greedy update is monotone. These are the exact local
-- transitions for selecting zero, one or two alternating slots.
def oneStep (k : Nat) : Nat := k+1

def repeatStep (k : Nat) : Nat := if k % 2 = 0 then k+2 else k+1

def endStep (k : Nat) : Nat := if k % 2 = 0 then k+1 else k

theorem repeatMono (a b : Nat) (h : a ≤ b) : repeatStep a ≤ repeatStep b := by
  unfold repeatStep
  split <;> split <;> omega

theorem endMono (a b : Nat) (h : a ≤ b) : endStep a ≤ endStep b := by
  unfold endStep
  split <;> split <;> omega

-- An arbitrary sequence of compressed node types, with the endpoint (if
-- present) last. At an interior singleton choose 0 or 1 slot; a repeated
-- interior node can take 2 only if the next slot is negative. At the endpoint
-- only a negative slot is allowed.
inductive NodeKind where
  | single | repeated | endpoint
  deriving DecidableEq, Repr

def greedyStep (k : Nat) : NodeKind → Nat
  | .single => oneStep k
  | .repeated => repeatStep k
  | .endpoint => endStep k

def allowed (kind : NodeKind) (k l : Nat) : Prop :=
  k ≤ l ∧ match kind with
  | .single => l ≤ k+1
  | .repeated => l ≤ k+1 ∨ (k % 2 = 0 ∧ l = k+2)
  | .endpoint => l = k ∨ (k % 2 = 0 ∧ l = k+1)

theorem greedyStepMono (kind : NodeKind) (k l : Nat) (h : k ≤ l) :
    greedyStep k kind ≤ greedyStep l kind := by
  cases kind with
  | single => simp [greedyStep, oneStep]; omega
  | repeated => exact repeatMono k l h
  | endpoint => exact endMono k l h

theorem greedyAllowed (kind : NodeKind) (k : Nat) :
    allowed kind k (greedyStep k kind) := by
  cases kind <;> simp [allowed, greedyStep, oneStep, repeatStep, endStep]
  all_goals split <;> omega

theorem greedyStepMax (kind : NodeKind) (k l : Nat) (h : allowed kind k l) :
    l ≤ greedyStep k kind := by
  cases kind <;> simp [allowed, greedyStep, oneStep, repeatStep, endStep] at *
  all_goals (try split) <;> omega

def greedy (k : Nat) : List NodeKind → Nat
  | [] => k
  | a::as => greedy (greedyStep k a) as

inductive Reachable : List NodeKind → Nat → Nat → Prop where
  | nil (k : Nat) : Reachable [] k k
  | cons {a : NodeKind} {as : List NodeKind} {k l m : Nat} :
      allowed a k l → Reachable as l m → Reachable (a::as) k m

theorem greedyMono (as : List NodeKind) (k l : Nat) (h : k ≤ l) :
    greedy k as ≤ greedy l as := by
  induction as generalizing k l with
  | nil => exact h
  | cons a as ih =>
    exact ih _ _ (greedyStepMono a k l h)

theorem greedyReachable (as : List NodeKind) (k : Nat) :
    Reachable as k (greedy k as) := by
  induction as generalizing k with
  | nil => exact .nil k
  | cons a as ih => exact .cons (greedyAllowed a k) (ih _)

theorem greedyOptimal {as : List NodeKind} {k m : Nat} (h : Reachable as k m) :
    m ≤ greedy k as := by
  induction h with
  | nil k => exact Nat.le_refl k
  | @cons a as k l m ha ht ih =>
    exact Nat.le_trans ih (greedyMono as l (greedyStep k a) (greedyStepMax a k l ha))

-- Split two selected unit copies symmetrically: the exact linear
-- displacement cancellation and second-order term.
theorem splitMean (a u v e : Rat) :
    (a+e^2*u-e*v)+(a+e^2*u+e*v)=2*a+2*e^2*u := by grind

theorem splitSquare (a u v e : Rat) :
    (a+e^2*u-e*v)^2+(a+e^2*u+e*v)^2-2*a^2 =
      e^2*(4*a*u+2*v^2+2*e^2*u^2) := by grind

theorem splitCube (a u v e : Rat) :
    (a+e^2*u-e*v)^3+(a+e^2*u+e*v)^3-2*a^3 =
      e^2*(6*a^2*u+6*a*v^2+e^2*(6*a*u^2+6*u*v^2)+2*e^4*u^3) := by grind

#print axioms aboveSplit
#print axioms diffRise
#print axioms negPosTwo
#print axioms endZero
#print axioms negEndOne
#print axioms chooseTwo
#print axioms chooseOne
#print axioms pairCopyMultiplicity
#print axioms extractPattern
#print axioms patternPrefix
#print axioms repeatMono
#print axioms endMono
#print axioms greedyStepMax
#print axioms greedyReachable
#print axioms greedyOptimal
#print axioms splitMean
#print axioms splitSquare
#print axioms splitCube

end GulatiRay12
