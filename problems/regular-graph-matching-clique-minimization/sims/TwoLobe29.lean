import Std

namespace TwoLobe29
abbrev Edge := Nat × Nat

def available (used : List Nat) (e : Edge) : Bool :=
  e.1 != e.2 && !used.contains e.1 && !used.contains e.2

def valid : List Edge → List Nat → Bool
  | [], _ => true
  | e :: es, u => available u e && valid es (e.1 :: e.2 :: u)

def endpoints (m : List Edge) : List Nat := m.flatMap fun e => [e.1,e.2]

theorem valid_iff (m : List Edge) (u : List Nat) :
    valid m u = true ↔ (endpoints m).Nodup ∧ ∀ x, x ∈ endpoints m → x ∉ u := by
  induction m generalizing u with
  | nil => simp [valid, endpoints]
  | cons e es ih =>
    simp only [valid, Bool.and_eq_true, ih, endpoints, List.flatMap_cons, List.cons_append, List.nil_append, List.nodup_cons, List.mem_cons]
    simp only [available, Bool.and_eq_true, bne_iff_ne, Bool.not_eq_true'] 
    grind

def enumerate : List Edge → List Nat → Nat → List (List Edge)
  | _, _, 0 => [[]]
  | [], _, _ + 1 => []
  | e :: es, u, k + 1 => enumerate es u (k + 1) ++
      (if available u e then (enumerate es (e.1 :: e.2 :: u) k).map (e :: ·) else [])

def count : List Edge → List Nat → Nat → Nat
  | _, _, 0 => 1
  | [], _, _ + 1 => 0
  | e :: es, u, k + 1 => count es u (k + 1) +
      (if available u e then count es (e.1 :: e.2 :: u) k else 0)

theorem count_eq_length (es : List Edge) (u : List Nat) (k : Nat) :
    count es u k = (enumerate es u k).length := by
  induction es generalizing u k with
  | nil => cases k <;> rfl
  | cons e es ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [count, enumerate, List.length_append, ih]; split <;> simp

theorem mem_enumerate (es m : List Edge) (u : List Nat) (k : Nat) :
    m ∈ enumerate es u k ↔ m.Sublist es ∧ valid m u = true ∧ m.length = k := by
  induction es generalizing m u k with
  | nil =>
    cases k <;> cases m <;> simp [enumerate, valid]
  | cons e es ih =>
    cases k with
    | zero => cases m <;> simp [enumerate, valid]
    | succ k =>
      simp only [enumerate, List.mem_append, List.sublist_cons_iff, ih]
      constructor
      · intro h
        rcases h with h | h
        · exact ⟨Or.inl h.1, h.2⟩
        · by_cases av : available u e = true
          · simp only [av, ite_true, List.mem_map, ih] at h
            obtain ⟨r, hr, rfl⟩ := h
            exact ⟨Or.inr ⟨r, rfl, hr.1⟩, by simp [valid, av, hr.2.1], by simp [hr.2.2]⟩
          · simp [av] at h
      · intro h
        rcases h.1 with hsub | ⟨r, rfl, hr⟩
        · exact Or.inl ⟨hsub, h.2⟩
        · have hv : available u e = true ∧ valid r (e.1 :: e.2 :: u) = true := by
            simpa [valid] using h.2.1
          right
          simp only [hv.1, ite_true, List.mem_map, ih]
          exact ⟨r, ⟨hr, hv.2, by simpa using h.2.2⟩, rfl⟩

-- All matchings, in the order induced by a duplicate-free ordered edge list,
-- are counted exactly once. No edge-order permutations are counted.
theorem enumerate_nodup (es : List Edge) (u : List Nat) (k : Nat) (he : es.Nodup) :
    (enumerate es u k).Nodup := by
  induction es generalizing u k with
  | nil => cases k <;> simp [enumerate]
  | cons e es ih =>
    cases k with
    | zero => simp [enumerate]
    | succ k =>
      simp only [List.nodup_cons] at he
      simp only [enumerate]
      split
      next av =>
        rw [List.nodup_append]
        refine ⟨ih _ _ he.2, ?_, ?_⟩
        · rw [List.Nodup, List.pairwise_map]
          exact (ih _ _ he.2).imp (by intro a b hab h; exact hab (List.cons.inj h).2)
        · intro a ha b hb h
          subst b
          obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hb
          have hs := (mem_enumerate es (e :: r) u (k + 1)).mp ha
          exact he.1 (hs.1.subset (by simp))
      next => simp [ih _ _ he.2]

-- Each skipped edge receives q and each included edge p. Therefore the
-- weight is q^(number of edges) times the partition function at p/q.
def weight : List Edge → List Nat → Nat → Nat → Nat
  | [], _, _, _ => 1
  | e :: es, u, p, q => q * weight es u p q +
      (if available u e then p * weight es (e.1 :: e.2 :: u) p q else 0)

def allChoices : List Edge → List Nat → List (List Edge)
  | [], _ => [[]]
  | e :: es, u => allChoices es u ++
      (if available u e then (allChoices es (e.1 :: e.2 :: u)).map (e :: ·) else [])

theorem allChoices_mem (es m : List Edge) (u : List Nat) :
    m ∈ allChoices es u ↔ m.Sublist es ∧ valid m u = true := by
  induction es generalizing m u with
  | nil => cases m <;> simp [allChoices, valid]
  | cons e es ih =>
    simp only [allChoices, List.mem_append, List.sublist_cons_iff, ih]
    constructor
    · intro h
      rcases h with h | h
      · exact ⟨Or.inl h.1, h.2⟩
      · by_cases av : available u e = true
        · simp only [av, ite_true, List.mem_map, ih] at h
          obtain ⟨r, hr, rfl⟩ := h
          exact ⟨Or.inr ⟨r,rfl,hr.1⟩, by simp [valid,av,hr.2]⟩
        · simp [av] at h
    · intro h
      rcases h.1 with hsub | ⟨r,rfl,hr⟩
      · exact Or.inl ⟨hsub,h.2⟩
      · have hv : available u e = true ∧ valid r (e.1 :: e.2 :: u) = true := by
          simpa [valid] using h.2
        right
        simp only [hv.1, ite_true, List.mem_map, ih]
        exact ⟨r,⟨hr,hv.2⟩,rfl⟩

theorem allChoices_nodup (es : List Edge) (u : List Nat) (he : es.Nodup) :
    (allChoices es u).Nodup := by
  induction es generalizing u with
  | nil => simp [allChoices]
  | cons e es ih =>
    simp only [List.nodup_cons] at he
    simp only [allChoices]
    split
    next av =>
      rw [List.nodup_append]
      refine ⟨ih _ he.2, ?_, ?_⟩
      · rw [List.Nodup, List.pairwise_map]
        exact (ih _ he.2).imp (by intro a b hab h; exact hab (List.cons.inj h).2)
      · intro a ha b hb h
        subst b
        obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hb
        have hs := (allChoices_mem es (e :: r) u).mp ha
        exact he.1 (hs.1.subset (by simp))
    next => simp [ih _ he.2]

theorem all_literal (es m : List Edge) :
    m ∈ allChoices es [] ↔ m.Sublist es ∧ (endpoints m).Nodup := by
  rw [allChoices_mem, valid_iff]
  simp

theorem sum_mul_map {α : Type} (ls : List α) (f : α → Nat) (c : Nat) :
    (ls.map (fun x => c * f x)).sum = c * (ls.map f).sum := by
  induction ls with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

-- Exact semantics of the homogeneous weight, with the original edge list
-- determining the denominator. This avoids any assumption about a
-- vertex-deletion routine or multiplication of heuristic partition values.
theorem weight_sum (es : List Edge) (u : List Nat) (p q : Nat) :
    weight es u p q = ((allChoices es u).map
      (fun m => p^m.length * q^(es.length-m.length))).sum := by
  induction es generalizing u with
  | nil => simp [weight,allChoices]
  | cons e es ih =>
    rw [weight, allChoices, List.map_append, List.sum_append, ih u]
    have heq : ((allChoices es u).map (fun m => p ^ m.length * q ^ ((e :: es).length-m.length))).sum =
        q * ((allChoices es u).map (fun m => p^m.length * q^(es.length-m.length))).sum := by
      rw [← sum_mul_map]
      apply congrArg List.sum
      apply List.map_congr_left
      intro m hm
      have hl := ((allChoices_mem es m u).mp hm).1.length_le
      simp only [List.length_cons, Nat.succ_sub hl, Nat.pow_succ]
      ac_rfl
    rw [heq]
    split
    next av =>
      rw [ih (e.1 :: e.2 :: u)]
      simp only [List.map_map, List.length_cons]
      congr 1
      rw [← sum_mul_map]
      apply congrArg List.sum
      apply List.map_congr_left
      intro m hm
      simp only [Function.comp_apply, List.length_cons, Nat.succ_sub_succ_eq_sub, Nat.pow_succ]
      ac_rfl
    next => simp

theorem weight_congr (es : List Edge) (u v : List Nat) (p q : Nat)
    (h : ∀ e ∈ es, u.contains e.1 = v.contains e.1 ∧ u.contains e.2 = v.contains e.2) :
    weight es u p q = weight es v p q := by
  induction es generalizing u v with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have ht : ∀ f ∈ es, u.contains f.1 = v.contains f.1 ∧ u.contains f.2 = v.contains f.2 :=
      fun f hf => h f (by simp [hf])
    have hav : available u e = available v e := by simp only [available, he.1, he.2]
    have hn : ∀ f ∈ es, (e.1 :: e.2 :: u).contains f.1 = (e.1 :: e.2 :: v).contains f.1 ∧
        (e.1 :: e.2 :: u).contains f.2 = (e.1 :: e.2 :: v).contains f.2 := by
      intro f hf
      simp only [List.contains_cons, (ht f hf).1, (ht f hf).2, and_self]
    simp only [weight, hav, ih u v ht, ih _ _ hn]

-- Factorization over edge sets whose vertices are disjoint, even with
-- arbitrary forbidden vertices already used by a prescribed matching.
abbrev apart (e f : Edge) : Prop := e.1 ≠ f.1 ∧ e.1 ≠ f.2 ∧ e.2 ≠ f.1 ∧ e.2 ≠ f.2

theorem weight_append (es fs : List Edge) (u : List Nat) (p q : Nat)
    (h : ∀ e ∈ es, ∀ f ∈ fs, apart e f) :
    weight (es ++ fs) u p q = weight es u p q * weight fs u p q := by
  induction es generalizing u with
  | nil => simp [weight]
  | cons e es ih =>
    have he : ∀ f ∈ fs, apart e f := fun f hf => h e (by simp) f hf
    have ht : ∀ e' ∈ es, ∀ f ∈ fs, apart e' f := fun e' he' f hf => h e' (by simp [he']) f hf
    have hw : weight fs (e.1 :: e.2 :: u) p q = weight fs u p q := by
      apply weight_congr
      intro f hf
      obtain ⟨h1,h2,h3,h4⟩ := he f hf
      simp [Ne.symm h1, Ne.symm h2, Ne.symm h3, Ne.symm h4]
    simp only [List.cons_append, weight, ih _ ht, hw]
    split <;> simp [Nat.add_mul, Nat.mul_assoc]

-- The literal edge-selection predicate remains independent of the weight
-- recurrence. This theorem checks exact matching-count meaning for every k.
theorem literal_matching (es m : List Edge) (k : Nat) :
    m ∈ enumerate es [] k ↔ m.Sublist es ∧ (endpoints m).Nodup ∧ m.length = k := by
  rw [mem_enumerate, valid_iff]
  simp

def complete (n : Nat) : List Edge := (List.range n).flatMap fun a =>
  ((List.range n).filter (a < ·)).map fun b => (a,b)

def forbidden : List Edge := [(0,1),(0,2),(3,4),(5,6)]
def H : List Edge := (complete 7).filter fun e => !forbidden.contains e
def H0 : List Edge := H.filter fun e => e.1 != 0 && e.2 != 0
def shifted : List Edge := H.map (fun e => (e.1 + 7,e.2 + 7))
def double : List Edge := (0,7) :: (H ++ shifted)
def degree (es : List Edge) (v : Nat) : Nat := es.countP fun e => e.1 == v || e.2 == v

def coeff (es : List Edge) (n : Nat) : List Nat := (List.range (n+1)).map (count es [])

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_graph : double.Nodup ∧
    (double.all fun e => e.1 < e.2 && e.2 < 14) = true ∧
    ((List.range 14).map (degree double)) = List.replicate 14 5 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lobe_counts : coeff H 3 = [1,17,70,58] ∧
    coeff H0 3 = [1,13,34,10] ∧ coeff (complete 6) 3 = [1,15,45,15] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separated : ∀ e ∈ H, ∀ f ∈ shifted, apart e f := by
  have h : (H.all fun e => shifted.all fun f => decide (apart e f)) = true := by decide
  intro e he f hf
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp h e he) f hf)

-- A proof for the literal 14-vertex edge list, via the generic
-- disconnected factorization, not a 35-edge exponential normalization.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem double_weight (p q : Nat) :
    weight double [] p q = q * (weight H [] p q * weight shifted [] p q) +
      p * (weight H [0,7] p q * weight shifted [0,7] p q) := by
  simp only [double, weight, weight_append _ _ _ _ _ separated]
  rfl

-- 35*3 = 15*7; no unequal-denominator issue.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_strict : weight double [] 5 4 ^ 3 < weight (complete 6) [] 5 4 ^ 7 := by
  rw [double_weight]
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge_lengths : double.length = 35 ∧ (complete 6).length = 15 := by decide

-- Homogenized polynomial value at p/q for a polynomial with degree <= k.
def hom (cs : List Nat) (p q k : Nat) : Nat :=
  ((List.range cs.length).map fun i => cs[i]! * p^i * q^(k-i)).sum

theorem strict_at_five_four :
    hom [1,15,45,15] 5 4 3 ^ 7 > hom [1,35,455,2733,7776,9536,4044,100] 5 4 7 ^ 3 := by decide

theorem difference_at_five_four :
    hom [1,15,45,15] 5 4 3 ^ 7 - hom [1,35,455,2733,7776,9536,4044,100] 5 4 7 ^ 3 =
      4041740657977566249366375 := by decide

theorem c5_threshold_positive : 4^3 + 3*5*4^2 + 9*5^2*4 > 9*5^3 := by decide

-- A66's separate 36-vertex star comparison, using the lobe counts.
theorem original_A66_numerator :
    125 * (25901:Nat)^6 - 128 * 134413^4 * 901471 = 76601632227451953979287957 := by decide

theorem original_activity : 10^3 + 3*13*10^2 + 9*13^2*10 > 9*13^3 := by decide

#print axioms original_A66_numerator
#print axioms original_activity
#print axioms allChoices_mem
#print axioms allChoices_nodup
#print axioms all_literal
#print axioms weight_sum
#print axioms separated
#print axioms double_weight
#print axioms literal_strict
#print axioms edge_lengths
#print axioms weight_congr
#print axioms weight_append
#print axioms literal_matching
#print axioms valid_iff
#print axioms count_eq_length
#print axioms mem_enumerate
#print axioms enumerate_nodup
#print axioms literal_graph
#print axioms lobe_counts
#print axioms strict_at_five_four
#print axioms difference_at_five_four
#print axioms c5_threshold_positive
end TwoLobe29
