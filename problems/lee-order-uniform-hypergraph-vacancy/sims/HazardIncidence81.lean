import Std

/-! Exact finite combinatorics underlying the continuous equal-hazard argument.
The hazard inequalities are stated for nonnegative integer weights (event
multiplicities). Their eventwise coefficient inequalities also apply to any
nonnegative real rates by multiplication and summation. The probability and
real-analysis portions of the manuscript are not formalized here. -/
namespace HazardIncidence81

abbrev Incidence (alpha : Type) := alpha → Bool
abbrev Event (alpha : Type) := Incidence alpha × Nat

def pairs : List alpha → List (alpha × alpha)
  | [] => []
  | a :: as => as.map (fun b => (a,b)) ++ pairs as

def hitCount (S : List alpha) (f : Incidence alpha) : Nat :=
  (S.filter f).length

def hit (S : List alpha) (f : Incidence alpha) : Nat :=
  if S.any f then 1 else 0

def pairCount (S : List alpha) (f : Incidence alpha) : Nat :=
  ((pairs S).filter fun ab => f ab.1 && f ab.2).length

theorem hitCount_cons (a : alpha) (as : List alpha) (f : Incidence alpha) :
    hitCount (a :: as) f = (if f a then 1 else 0) + hitCount as f := by
  unfold hitCount
  simp only [List.filter_cons]
  cases h : f a <;> simp [Nat.add_comm]

theorem pairCount_cons (a : alpha) (as : List alpha) (f : Incidence alpha) :
    pairCount (a :: as) f = (if f a then hitCount as f else 0) + pairCount as f := by
  change (((as.map (fun b => (a,b)) ++ pairs as).filter fun ab => f ab.1 && f ab.2).length) =
    (if f a then (as.filter f).length else 0) +
      ((pairs as).filter fun ab => f ab.1 && f ab.2).length
  rw [List.filter_append, List.length_append, List.filter_map, List.length_map]
  cases h : f a <;> simp [h, Function.comp_def]

theorem hit_le_count (S : List alpha) (f : Incidence alpha) : hit S f ≤ hitCount S f := by
  induction S with
  | nil => simp [hit, hitCount]
  | cons a as ih =>
    rw [hitCount_cons]
    unfold hit at *
    rw [List.any_cons]
    cases ha : f a <;> cases ht : as.any f <;> simp_all <;> omega

theorem count_le_hit_pairs (S : List alpha) (f : Incidence alpha) :
    hitCount S f ≤ hit S f + pairCount S f := by
  induction S with
  | nil => simp [hitCount, hit, pairCount, pairs]
  | cons a as ih =>
    rw [hitCount_cons, pairCount_cons]
    unfold hit at *
    rw [List.any_cons]
    cases ha : f a <;> cases ht : as.any f <;> simp_all <;> omega

theorem sum_map_add (xs : List beta) (f g : beta → Nat) :
    (xs.map fun x => f x + g x).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_le (xs : List beta) (f g : beta → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_map_constant (xs : List beta) (c : Nat) :
    (xs.map fun _ => c).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons a as ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem sum_weighted_indicator (xs : List beta) (p : beta → Bool) (w : Nat) :
    (xs.map fun x => if p x then w else 0).sum = w * (xs.filter p).length := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons, List.filter_cons, ih]
    cases h : p a <;> simp [Nat.mul_add, Nat.add_comm]

def rate (E : List (Event alpha)) (p : Incidence alpha → Bool) : Nat :=
  (E.map fun e => if p e.1 then e.2 else 0).sum

def marginalRate (E : List (Event alpha)) (v : alpha) : Nat :=
  rate E (fun f => f v)

def unionRate (E : List (Event alpha)) (S : List alpha) : Nat :=
  rate E (fun f => S.any f)

def overlapRate (E : List (Event alpha)) (ab : alpha × alpha) : Nat :=
  rate E (fun f => f ab.1 && f ab.2)

def totalMarginal (E : List (Event alpha)) (S : List alpha) : Nat :=
  (S.map (marginalRate E)).sum

def totalOverlap (E : List (Event alpha)) (S : List alpha) : Nat :=
  ((pairs S).map (overlapRate E)).sum

theorem sum_rates_eq_sum_counts (xs : List beta) (tests : beta → Incidence alpha → Bool)
    (E : List (Event alpha)) :
    (xs.map fun x => rate E (tests x)).sum =
      (E.map fun e => e.2 * (xs.filter fun x => tests x e.1).length).sum := by
  induction E with
  | nil =>
    have hz := sum_map_constant xs 0
    simpa [rate] using hz
  | cons e es ih =>
    have hh : (fun x => rate (e :: es) (tests x)) =
        (fun x => (if tests x e.1 then e.2 else 0) + rate es (tests x)) := by
      funext x
      simp [rate]
    simp only [hh, sum_map_add, sum_weighted_indicator, ih, List.map_cons, List.sum_cons]

theorem totalMarginal_eq (E : List (Event alpha)) (S : List alpha) :
    totalMarginal E S = (E.map fun e => e.2 * hitCount S e.1).sum := by
  exact sum_rates_eq_sum_counts S (fun v f => f v) E

theorem totalOverlap_eq (E : List (Event alpha)) (S : List alpha) :
    totalOverlap E S = (E.map fun e => e.2 * pairCount S e.1).sum := by
  exact sum_rates_eq_sum_counts (pairs S) (fun ab f => f ab.1 && f ab.2) E

theorem unionRate_eq (E : List (Event alpha)) (S : List alpha) :
    unionRate E S = (E.map fun e => e.2 * hit S e.1).sum := by
  unfold unionRate rate
  have h : (fun e : Event alpha => if S.any e.1 then e.2 else 0) =
      (fun e : Event alpha => e.2 * hit S e.1) := by
    funext e
    unfold hit
    cases h : S.any e.1 <;> simp
  rw [h]

/-- Bonferroni bounds for actual finite weighted event lists. -/
theorem hazard_bonferroni (E : List (Event alpha)) (S : List alpha) :
    unionRate E S ≤ totalMarginal E S ∧
      totalMarginal E S ≤ unionRate E S + totalOverlap E S := by
  rw [unionRate_eq, totalMarginal_eq, totalOverlap_eq, ← sum_map_add]
  constructor
  · apply sum_map_le
    intro e he
    exact Nat.mul_le_mul_left e.2 (hit_le_count S e.1)
  · apply sum_map_le
    intro e he
    rw [← Nat.mul_add]
    exact Nat.mul_le_mul_left e.2 (count_le_hit_pairs S e.1)

/-- Exact cardinality of unordered pair slots; for a nodup vertex list these
are precisely the unordered distinct pairs in the proof. -/
theorem pairs_length (S : List alpha) :
    2 * (pairs S).length = S.length * (S.length - 1) := by
  induction S with
  | nil => simp [pairs]
  | cons a as ih =>
    simp only [pairs, List.length_append, List.length_map, List.length_cons]
    cases ht : as.length with
    | zero => simp [ht] at ih ⊢; omega
    | succ n =>
      rw [ht] at ih
      simp only [Nat.add_sub_cancel] at ih
      rw [Nat.mul_add, Nat.add_mul]
      simp only [Nat.add_sub_cancel, Nat.one_mul]
      rw [Nat.mul_add (n + 1) n 1, Nat.mul_one]
      omega

/-- If all marginal hazards equal q and all pair hazards are at most c,
then the union hazard is at most j*q and at least j*q - (#pairs)*c. -/
theorem balanced_hazard (E : List (Event alpha)) (S : List alpha) (q c : Nat)
    (hm : ∀ v ∈ S, marginalRate E v = q)
    (hp : ∀ ab ∈ pairs S, overlapRate E ab ≤ c) :
    unionRate E S ≤ S.length * q ∧
      S.length * q ≤ unionRate E S + (pairs S).length * c := by
  have heq : totalMarginal E S = S.length * q := by
    unfold totalMarginal
    apply Nat.le_antisymm
    · rw [← sum_map_constant S q]
      apply sum_map_le
      intro v hv
      simp [hm v hv]
    · rw [← sum_map_constant S q]
      apply sum_map_le
      intro v hv
      simp [hm v hv]
  have hov : totalOverlap E S ≤ (pairs S).length * c := by
    unfold totalOverlap
    rw [← sum_map_constant (pairs S) c]
    exact sum_map_le _ _ _ hp
  obtain ⟨hl, hu⟩ := hazard_bonferroni E S
  rw [heq] at hl hu
  exact ⟨hl, by omega⟩

/-! Literal linear-hypergraph intersection semantics for the thinning step. -/
def sameEdge (e f : List alpha) : Prop := ∀ v, v ∈ e ↔ v ∈ f

def linear (H : List (List alpha)) : Prop :=
  ∀ e ∈ H, ∀ f ∈ H, ¬sameEdge e f →
    ∀ x ∈ e, ∀ y ∈ e, x ∈ f → y ∈ f → x = y

theorem nodup_map_on (xs : List alpha) (f : alpha → beta) (hn : xs.Nodup)
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    obtain ⟨hna, hnt⟩ := List.nodup_cons.mp hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, heq⟩ := List.mem_map.mp hm
      have hab := hi b (by simp [hb]) a (by simp) heq
      exact hna (hab ▸ hb)
    · exact ih hnt (fun x hx y hy => hi x (by simp [hx]) y (by simp [hy]))

/-- For a candidate edge entirely in the covered vertices of a linear
hypergraph, distinct from each source edge, the block-label map is injective
on the edge. Thus each of its k vertices lies in a distinct source block. -/
theorem distinct_source_blocks (H : List (List alpha)) (f : List alpha)
    (blocks : beta → List alpha) (label : alpha → beta)
    (hlin : linear H) (hf : f ∈ H) (hnd : f.Nodup)
    (hcover : ∀ v ∈ f, v ∈ blocks (label v))
    (hblock : ∀ v ∈ f, blocks (label v) ∈ H)
    (hnew : ∀ v ∈ f, ¬sameEdge f (blocks (label v))) :
    (f.map label).Nodup ∧ (f.map label).length = f.length := by
  constructor
  · apply nodup_map_on f label hnd
    intro x hx y hy heq
    have hyb := hcover y hy
    rw [← heq] at hyb
    exact hlin f hf (blocks (label x)) (hblock x hx) (hnew x hx)
      x hx y hy (hcover x hx) hyb
  · simp

/-- The weighted sum of actual incident events equals the sum of their
weights after filtering. -/
theorem rate_eq_filter_sum (E : List (Event alpha)) (p : Incidence alpha → Bool) :
    rate E p = ((E.filter fun e => p e.1).map Prod.snd).sum := by
  induction E with
  | nil => simp [rate]
  | cons e es ih =>
    simp only [rate, List.map_cons, List.sum_cons, List.filter_cons] at *
    cases h : p e.1 <;> simp [ih]

theorem mul_sum_map (xs : List beta) (f : beta → Nat) (d : Nat) :
    d * (xs.map f).sum = (xs.map fun x => d * f x).sum := by
  induction xs with
  | nil => simp
  | cons a as ih => simp [Nat.mul_add, ih]

/-- Rate cap with common denominator q: if d times every incident rate
is at most q, their sum is at most q and the singleton complement fills
exactly to q. No assumptions on rates at nonincident events. -/
theorem incident_cap_balance (E : List (Event alpha)) (v : alpha) (q : Nat)
    (hcap : ∀ e ∈ E, e.1 v = true → (E.filter fun f => f.1 v).length * e.2 ≤ q) :
    marginalRate E v ≤ q ∧ (q - marginalRate E v) + marginalRate E v = q := by
  unfold marginalRate
  rw [rate_eq_filter_sum]
  let F := E.filter fun e => e.1 v
  change (F.map Prod.snd).sum ≤ q ∧ q - (F.map Prod.snd).sum + (F.map Prod.snd).sum = q
  have hle : (F.map Prod.snd).sum ≤ q := by
    by_cases hz : F.length = 0
    · have hnil := List.length_eq_zero_iff.mp hz
      simp [hnil]
    · have hp : 0 < F.length := by omega
      apply Nat.le_of_mul_le_mul_left _ hp
      rw [mul_sum_map, ← sum_map_constant F q]
      apply sum_map_le
      intro e he
      have he' : e ∈ E.filter (fun f => f.1 v) := he
      obtain ⟨hm, hv⟩ := List.mem_filter.mp he'
      exact hcap e hm hv
  exact ⟨hle, Nat.sub_add_cancel hle⟩

/-- Count tests satisfied by at least one pair-slot, using the same
finite-event union inequality with unit weights. -/
def pairEvents (E : List (Incidence alpha)) : List (Event (alpha × alpha)) :=
  E.map fun e => ((fun ab => e ab.1 && e ab.2), 1)

def codegree (E : List (Incidence alpha)) (ab : alpha × alpha) : Nat :=
  (E.filter fun e => e ab.1 && e ab.2).length

def badCount (E : List (Incidence alpha)) (bs : List (List alpha)) : Nat :=
  (E.filter fun e => (bs.flatMap pairs).any (fun ab => e ab.1 && e ab.2)).length

theorem unit_rate_count (E : List (Incidence alpha)) (p : Incidence (alpha × alpha) → Bool) :
    rate (pairEvents E) p =
      (E.filter fun e => p (fun ab => e ab.1 && e ab.2)).length := by
  unfold rate pairEvents
  rw [List.map_map]
  simp only [Function.comp_def]
  simpa using sum_weighted_indicator E (fun e => p (fun ab => e ab.1 && e ab.2)) 1

/-- Pair-codegree charging: the number of edges meeting some source block
in at least two distinct vertices is at most (#blocks)*(#pairs per block)*C.
For nodup blocks, pairs are literal unordered distinct vertex pairs. -/
theorem bad_count_le (E : List (Incidence alpha)) (bs : List (List alpha)) (K C : Nat)
    (hsize : ∀ b ∈ bs, (pairs b).length = K)
    (hcodeg : ∀ ab ∈ bs.flatMap pairs, codegree E ab ≤ C) :
    badCount E bs ≤ bs.length * K * C := by
  have hlen : (bs.flatMap pairs).length = bs.length * K := by
    rw [List.length_flatMap, ← sum_map_constant bs K]
    apply Nat.le_antisymm
    · apply sum_map_le
      intro b hb
      simp [hsize b hb]
    · apply sum_map_le
      intro b hb
      simp [hsize b hb]
  have hu := (hazard_bonferroni (pairEvents E) (bs.flatMap pairs)).1
  have hbad : unionRate (pairEvents E) (bs.flatMap pairs) = badCount E bs := by
    unfold unionRate badCount
    exact unit_rate_count E (fun f => (bs.flatMap pairs).any f)
  have htot : totalMarginal (pairEvents E) (bs.flatMap pairs) ≤ (bs.flatMap pairs).length * C := by
    unfold totalMarginal
    rw [← sum_map_constant (bs.flatMap pairs) C]
    apply sum_map_le
    intro ab hab
    unfold marginalRate
    rw [unit_rate_count]
    exact hcodeg ab hab
  rw [hbad] at hu
  rw [← hlen]
  exact Nat.le_trans hu htot

#print axioms hit_le_count
#print axioms count_le_hit_pairs
#print axioms hazard_bonferroni
#print axioms pairs_length
#print axioms balanced_hazard
#print axioms distinct_source_blocks
#print axioms incident_cap_balance
#print axioms bad_count_le

end HazardIncidence81
