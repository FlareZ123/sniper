import Std

namespace StackedGreedy91

-- The forbidden-color census is on finite lists with multiplicity;
-- heavy colors are the actual distinct palette elements above a count threshold.
theorem sumCounts_cons {A : Type} [BEq A] [LawfulBEq A] (x : A) (l s : List A) :
    (s.map (fun a => (x :: l).count a)).sum = (s.map (fun a => l.count a)).sum + s.count x := by
  induction s with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    simp only [List.count_cons]
    by_cases h : a = x
    · subst a; simp; omega
    · simp [h, Ne.symm h]; omega

theorem sumCounts_le {A : Type} [BEq A] [LawfulBEq A] (l s : List A) (hn : s.Nodup) :
    (s.map (fun a => l.count a)).sum ≤ l.length := by
  induction l with
  | nil =>
    induction s with
    | nil => simp
    | cons a t ih =>
      simpa only [List.map_cons, List.sum_cons, List.count_nil, Nat.zero_add] using ih (List.nodup_cons.mp hn).2
  | cons x l ih =>
    rw [sumCounts_cons]
    have hc : s.count x ≤ 1 := by
      rw [hn.count]
      split <;> omega
    simp only [List.length_cons]
    omega

theorem threshold_sum {A : Type} (s : List A) (f : A → Nat) (T : Nat)
    (h : ∀ a ∈ s, T ≤ f a) : T * s.length ≤ (s.map f).sum := by
  induction s with
  | nil => simp
  | cons a t ih =>
    have ha := h a (List.mem_cons_self ..)
    have ht := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    simp only [List.length_cons, Nat.mul_succ, List.map_cons, List.sum_cons]
    omega

def heavy {k : Nat} (l : List (Fin k)) (T : Nat) : List (Fin k) :=
  (List.finRange k).filter (fun a => decide (T ≤ l.count a))

theorem heavy_mem {k : Nat} (l : List (Fin k)) (T : Nat) (a : Fin k) :
    a ∈ heavy l T ↔ T ≤ l.count a := by
  simp [heavy, List.mem_finRange]

theorem heavy_bound {k : Nat} (l : List (Fin k)) (T : Nat) :
    T * (heavy l T).length ≤ l.length := by
  have hn : (heavy l T).Nodup := List.filter_sublist.nodup (List.nodup_finRange k)
  exact Nat.le_trans (threshold_sum _ (fun a => l.count a) T (fun a ha => (heavy_mem l T a).mp ha))
    (sumCounts_le l _ hn)

theorem flatMap_scaled_bound {A B : Type} (s : List A) (f : A → List B) (a b : Nat)
    (h : ∀ x ∈ s, a * (f x).length ≤ b) :
    a * (s.flatMap f).length ≤ s.length * b := by
  induction s with
  | nil => simp
  | cons x t ih =>
    have hx := h x (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.flatMap_cons, List.length_append, Nat.mul_add, List.length_cons, Nat.add_mul]
    omega

theorem finite_avoid {k : Nat} (bad : List (Fin k)) (h : bad.length < k) :
    ∃ a : Fin k, a ∉ bad := by
  by_cases he : ∃ a : Fin k, a ∉ bad
  · exact he
  · have hs : List.finRange k ⊆ bad := by
      intro a _
      by_cases hm : a ∈ bad
      · exact hm
      · exact False.elim (he ⟨a,hm⟩)
    have hl := (List.nodup_finRange k).length_le_of_subset hs
    simp at hl
    omega

-- Literal count/union bound used at every interior-symbol selection.
-- occ counts previously chosen free symbols; near are pair-neighbor lists;
-- comp are the lists of forbidden completions of already used triples.
theorem choose_symbol {k d : Nat} (hd : 6 ≤ d) (hk : 800*d ≤ k)
    (occ taken : List (Fin k)) (near comp : List (List (Fin k)))
    (ho : 4 * occ.length ≤ k*k*d)
    (ht : taken.length ≤ d)
    (hn : near.length ≤ 4) (hnl : ∀ l ∈ near, l.length ≤ 8*k*d)
    (hc : comp.length ≤ 3) (hcl : ∀ l ∈ comp, l.length ≤ 128*d+3) :
    ∃ a : Fin k, a ∉ taken ∧ occ.count a < k*d ∧
      (∀ l ∈ near, l.count a < 128*d) ∧ (∀ l ∈ comp, a ∉ l) := by
  let O := heavy occ (k*d)
  let N := near.flatMap (fun l => heavy l (128*d))
  let P := comp.flatMap id
  have hkp : 0 < k := by omega
  have hdp : 0 < d := by omega
  have hO : 4 * O.length ≤ k := by
    have hb := Nat.le_trans (Nat.mul_le_mul_left 4 (heavy_bound occ (k*d))) ho
    apply Nat.le_of_mul_le_mul_left (c := k*d) _ (Nat.mul_pos hkp hdp)
    simpa [O, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hb
  have hNear (l : List (Fin k)) (hl : l ∈ near) : 16 * (heavy l (128*d)).length ≤ k := by
    have hb := Nat.le_trans (heavy_bound l (128*d)) (hnl l hl)
    apply Nat.le_of_mul_le_mul_left (c := 8*d) _ (Nat.mul_pos (by decide) hdp)
    have hEq : 8*d*(16*(heavy l (128*d)).length) = 128*d*(heavy l (128*d)).length := by
      calc
        _ = (8*16)*d*(heavy l (128*d)).length := by ac_rfl
        _ = _ := rfl
    rw [hEq]
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hb
  have hN0 : 16 * N.length ≤ near.length*k := flatMap_scaled_bound near _ 16 k hNear
  have hN1 : near.length*k ≤ 4*k := Nat.mul_le_mul_right k hn
  have hN : 4 * N.length ≤ k := by omega
  have hP0 : P.length ≤ comp.length*(128*d+3) := by
    simpa [P] using (flatMap_scaled_bound comp id 1 (128*d+3) (by simpa using hcl))
  have hP1 : comp.length*(128*d+3) ≤ 3*(128*d+3) := Nat.mul_le_mul_right _ hc
  have hP : P.length ≤ 3*(128*d+3) := Nat.le_trans hP0 hP1
  let bad := taken ++ O ++ N ++ P
  have hbad : bad.length < k := by
    simp only [bad, List.length_append]
    omega
  obtain ⟨a, ha⟩ := finite_avoid bad hbad
  have hmem : a ∉ taken ∧ a ∉ O ∧ a ∉ N ∧ a ∉ P := by
    simpa [bad, List.mem_append, not_or, and_assoc] using ha
  refine ⟨a, hmem.1, ?_, ?_, ?_⟩
  · have hh := hmem.2.1
    dsimp [O] at hh
    rw [heavy_mem] at hh
    omega
  · intro l hl
    have hh : a ∉ heavy l (128*d) := by
      intro hm
      exact hmem.2.2.1 (List.mem_flatMap.mpr ⟨l,hl,hm⟩)
    rw [heavy_mem] at hh
    omega
  · intro l hl hm
    exact hmem.2.2.2 (List.mem_flatMap.mpr ⟨l,hl,hm⟩)

#print axioms heavy_bound
#print axioms choose_symbol

-- A used triple is represented by a length-three duplicate-free list.
def ValidTriples {A : Type} (ts : List (List A)) : Prop :=
  ∀ t ∈ ts, t.length = 3 ∧ t.Nodup

def load {A : Type} [DecidableEq A] (y : A) (ts : List (List A)) : Nat :=
  (ts.filter (fun t => decide (y ∈ t))).length

def pairLoad {A : Type} [DecidableEq A] (x y : A) (ts : List (List A)) : Nat :=
  (ts.filter (fun t => decide (x ∈ t ∧ y ∈ t))).length

def neighbors {A : Type} [DecidableEq A] (y : A) (ts : List (List A)) : List A :=
  ts.flatMap (fun t => if y ∈ t then t.erase y else [])

def completions {A : Type} [DecidableEq A] (x y : A) (ts : List (List A)) : List A :=
  ts.flatMap (fun t => if x ∈ t ∧ y ∈ t then (t.erase x).erase y else [])

theorem neighbor_length {A : Type} [DecidableEq A] (y : A) (ts : List (List A))
    (h : ValidTriples ts) : (neighbors y ts).length = 2 * load y ts := by
  induction ts with
  | nil => simp [neighbors, load]
  | cons t ts ih =>
    have ht := h t (List.mem_cons_self ..)
    have hh := ih (fun s hs => h s (List.mem_cons_of_mem _ hs))
    simp only [neighbors, List.flatMap_cons, List.length_append, load, List.filter_cons]
    change (neighbors y ts).length = 2 * load y ts at hh
    change (if y ∈ t then t.erase y else []).length + (neighbors y ts).length = _
    rw [hh]
    by_cases hm : y ∈ t
    · simp [hm, ht.1, load]; omega
    · simp [hm, load]

theorem neighbor_count {A : Type} [DecidableEq A] (x y : A) (hxy : x ≠ y)
    (ts : List (List A)) (h : ValidTriples ts) :
    (neighbors y ts).count x = pairLoad x y ts := by
  induction ts with
  | nil => simp [neighbors, pairLoad]
  | cons t ts ih =>
    have ht := h t (List.mem_cons_self ..)
    have hh := ih (fun s hs => h s (List.mem_cons_of_mem _ hs))
    simp only [neighbors, List.flatMap_cons, List.count_append, pairLoad, List.filter_cons]
    change (if y ∈ t then t.erase y else []).count x + (neighbors y ts).count x = _
    rw [hh]
    by_cases hy : y ∈ t
    · by_cases hx : x ∈ t
      · simp [hy, hx, List.count_erase_of_ne hxy, ht.2.count_of_mem hx, pairLoad]; omega
      · simp [hy, hx, List.count_erase_of_ne hxy, List.count_eq_zero.mpr hx, pairLoad]
    · simp [hy, pairLoad]

theorem completion_length {A : Type} [DecidableEq A] (x y : A) (hxy : x ≠ y)
    (ts : List (List A)) (h : ValidTriples ts) :
    (completions x y ts).length = pairLoad x y ts := by
  induction ts with
  | nil => simp [completions, pairLoad]
  | cons t ts ih =>
    have ht := h t (List.mem_cons_self ..)
    have hh := ih (fun s hs => h s (List.mem_cons_of_mem _ hs))
    simp only [completions, List.flatMap_cons, List.length_append, pairLoad, List.filter_cons]
    change (if x ∈ t ∧ y ∈ t then (t.erase x).erase y else []).length + (completions x y ts).length = _
    rw [hh]
    by_cases hmem : x ∈ t ∧ y ∈ t
    · have hy : y ∈ t.erase x := (List.mem_erase_of_ne (Ne.symm hxy)).mpr hmem.2
      simp [hmem, hy, ht.1, pairLoad]; omega
    · simp [hmem, pairLoad]

theorem completion_iff {A : Type} [DecidableEq A] (x y a : A) (hax : a ≠ x) (hay : a ≠ y)
    (ts : List (List A)) :
    a ∈ completions x y ts ↔ ∃ t ∈ ts, x ∈ t ∧ y ∈ t ∧ a ∈ t := by
  simp only [completions, List.mem_flatMap]
  constructor
  · rintro ⟨t, ht, hm⟩
    by_cases hmem : x ∈ t ∧ y ∈ t
    · simp [hmem.1, hmem.2, List.mem_erase_of_ne hay, List.mem_erase_of_ne hax] at hm
      exact ⟨t, ht, hmem.1, hmem.2, hm⟩
    · simp [hmem] at hm
  · rintro ⟨t, ht, hx, hy, ha⟩
    exact ⟨t, ht, by simp [hx, hy, List.mem_erase_of_ne hay, List.mem_erase_of_ne hax, ha]⟩

-- Actual triple state extension: the near list consists of at most four
-- relevant colors, and the closing list of at most three distinct-color pairs.
theorem choose_from_triples {k d : Nat} (hd : 6 ≤ d) (hk : 800*d ≤ k)
    (ts : List (List (Fin k))) (htri : ValidTriples ts)
    (occ taken near : List (Fin k)) (closing : List (Fin k × Fin k))
    (ho : 4 * occ.length ≤ k*k*d) (ht : taken.length ≤ d)
    (hn : near.length ≤ 4) (hc : closing.length ≤ 3)
    (hnT : ∀ y ∈ near, y ∈ taken)
    (hcT : ∀ p ∈ closing, p.1 ∈ taken ∧ p.2 ∈ taken ∧ p.1 ≠ p.2)
    (hl : ∀ y, load y ts ≤ 4*k*d)
    (hp : ∀ x y, x ≠ y → pairLoad x y ts ≤ 128*d+3) :
    ∃ a : Fin k, a ∉ taken ∧ occ.count a < k*d ∧
      (∀ y ∈ near, pairLoad a y ts < 128*d) ∧
      (∀ p ∈ closing, ¬ ∃ t ∈ ts, p.1 ∈ t ∧ p.2 ∈ t ∧ a ∈ t) := by
  let N := near.map (fun y => neighbors y ts)
  let C := closing.map (fun p => completions p.1 p.2 ts)
  have hN : ∀ l ∈ N, l.length ≤ 8*k*d := by
    intro l hm
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hm
    rw [neighbor_length y ts htri]
    have hh := Nat.mul_le_mul_left 2 (hl y)
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh
  have hC : ∀ l ∈ C, l.length ≤ 128*d+3 := by
    intro l hm
    obtain ⟨p,hp',rfl⟩ := List.mem_map.mp hm
    have hne := (hcT p hp').2.2
    rw [completion_length p.1 p.2 hne ts htri]
    exact hp p.1 p.2 hne
  obtain ⟨a,ha,hao,han,hac⟩ := choose_symbol hd hk occ taken N C ho ht
    (by simpa [N] using hn) hN (by simpa [C] using hc) hC
  refine ⟨a,ha,hao,?_,?_⟩
  · intro y hy
    have hne : a ≠ y := by intro he; exact ha (he ▸ hnT y hy)
    have hh := han (neighbors y ts) (List.mem_map_of_mem hy)
    rwa [neighbor_count a y hne ts htri] at hh
  · intro p hp' hbad
    have hmem := hcT p hp'
    have hax : a ≠ p.1 := by intro he; exact ha (he ▸ hmem.1)
    have hay : a ≠ p.2 := by intro he; exact ha (he ▸ hmem.2.1)
    exact hac (completions p.1 p.2 ts) (List.mem_map_of_mem hp')
      ((completion_iff p.1 p.2 a hax hay ts).mpr hbad)

#print axioms neighbor_count
#print axioms completion_length
#print axioms completion_iff
#print axioms choose_from_triples
end StackedGreedy91
