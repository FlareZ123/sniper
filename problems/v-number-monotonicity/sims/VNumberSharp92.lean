import Std
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace VNumberSharp92

variable {V : Type} [DecidableEq V]
abbrev Adj (V : Type) := V → V → Bool

def Pair4 (L : Adj V) (a b c d : V) : Prop :=
  (L a b = true ∧ L c d = true) ∨
  (L a c = true ∧ L b d = true) ∨
  (L a d = true ∧ L b c = true)

def Dom (L : Adj V) (s vs : List V) : Prop :=
  ∀ v ∈ vs, ∃ u ∈ s, L u v = true

def Indep (L : Adj V) (s : List V) : Prop :=
  s.Pairwise (fun a b => L a b = false)

def extend (L : Adj V) (s : List V) : List V → List V
  | [] => s
  | x :: xs => if s.any (fun a => L a x) then extend L s xs
      else extend L (x :: s) xs

theorem extend_subset (L : Adj V) (s xs : List V) :
    ∀ x ∈ s, x ∈ extend L s xs := by
  induction xs generalizing s with
  | nil => simp [extend]
  | cons a xs ih =>
    simp only [extend]
    split
    · exact ih s
    · intro x hx
      exact ih (a :: s) x (by simp [hx])

theorem extend_length (L : Adj V) (s xs : List V) :
    (extend L s xs).length ≤ s.length + xs.length := by
  induction xs generalizing s with
  | nil => simp [extend]
  | cons a xs ih =>
    simp only [extend, List.length_cons]
    split
    · have h := ih s; omega
    · have h := ih (a :: s); simp only [List.length_cons] at h; omega

theorem extend_indep (L : Adj V) (sym : ∀ a b, L a b = L b a)
    (s xs : List V) (hs : Indep L s) : Indep L (extend L s xs) := by
  induction xs generalizing s with
  | nil => exact hs
  | cons a xs ih =>
    simp only [extend]
    split
    · exact ih s hs
    · rename_i h
      apply ih
      unfold Indep at *
      rw [List.pairwise_cons]
      refine ⟨?_, hs⟩
      intro b hb
      rw [sym a b]
      cases h' : L b a
      · rfl
      · exact False.elim (h (List.any_eq_true.mpr ⟨b, hb, h'⟩))

theorem extend_dom (L : Adj V) (refl : ∀ a, L a a = true) (s xs : List V) :
    Dom L (extend L s xs) xs := by
  induction xs generalizing s with
  | nil => simp [Dom]
  | cons a xs ih =>
    intro v hv
    simp only [List.mem_cons] at hv
    simp only [extend]
    split
    · rename_i h
      have ht : s.any (fun u => L u a) = true := by simpa using h
      rcases hv with rfl | hv
      · obtain ⟨u, hu, he⟩ := List.any_eq_true.mp ht
        exact ⟨u, extend_subset L s xs u hu, he⟩
      · exact ih s v hv
    · rcases hv with rfl | hv
      · exact ⟨v, extend_subset L (v :: s) xs v (by simp), refl v⟩
      · exact ih (a :: s) v hv

theorem small_dom (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a : V) :
    ∃ s, Indep L s ∧ Dom L s vs ∧
      s.length ≤ 1 + (vs.filter fun v => !(L a v)).length := by
  let rest := vs.filter fun v => !(L a v)
  let s := extend L [a] rest
  refine ⟨s, extend_indep L sym [a] rest (by simp [Indep]), ?_, ?_⟩
  · intro v hv
    cases h : L a v
    · have hv' : v ∈ rest := List.mem_filter.mpr ⟨hv, by simp [h]⟩
      exact extend_dom L refl [a] rest v hv'
    · exact ⟨a, extend_subset L [a] rest a (by simp), h⟩
  · simpa [s] using extend_length L [a] rest

-- A degree-three monomial times each variable has a quadratic-pair
-- factorization iff Pair4 holds for its four occurrences (loops allowed).
-- If one pair is missing, its two endpoints already dominate and are independent.
theorem missing_pair_dom (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a b c : V)
    (h : ∀ d ∈ vs, Pair4 L a b c d) (hab : L a b = false) :
    Indep L [a,b] ∧ Dom L [a,b] vs := by
  refine ⟨?_, ?_⟩
  · simp [Indep, hab]
  · intro d hd
    rcases h d hd with h1 | h2 | h3
    · simp [hab] at h1
    · exact ⟨b, by simp, h2.2⟩
    · exact ⟨a, by simp, h3.1⟩

theorem triple_dom (L : Adj V) (vs : List V) (a b c : V)
    (h : ∀ d ∈ vs, Pair4 L a b c d) : Dom L [a,b,c] vs := by
  intro d hd
  rcases h d hd with h1 | h2 | h3
  · exact ⟨c, by simp, h1.2⟩
  · exact ⟨b, by simp, h2.2⟩
  · exact ⟨a, by simp, h3.1⟩

def bc (b : Bool) : Nat := if b then 1 else 0
def nc (L : Adj V) (a : V) (vs : List V) : Nat := (vs.filter (L a)).length

theorem nc_cons (L : Adj V) (a x : V) (xs : List V) :
    nc L a (x :: xs) = bc (L a x) + nc L a xs := by
  cases h : L a x <;> simp [nc, bc, h] <;> omega

theorem nc_compl (L : Adj V) (a : V) (xs : List V) :
    nc L a xs + (xs.filter fun v => !(L a v)).length = xs.length := by
  induction xs with
  | nil => simp [nc]
  | cons x xs ih =>
    rw [nc_cons]
    cases h : L a x <;> simp [bc, h] <;> omega

theorem bc_pos (b : Bool) (h : b = true) : bc b = 1 := by simp [bc,h]

theorem cover3_count (L : Adj V) (a b c : V) (vs : List V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hall : ∀ t ∈ [a,b,c], ∀ u ∈ [a,b,c], L t u = true)
    (hdom : Dom L [a,b,c] vs) :
    nc L a vs + nc L b vs + nc L c vs ≥
      vs.length + 2 * (vs.count a + vs.count b + vs.count c) := by
  induction vs with
  | nil => simp [nc]
  | cons x xs ih =>
    have ht := ih (fun v hv => hdom v (by simp [hv]))
    obtain ⟨u,hu,he⟩ := hdom x (by simp)
    have hcover : L a x = true ∨ L b x = true ∨ L c x = true := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
      rcases hu with rfl | rfl | rfl <;> simp [he]
    simp only [nc_cons, List.length_cons, List.count_cons]
    by_cases hxa : x = a
    · subst x
      have haa := hall a (by simp) a (by simp)
      have hba := hall b (by simp) a (by simp)
      have hca := hall c (by simp) a (by simp)
      simp [bc, haa, hba, hca, hab, hac, Ne.symm hab, Ne.symm hac]
      omega
    · by_cases hxb : x = b
      · subst x
        have hab' := hall a (by simp) b (by simp)
        have hbb := hall b (by simp) b (by simp)
        have hcb := hall c (by simp) b (by simp)
        simp [bc, hab', hbb, hcb, hab, hbc, Ne.symm hab, Ne.symm hbc]
        omega
      · by_cases hxc : x = c
        · subst x
          have hac' := hall a (by simp) c (by simp)
          have hbc' := hall b (by simp) c (by simp)
          have hcc := hall c (by simp) c (by simp)
          simp [bc, hac', hbc', hcc, hac, hbc, Ne.symm hac, Ne.symm hbc]
          omega
        · have hsum : bc (L a x) + bc (L b x) + bc (L c x) ≥ 1 := by
            rcases hcover with h | h | h <;> simp [bc,h] <;> omega
          simp [hxa,hxb,hxc,Ne.symm hxa,Ne.symm hxb,Ne.symm hxc]
          omega

theorem cover2_count (L : Adj V) (a b : V) (vs : List V)
    (hab : a ≠ b) (hall : ∀ t ∈ [a,b], ∀ u ∈ [a,b], L t u = true)
    (hdom : Dom L [a,b] vs) :
    nc L a vs + nc L b vs ≥ vs.length + vs.count a + vs.count b := by
  induction vs with
  | nil => simp [nc]
  | cons x xs ih =>
    have ht := ih (fun v hv => hdom v (by simp [hv]))
    obtain ⟨u,hu,he⟩ := hdom x (by simp)
    have hcover : L a x = true ∨ L b x = true := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
      rcases hu with rfl | rfl <;> simp [he]
    simp only [nc_cons, List.length_cons, List.count_cons]
    by_cases hxa : x = a
    · subst x
      have haa := hall a (by simp) a (by simp)
      have hba := hall b (by simp) a (by simp)
      simp [bc, haa, hba, hab, Ne.symm hab]; omega
    · by_cases hxb : x = b
      · subst x
        have hab' := hall a (by simp) b (by simp)
        have hbb := hall b (by simp) b (by simp)
        simp [bc, hab', hbb, hab, Ne.symm hab]; omega
      · have hsum : bc (L a x) + bc (L b x) ≥ 1 := by
          rcases hcover with h | h <;> simp [bc,h] <;> omega
        simp [hxa,hxb,Ne.symm hxa,Ne.symm hxb]; omega

-- The exact arithmetic of the extremal upper bound.
theorem clique3_arith (n A B C : Nat) (h : A+B+C ≥ n+6) :
    n + 1 - A ≤ 2*n/3-1 ∨ n + 1 - B ≤ 2*n/3-1 ∨ n + 1 - C ≤ 2*n/3-1 := by omega

theorem clique2_arith (n A B : Nat) (h : A+B ≥ n+2) :
    n+1-A ≤ n/2 ∨ n+1-B ≤ n/2 := by omega

theorem small_dom_nc (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a : V) :
    ∃ s, Indep L s ∧ Dom L s vs ∧ s.length ≤ vs.length+1-nc L a vs := by
  obtain ⟨s,hi,hd,hs⟩ := small_dom L refl sym vs a
  have h := nc_compl L a vs
  exact ⟨s,hi,hd,by omega⟩

theorem pair4_swap12 (L : Adj V) (sym : ∀ a b, L a b = L b a)
    (a b c d : V) : Pair4 L a b c d ↔ Pair4 L b a c d := by
  unfold Pair4
  rw [← sym a b]
  constructor <;> intro h <;> rcases h with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inr ⟨h.2,h.1⟩)
  · exact Or.inr (Or.inl ⟨h.2,h.1⟩)
  · exact Or.inl h
  · exact Or.inr (Or.inr ⟨h.2,h.1⟩)
  · exact Or.inr (Or.inl ⟨h.2,h.1⟩)

theorem pair4_swap23 (L : Adj V) (sym : ∀ a b, L a b = L b a)
    (a b c d : V) : Pair4 L a b c d ↔ Pair4 L a c b d := by
  unfold Pair4
  rw [← sym b c]
  constructor <;> intro h <;> rcases h with h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr h)

theorem clique2_bound (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a b : V)
    (ha : a ∈ vs) (hb : b ∈ vs) (hne : a ≠ b) (hab : L a b = true)
    (hdom : Dom L [a,b] vs) :
    ∃ s, Indep L s ∧ Dom L s vs ∧ s.length ≤ vs.length/2 := by
  have hall : ∀ t ∈ [a,b], ∀ u ∈ [a,b], L t u = true := by
    intro t ht u hu
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht hu
    rcases ht with rfl | rfl <;> rcases hu with rfl | rfl <;>
      first | exact refl _ | exact hab | exact (sym _ _).trans hab
  have hc := cover2_count L a b vs hne hall hdom
  have hca : 0 < vs.count a := List.count_pos_iff.mpr ha
  have hcb : 0 < vs.count b := List.count_pos_iff.mpr hb
  rcases clique2_arith vs.length (nc L a vs) (nc L b vs) (by omega) with h | h
  · obtain ⟨s,hi,hd,hs⟩ := small_dom_nc L refl sym vs a
    exact ⟨s,hi,hd,by omega⟩
  · obtain ⟨s,hi,hd,hs⟩ := small_dom_nc L refl sym vs b
    exact ⟨s,hi,hd,by omega⟩

theorem clique3_bound (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a b c : V)
    (ha : a ∈ vs) (hb : b ∈ vs) (hc : c ∈ vs)
    (hne1 : a ≠ b) (hne2 : a ≠ c) (hne3 : b ≠ c)
    (hab : L a b = true) (hac : L a c = true) (hbc : L b c = true)
    (hdom : Dom L [a,b,c] vs) :
    ∃ s, Indep L s ∧ Dom L s vs ∧ s.length ≤ 2*vs.length/3-1 := by
  have hall : ∀ t ∈ [a,b,c], ∀ u ∈ [a,b,c], L t u = true := by
    intro t ht u hu
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht hu
    rcases ht with rfl | rfl | rfl <;> rcases hu with rfl | rfl | rfl <;>
      first | exact refl _ | exact hab | exact hac | exact hbc |
      exact (sym _ _).trans hab | exact (sym _ _).trans hac | exact (sym _ _).trans hbc
  have h := cover3_count L a b c vs hne1 hne2 hne3 hall hdom
  have hca : 0 < vs.count a := List.count_pos_iff.mpr ha
  have hcb : 0 < vs.count b := List.count_pos_iff.mpr hb
  have hcc : 0 < vs.count c := List.count_pos_iff.mpr hc
  rcases clique3_arith vs.length (nc L a vs) (nc L b vs) (nc L c vs) (by omega) with h | h | h
  · obtain ⟨s,hi,hd,hs⟩ := small_dom_nc L refl sym vs a
    exact ⟨s,hi,hd,by omega⟩
  · obtain ⟨s,hi,hd,hs⟩ := small_dom_nc L refl sym vs b
    exact ⟨s,hi,hd,by omega⟩
  · obtain ⟨s,hi,hd,hs⟩ := small_dom_nc L refl sym vs c
    exact ⟨s,hi,hd,by omega⟩

theorem sharp_upper (L : Adj V) (refl : ∀ a, L a a = true)
    (sym : ∀ a b, L a b = L b a) (vs : List V) (a b c : V)
    (ha : a ∈ vs) (hb : b ∈ vs) (hc : c ∈ vs) (hn : vs.length ≥ 4)
    (h : ∀ d ∈ vs, Pair4 L a b c d) :
    ∃ s, Indep L s ∧ Dom L s vs ∧
      s.length ≤ max (vs.length/2) (2*vs.length/3-1) := by
  cases hab : L a b
  · obtain ⟨hi,hd⟩ := missing_pair_dom L refl sym vs a b c h hab
    exact ⟨[a,b],hi,hd,by simp; omega⟩
  cases hac : L a c
  · have hh : ∀ d ∈ vs, Pair4 L a c b d := fun d hd => (pair4_swap23 L sym a b c d).mp (h d hd)
    obtain ⟨hi,hd⟩ := missing_pair_dom L refl sym vs a c b hh hac
    exact ⟨[a,c],hi,hd,by simp; omega⟩
  cases hbc : L b c
  · have hh : ∀ d ∈ vs, Pair4 L b c a d := fun d hd =>
      (pair4_swap23 L sym b a c d).mp ((pair4_swap12 L sym a b c d).mp (h d hd))
    obtain ⟨hi,hd⟩ := missing_pair_dom L refl sym vs b c a hh hbc
    exact ⟨[b,c],hi,hd,by simp; omega⟩
  have hd := triple_dom L vs a b c h
  by_cases hab' : a = b
  · subst b
    by_cases hac' : a = c
    · subst c
      exact ⟨[a],by simp [Indep],by simpa [Dom] using hd,by simp; omega⟩
    · have hdom : Dom L [a,c] vs := by simpa [Dom,or_assoc] using hd
      obtain ⟨s,hi,hd,hs⟩ := clique2_bound L refl sym vs a c ha hc hac' hac hdom
      exact ⟨s,hi,hd,Nat.le_trans hs (Nat.le_max_left _ _)⟩
  · by_cases hac' : a = c
    · subst c
      have hdom : Dom L [a,b] vs := by simpa [Dom,or_assoc,or_comm,or_left_comm] using hd
      obtain ⟨s,hi,hd,hs⟩ := clique2_bound L refl sym vs a b ha hb hab' hab hdom
      exact ⟨s,hi,hd,Nat.le_trans hs (Nat.le_max_left _ _)⟩
    · by_cases hbc' : b = c
      · subst c
        have hdom : Dom L [a,b] vs := by simpa [Dom] using hd
        obtain ⟨s,hi,hd,hs⟩ := clique2_bound L refl sym vs a b ha hb hab' hab hdom
        exact ⟨s,hi,hd,Nat.le_trans hs (Nat.le_max_left _ _)⟩
      · obtain ⟨s,hi,hd,hs⟩ := clique3_bound L refl sym vs a b c ha hb hc hab' hac' hbc' hab hac hbc hd
        exact ⟨s,hi,hd,Nat.le_trans hs (Nat.le_max_right _ _)⟩

#print axioms sharp_upper
#print axioms extend_subset
#print axioms extend_length
#print axioms extend_indep
#print axioms extend_dom
#print axioms small_dom
#print axioms missing_pair_dom
#print axioms triple_dom
#print axioms cover3_count
#print axioms cover2_count
#print axioms clique3_arith
#print axioms clique2_arith
end VNumberSharp92
