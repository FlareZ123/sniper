import Std

namespace HeightThree39

/-- A list of bad outcomes of the same size as an exhaustive no-duplicate
    candidates cannot cover it if a bad outcome is counted at least twice. -/
theorem missing_of_duplicate {α : Type} [BEq α] [LawfulBEq α]
    (candidates bad : List α) (hU : candidates.Nodup)
    (hLen : candidates.length = bad.length)
    (x : α) (hx : 2 ≤ bad.count x) :
    ∃ y ∈ candidates, y ∉ bad := by
  classical
  by_cases he : ∃ y ∈ candidates, y ∉ bad
  · exact he
  exfalso
  have h : ∀ a ∈ candidates, a ∈ bad := by
    intro a ha
    by_cases hab : a ∈ bad
    · exact hab
    · exact False.elim (he ⟨a, ha, hab⟩)
  have hxmem : x ∈ bad := List.count_pos_iff.mp (by omega)
  have hs : candidates ⊆ bad.erase x := by
    intro a ha
    by_cases hax : a = x
    · subst a
      apply List.count_pos_iff.mp
      rw [List.count_erase]
      simp
      omega
    · exact (List.mem_erase_of_ne hax).mpr (h a ha)
  have hle := hU.length_le_of_subset hs
  rw [List.length_erase_of_mem hxmem] at hle
  have hb : 2 ≤ bad.length := Nat.le_trans hx List.count_le_length
  omega

/-- Constant list lengths, including the empty index case. -/
theorem uniform_flatmap_length {α : Type u} {β : Type v} (indices : List α)
    (bad : α → List β) (c : Nat)
    (h : ∀ i ∈ indices, (bad i).length = c) :
    (indices.flatMap bad).length = indices.length * c := by
  induction indices with
  | nil => simp
  | cons a rest ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [h a (by simp), ih (fun i hi => h i (by simp [hi])), Nat.add_mul]
    omega

/-- The arithmetic in the monic-degree-n count: q^2 remainder events,
    each with q^(n-2) lifts. -/
theorem quadratic_event_budget (q n : Nat) (hn : 2 ≤ n) :
    q^2 * q^(n-2) = q^n := by
  rw [Nat.mul_comm, Nat.pow_sub_mul_pow q hn]

/-- Abstract avoidance theorem, with the overlap of two bad remainder events
    stated as a repeated entry in the exhaustive bad-outcome list. -/
theorem quadratic_avoidance {α β : Type} [BEq α] [LawfulBEq α]
    (q n : Nat) (hn : 2 ≤ n)
    (candidates : List α) (indices : List β) (bad : β → List α)
    (hU : candidates.Nodup) (hUn : candidates.length = q^n)
    (hI : indices.length = q^2)
    (hB : ∀ i ∈ indices, (bad i).length = q^(n-2))
    (x : α) (hx : 2 ≤ (indices.flatMap bad).count x) :
    ∃ f ∈ candidates, ∀ i ∈ indices, f ∉ bad i := by
  have hL : candidates.length = (indices.flatMap bad).length := by
    rw [hUn, uniform_flatmap_length indices bad _ hB, hI, quadratic_event_budget q n hn]
  obtain ⟨f, hf, hbad⟩ := missing_of_duplicate candidates (indices.flatMap bad) hU hL x hx
  exact ⟨f, hf, fun i hi hfi => hbad (List.mem_flatMap.mpr ⟨i, hi, hfi⟩)⟩

/-- Two distinct indices containing x count x at least twice. -/
theorem overlap_count {α β : Type} [BEq α] [LawfulBEq α]
    (indices : List β) (bad : β → List α) (i j : β)
    (hij : i ≠ j) (hi : i ∈ indices) (hj : j ∈ indices)
    (x : α) (hxi : x ∈ bad i) (hxj : x ∈ bad j) :
    2 ≤ (indices.flatMap bad).count x := by
  induction indices with
  | nil => simp at hi
  | cons a rest ih =>
    rw [List.flatMap_cons, List.count_append]
    rcases List.mem_cons.mp hi with hia | hir
    · subst a
      have hjr : j ∈ rest := (List.mem_cons.mp hj).resolve_left (Ne.symm hij)
      have h1 := List.count_pos_iff.mpr hxi
      have h2 := List.count_pos_iff.mpr (List.mem_flatMap.mpr ⟨j, hjr, hxj⟩)
      omega
    · rcases List.mem_cons.mp hj with hja | hjr
      · subst a
        have h1 := List.count_pos_iff.mpr hxj
        have h2 := List.count_pos_iff.mpr (List.mem_flatMap.mpr ⟨i, hir, hxi⟩)
        omega
      · have hh := ih hir hjr
        omega

/-- All counting hypotheses in the polynomial construction imply existence. -/
theorem quadratic_avoidance_overlap {α β : Type} [BEq α] [LawfulBEq α]
    (q n : Nat) (hn : 2 ≤ n)
    (candidates : List α) (indices : List β) (bad : β → List α)
    (hU : candidates.Nodup) (hUn : candidates.length = q^n)
    (hI : indices.length = q^2)
    (hB : ∀ i ∈ indices, (bad i).length = q^(n-2))
    (i j : β) (hij : i ≠ j) (hi : i ∈ indices) (hj : j ∈ indices)
    (x : α) (hxi : x ∈ bad i) (hxj : x ∈ bad j) :
    ∃ f ∈ candidates, ∀ i ∈ indices, f ∉ bad i :=
  quadratic_avoidance q n hn candidates indices bad hU hUn hI hB x
    (overlap_count indices bad i j hij hi hj x hxi hxj)

/-- In the absence of a common divisor of degree >=2, a pair with
    maximal degree n+1 has reduced maximal degree at least n. -/
theorem degree_gap (n d g : Nat) (hd : d = n ∨ d = n+1)
    (hg : (d = n → g = 0) ∧ (d = n+1 → g ≤ 1)) : n ≤ d-g := by
  rcases hd with hd | hd
  · rw [hg.1 hd, hd]; omega
  · have := hg.2 hd; omega

/-- Exact degree threshold used for evaluating product polynomials. -/
theorem product_degree_lt (n m a b : Nat) (hm : 2*n+1 ≤ m)
    (ha : a < n) (hb : b ≤ n+1) : a+b < m := by omega

#print axioms missing_of_duplicate
#print axioms uniform_flatmap_length
#print axioms quadratic_event_budget
#print axioms quadratic_avoidance
#print axioms overlap_count
#print axioms quadratic_avoidance_overlap
#print axioms degree_gap
#print axioms product_degree_lt


/-- Enumerate coefficient words over a literal alphabet. -/
def words (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap (fun a => (words alphabet n).map (fun w => a :: w))

theorem words_length (alphabet : List α) (n : Nat) :
    (words alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words]
    rw [uniform_flatmap_length alphabet _ (alphabet.length ^ n) (by intro a ha; simp [ih]),
        Nat.pow_succ, Nat.mul_comm]

theorem words_nodup (alphabet : List α) (h : alphabet.Nodup) (n : Nat) :
    (words alphabet n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words, List.nodup_iff_pairwise_ne, List.pairwise_flatMap]
    constructor
    · intro a ha
      rw [List.pairwise_map]
      exact ih.imp (by intro u v huv huv'; exact huv (List.cons.inj huv').2)
    · exact h.imp (by
        intro a b hab x hx y hy heq
        obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hx
        obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hy
        exact hab (List.cons.inj heq).1)

theorem mem_words_iff (alphabet : List α) (h : ∀ a : α, a ∈ alphabet)
    (n : Nat) (w : List α) : w ∈ words alphabet n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words, List.mem_flatMap, List.mem_map]
    | cons a rest =>
      constructor
      · intro hw
        obtain ⟨b, hb, hm⟩ := List.mem_flatMap.mp hw
        obtain ⟨v, hv, heq⟩ := List.mem_map.mp hm
        have hv' := (List.cons.inj heq).2
        subst v
        simp [(ih rest).mp hv]
      · intro hw
        apply List.mem_flatMap.mpr
        exact ⟨a, h a, List.mem_map.mpr ⟨rest, (ih rest).mpr (by simpa using hw), rfl⟩⟩

section Ring
variable {F : Type} [Lean.Grind.CommRing F]

/-- Literal coefficient recurrence modulo X^2 - t X - u.
    A pair (c,d) represents c+dX, and a descending Horner coefficient
    a sends it to X(c+dX)+a.  A monic polynomial starts with (1,0). -/
def step (t u : F) (cd : F × F) (a : F) : F × F :=
  (u*cd.2+a, cd.1+t*cd.2)

def rem2 (t u : F) (coeffs : List F) : F × F :=
  coeffs.foldl (step t u) (1,0)

/-- Append the unique two coefficients to reach the given target remainder. -/
def complete (t u r s : F) (high : List F) : List F :=
  let cd := rem2 t u high
  let w := cd.1+t*cd.2
  high ++ [s-u*cd.2-t*w, r-u*w]

theorem rem_complete (t u r s : F) (high : List F) :
    rem2 t u (complete t u r s high) = (r,s) := by
  unfold complete rem2
  rw [List.foldl_append]
  simp only [List.foldl_cons, List.foldl_nil, step, Prod.mk.injEq]
  constructor <;> grind

theorem complete_unique (t u r s : F) (high : List F) (a b : F)
    (h : rem2 t u (high ++ [a,b]) = (r,s)) :
    high ++ [a,b] = complete t u r s high := by
  unfold rem2 at h
  rw [List.foldl_append] at h
  simp only [List.foldl_cons, List.foldl_nil, step, Prod.mk.injEq] at h
  unfold complete rem2
  congr 1
  have ha : a = s-u*(List.foldl (step t u) (1,0) high).2-
    t*((List.foldl (step t u) (1,0) high).1+t*(List.foldl (step t u) (1,0) high).2) := by grind
  have hb : b = r-u*((List.foldl (step t u) (1,0) high).1+t*(List.foldl (step t u) (1,0) high).2) := by grind
  rw [← ha, ← hb]

theorem complete_length (t u r s : F) (high : List F) :
    (complete t u r s high).length = high.length+2 := by
  simp [complete]

/-- Two last coefficients always exist at length at least two. -/
theorem split_last_two {α : Type} (w : List α) (n : Nat)
    (h : w.length = n+2) : ∃ high a b, high.length = n ∧ w = high ++ [a,b] := by
  let tail := w.drop n
  have ht : tail.length = 2 := by simp [tail, List.length_drop, h]
  cases he : tail with
  | nil => simp [he] at ht
  | cons a rest =>
    cases hr : rest with
    | nil => simp [he, hr] at ht
    | cons b rest2 =>
      have hn : rest2 = [] := by simpa [he, hr] using ht
      refine ⟨w.take n, a,b, ?_, ?_⟩
      · simp [List.length_take, h]
      · have hall := List.take_append_drop n w
        change w.take n ++ tail = w at hall
        rw [he, hr, hn] at hall
        exact hall.symm

/-- Exact enumeration of a single bad quadratic event. -/
def badList (alphabet : List F) (n : Nat) (tu : F × F) : List (List F) :=
  (words alphabet (n-2)).map (complete tu.1 tu.2 (-tu.1) 0)

theorem badList_length (alphabet : List F) (n : Nat) (tu : F × F) :
    (badList alphabet n tu).length = alphabet.length ^ (n-2) := by
  simp [badList, words_length]

theorem badList_mem_iff (alphabet : List F) (hF : ∀ a : F, a ∈ alphabet)
    (n : Nat) (hn : 2 ≤ n) (w : List F) (hw : w.length = n) (t u : F) :
    w ∈ badList alphabet n (t,u) ↔ rem2 t u w = (-t,0) := by
  constructor
  · intro hm
    obtain ⟨high, hh, he⟩ := List.mem_map.mp hm
    rw [← he]
    exact rem_complete t u (-t) 0 high
  · intro hrem
    have hl : w.length = (n-2)+2 := by omega
    obtain ⟨high,a,b,hh,he⟩ := split_last_two w (n-2) hl
    apply List.mem_map.mpr
    refine ⟨high, (mem_words_iff alphabet hF _ _).mpr hh, ?_⟩
    rw [he] at hrem ⊢
    exact (complete_unique t u (-t) 0 high a b hrem).symm

def indices (alphabet : List F) : List (F × F) :=
  alphabet.flatMap (fun t => alphabet.map (fun u => (t,u)))

theorem indices_length (alphabet : List F) :
    (indices alphabet).length = alphabet.length ^ 2 := by
  unfold indices
  rw [uniform_flatmap_length alphabet _ alphabet.length (by intro a ha; simp)]
  simp [Nat.pow_succ]

theorem indices_mem (alphabet : List F) (hF : ∀ a : F, a ∈ alphabet) (t u : F) :
    (t,u) ∈ indices alphabet := by
  exact List.mem_flatMap.mpr ⟨t, hF t, List.mem_map.mpr ⟨u,hF u,rfl⟩⟩

/-- Explicit overlap: X^2 and X^2-X+1.  Choose high coefficients
    whose remainder at the latter is X, then append two zeroes. -/
theorem overlap_words (n : Nat) (hn : 3 ≤ n) :
    ∃ w : List F, w.length = n ∧ rem2 0 0 w = (0,0) ∧ rem2 1 (-1) w = (-1,0) := by
  have hx : ∃ high : List F, high.length = n-2 ∧ rem2 1 (-1) high = (0,1) := by
    by_cases h : n = 3
    · subst n
      refine ⟨[0], by simp, ?_⟩
      simp only [rem2, List.foldl_cons, List.foldl_nil, step, Prod.mk.injEq]
      constructor <;> grind
    · let high0 : List F := List.replicate (n-4) 0
      refine ⟨complete 1 (-1) 0 1 high0, ?_, rem_complete 1 (-1) 0 1 high0⟩
      rw [complete_length, List.length_replicate]
      omega
  obtain ⟨high,hh,hr⟩ := hx
  refine ⟨high ++ [0,0], by simp; omega, ?_, ?_⟩
  · unfold rem2
    rw [List.foldl_append]
    simp only [List.foldl_cons, List.foldl_nil, step, Prod.mk.injEq]
    constructor <;> grind
  · unfold rem2 at hr ⊢
    rw [List.foldl_append, hr]
    simp only [List.foldl_cons, List.foldl_nil, step, Prod.mk.injEq]
    constructor <;> grind

/-- Actual coefficient-level existence theorem over any nontrivial finite
    commutative ring with exhaustive no-duplicate alphabet.  The alphabet
    hypothesis is automatic for every finite field.  No polynomial search
    or finite-degree cutoff is a premise. -/
theorem good_monic (alphabet : List F) [BEq F] [LawfulBEq F]
    (hF : ∀ a : F, a ∈ alphabet) (hN : alphabet.Nodup)
    (h01 : (0 : F) ≠ 1) (n : Nat) (hn : 3 ≤ n) :
    ∃ w : List F, w.length = n ∧ ∀ t u : F, rem2 t u w ≠ (-t,0) := by
  obtain ⟨x,hxl,hx0,hx1⟩ := overlap_words (F := F) n hn
  have hi : ((0,0) : F × F) ≠ (1,-1) := by
    intro h
    exact h01 (congrArg Prod.fst h)
  have hx0' : x ∈ badList alphabet n (0,0) := by
    apply (badList_mem_iff alphabet hF n (by omega) x hxl 0 0).mpr
    have hzero : (-(0 : F)) = 0 := by grind
    simpa [hzero] using hx0
  have hx1' : x ∈ badList alphabet n (1,-1) :=
    (badList_mem_iff alphabet hF n (by omega) x hxl 1 (-1)).mpr hx1
  obtain ⟨w, hw, hgood⟩ := quadratic_avoidance_overlap alphabet.length n (by omega)
    (words alphabet n) (indices alphabet) (badList alphabet n)
    (words_nodup alphabet hN n) (words_length alphabet n) (indices_length alphabet)
    (by intro i hi; exact badList_length alphabet n i)
    (0,0) (1,-1) hi (indices_mem alphabet hF 0 0) (indices_mem alphabet hF 1 (-1))
    x hx0' hx1'
  have hwlen := (mem_words_iff alphabet hF n w).mp hw
  refine ⟨w,hwlen,?_⟩
  intro t u hbad
  exact hgood (t,u) (indices_mem alphabet hF t u)
    ((badList_mem_iff alphabet hF n (by omega) w hwlen t u).mpr hbad)

end Ring

#print axioms words_length
#print axioms words_nodup
#print axioms mem_words_iff
#print axioms rem_complete
#print axioms complete_unique
#print axioms complete_length
#print axioms split_last_two
#print axioms badList_length
#print axioms badList_mem_iff
#print axioms indices_length
#print axioms indices_mem
#print axioms overlap_words
#print axioms good_monic

end HeightThree39
