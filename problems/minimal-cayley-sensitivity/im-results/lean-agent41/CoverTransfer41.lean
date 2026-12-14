import Std

/-! Core-only formal proof of the rectangular signed-matrix transfer.
    Integer vectors suffice for the integer signed cube matrix: a rectangular
    integer matrix with more columns than rows has a nonzero integer kernel.
    No `sorry`, `native_decide`, or external libraries are used. -/
namespace CoverTransfer41

universe u v w
variable {α : Type u} {β : Type v} {γ : Type w}

def ssum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

@[simp] theorem ssum_nil (f : α → Int) : ssum [] f = 0 := rfl
@[simp] theorem ssum_cons (x : α) (xs : List α) (f : α → Int) :
    ssum (x :: xs) f = f x + ssum xs f := rfl

theorem ssum_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : ssum xs f = ssum xs g := by
  unfold ssum
  rw [List.map_inj_left.mpr h]

theorem ssum_zero (xs : List α) : ssum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem ssum_const (xs : List α) (a : Int) :
    ssum xs (fun _ => a) = (xs.length : Int) * a := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; grind

theorem ssum_add (xs : List α) (f g : α → Int) :
    ssum xs (fun x => f x + g x) = ssum xs f + ssum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem ssum_mul (xs : List α) (a : Int) (f : α → Int) :
    ssum xs (fun x => a * f x) = a * ssum xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem ssum_mul_right (xs : List α) (a : Int) (f : α → Int) :
    ssum xs (fun x => f x * a) = ssum xs f * a := by
  simpa only [Int.mul_comm] using ssum_mul xs a f

theorem ssum_neg (xs : List α) (f : α → Int) :
    ssum xs (fun x => - f x) = - ssum xs f := by
  simpa using ssum_mul xs (-1) f

theorem ssum_sub (xs : List α) (f g : α → Int) :
    ssum xs (fun x => f x - g x) = ssum xs f - ssum xs g := by
  simp only [Int.sub_eq_add_neg, ssum_add, ssum_neg]

theorem ssum_append (xs ys : List α) (f : α → Int) :
    ssum (xs ++ ys) f = ssum xs f + ssum ys f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem ssum_map (xs : List α) (g : α → β) (f : β → Int) :
    ssum (xs.map g) f = ssum xs (fun x => f (g x)) := by
  simp [ssum, List.map_map, Function.comp_def]

theorem ssum_le (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : ssum xs f ≤ ssum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [ssum_cons]
    omega

theorem ssum_nonneg (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ ssum xs f := by
  simpa [ssum_zero] using ssum_le xs (fun _ => 0) f h

theorem ssum_perm {xs ys : List α} (hp : xs.Perm ys) (f : α → Int) :
    ssum xs f = ssum ys f := by
  induction hp with
  | nil => rfl
  | cons x hp ih => simp [ih]
  | swap x y l => simp; omega
  | trans p q hp hq => exact hp.trans hq

theorem ssum_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    ssum xs (fun x => ssum ys (f x)) =
    ssum ys (fun y => ssum xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [ssum_zero]
  | cons x xs ih => simp only [ssum_cons, ih, ssum_add]

theorem ssum_filter (xs : List α) (p : α → Bool) (f : α → Int) :
    ssum (xs.filter p) f = ssum xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h, ih]

theorem ssum_filter_support (xs : List α) (p : α → Bool) (f : α → Int)
    (h : ∀ x ∈ xs, p x = false → f x = 0) :
    ssum (xs.filter p) f = ssum xs f := by
  rw [ssum_filter]
  apply ssum_congr
  intro x hx
  cases hp : p x
  · simp [h x hx hp]
  · simp

def sq (a : Int) : Int := a*a

theorem sq_nonneg (a : Int) : 0 ≤ sq a := by
  change 0 ≤ a*a
  rcases Int.le_total 0 a with ha | ha
  · exact Int.mul_nonneg ha ha
  · exact Int.mul_nonneg_of_nonpos_of_nonpos ha ha

theorem sq_pos {a : Int} (h : a ≠ 0) : 0 < sq a := by
  have hn := sq_nonneg a
  have hz : sq a ≠ 0 := by simpa [sq, Int.mul_eq_zero] using h
  omega

def normSq (xs : List α) (f : α → Int) : Int := ssum xs (fun x => sq (f x))

theorem normSq_nonneg (xs : List α) (f : α → Int) : 0 ≤ normSq xs f :=
  ssum_nonneg xs _ (fun x _ => sq_nonneg (f x))

theorem normSq_pos (xs : List α) (f : α → Int)
    (h : ∃ x ∈ xs, f x ≠ 0) : 0 < normSq xs f := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [normSq, ssum_cons]
    have hn := normSq_nonneg xs f
    have hx := sq_nonneg (f x)
    obtain ⟨y, hy, hne⟩ := h
    simp only [List.mem_cons] at hy
    rcases hy with he | ht
    · subst y
      have hp := sq_pos hne
      unfold normSq at hn
      omega
    · have hp := ih ⟨y, ht, hne⟩
      unfold normSq at hp
      omega

def dot (cols : List α) (row f : α → Int) : Int :=
  ssum cols (fun x => row x * f x)

/-- Integer kernel existence by fraction-free elimination. The columns are
    literally a duplicate-free list; the function is zero off that list. -/
theorem rectangular_integer_kernel [DecidableEq α] (rows : List (α → Int))
    (cols : List α) (hn : cols.Nodup) (hwide : rows.length < cols.length) :
    ∃ f : α → Int, (∀ x, x ∉ cols → f x = 0) ∧
      (∃ x ∈ cols, f x ≠ 0) ∧ ∀ row ∈ rows, dot cols row f = 0 := by
  generalize hlen : rows.length = n
  induction n using Nat.strongRecOn generalizing rows cols with
  | ind n ih =>
    cases rows with
    | nil =>
      cases cols with
      | nil => simp at hwide
      | cons a cs =>
        refine ⟨fun x => if x = a then 1 else 0, ?_, ?_, ?_⟩
        · intro x hx
          have hne : x ≠ a := by intro h; subst x; exact hx (by simp)
          simp [hne]
        · exact ⟨a, by simp, by simp⟩
        · simp
    | cons row rows =>
      classical
      have hlt : rows.length < n := by simp at hlen; omega
      by_cases hz : ∀ x ∈ cols, row x = 0
      · have hsmall : rows.length < cols.length := by simp at hwide; omega
        obtain ⟨f, hs, hp, hk⟩ := ih rows.length hlt rows cols hn hsmall rfl
        refine ⟨f, hs, hp, ?_⟩
        intro r hr
        simp only [List.mem_cons] at hr
        rcases hr with he | ht
        · subst r
          unfold dot
          calc
            ssum cols (fun x => row x * f x) = ssum cols (fun _ => 0) :=
              ssum_congr _ _ _ (fun x hx => by simp [hz x hx])
            _ = 0 := ssum_zero _
        · exact hk r ht
      · obtain ⟨a, ha, hpivot⟩ := (Classical.not_forall.mp hz).imp (fun a h => Classical.not_imp.mp h)
        let cs := cols.erase a
        have hc : cs.Nodup := hn.erase a
        have ha0 : a ∉ cs := hn.not_mem_erase
        have hl : cs.length = cols.length - 1 := List.length_erase_of_mem ha
        let rs := rows.map (fun r x => row a * r x - r a * row x)
        have hrl : rs.length = rows.length := List.length_map _
        have hsmall : rs.length < cs.length := by
          simp only [List.length_cons] at hwide
          omega
        obtain ⟨g, hg, hgn, hker⟩ := ih rows.length hlt rs cs hc hsmall hrl
        let t := dot cs row g
        let f : α → Int := fun x => if x = a then -t else row a * g x
        have hf : ∀ x ∈ cs, f x = row a * g x := by
          intro x hx
          have hne : x ≠ a := by intro h; subst x; exact ha0 hx
          simp [f, hne]
        have hfa : f a = -t := by simp [f]
        have hsplit (r : α → Int) : dot cols r f = r a * (-t) + row a * dot cs r g := by
          unfold dot
          rw [ssum_perm (List.perm_cons_erase ha)]
          simp only [ssum_cons, hfa]
          have he : ssum cs (fun x => r x * f x) = row a * ssum cs (fun x => r x * g x) := by
            rw [← ssum_mul]
            apply ssum_congr
            intro x hx
            rw [hf x hx]
            grind
          rw [he]
        refine ⟨f, ?_, ?_, ?_⟩
        · intro x hx
          have hne : x ≠ a := by intro he; subst x; exact hx ha
          have hnot : x ∉ cs := by intro h; exact hx (List.mem_of_mem_erase h)
          simp [f, hne, hg x hnot]
        · obtain ⟨x, hx, hgnx⟩ := hgn
          refine ⟨x, List.mem_of_mem_erase hx, ?_⟩
          rw [hf x hx]
          simp [Int.mul_eq_zero, hpivot, hgnx]
        · intro r hr
          simp only [List.mem_cons] at hr
          rw [hsplit]
          rcases hr with he | ht
          · subst r
            dsimp [t]
            grind
          · have hm : (fun x => row a * r x - r a * row x) ∈ rs := List.mem_map_of_mem ht
            have hk := hker _ hm
            have heq : dot cs (fun x => row a * r x - r a * row x) g =
                row a * dot cs r g - r a * t := by
              simp only [t, dot, ← ssum_mul, ← ssum_sub]
              apply ssum_congr
              intro x hx
              grind
            rw [heq] at hk
            grind

/-- Unweighted Cauchy--Schwarz, proved by the variance identity on any list. -/
theorem cauchy_list (xs : List α) (f : α → Int) :
    sq (ssum xs f) ≤ (xs.length : Int) * normSq xs f := by
  induction xs with
  | nil => simp [sq, normSq]
  | cons a xs ih =>
    have hv := ssum_nonneg xs (fun x => sq (f x - f a)) (fun x _ => sq_nonneg _)
    have hident : ssum xs (fun x => sq (f x - f a)) =
        normSq xs f - (2 * f a) * ssum xs f + (xs.length : Int) * sq (f a) := by
      calc
        ssum xs (fun x => sq (f x - f a)) =
            ssum xs (fun x => sq (f x) - (2 * f a) * f x + sq (f a)) := by
          apply ssum_congr
          intro x hx
          unfold sq
          grind
        _ = _ := by simp only [ssum_add, ssum_sub, ssum_mul, ssum_const, normSq]
    rw [hident] at hv
    have he : ((a :: xs).length : Int) * normSq (a :: xs) f - sq (ssum (a :: xs) f) =
        ((xs.length : Int) * normSq xs f - sq (ssum xs f)) +
          (normSq xs f - (2 * f a) * ssum xs f + (xs.length : Int) * sq (f a)) := by
      simp only [List.length_cons, Int.natCast_add, normSq, ssum_cons, sq]
      grind
    omega

def countI (xs : List α) (p : α → Bool) : Int := ((xs.filter p).length : Int)

theorem countI_eq_sum (xs : List α) (p : α → Bool) :
    countI xs p = ssum xs (fun x => if p x then 1 else 0) := by
  rw [← ssum_filter]
  simp [countI, ssum_const]

theorem ssum_filter_const (xs : List α) (p : α → Bool) (a : Int) :
    ssum xs (fun x => if p x then a else 0) = countI xs p * a := by
  rw [← ssum_filter, ssum_const]
  rfl

theorem countI_nonneg (xs : List α) (p : α → Bool) : 0 ≤ countI xs p := by
  unfold countI; omega

/-- Operator norm bound using maximum row and column support counts. -/
theorem rectangular_norm_bound (rows : List β) (cols : List α)
    (A : β → α → Int) (f : α → Int) (p q : Int)
    (hp : 0 ≤ p) (_hq : 0 ≤ q)
    (hunit : ∀ y ∈ rows, ∀ x ∈ cols, A y x = -1 ∨ A y x = 0 ∨ A y x = 1)
    (hrow : ∀ y ∈ rows, countI cols (fun x => A y x != 0) ≤ p)
    (hcol : ∀ x ∈ cols, countI rows (fun y => A y x != 0) ≤ q) :
    normSq rows (fun y => dot cols (A y) f) ≤ p*q*normSq cols f := by
  have hrowBound : ∀ y ∈ rows, sq (dot cols (A y) f) ≤
      p * ssum cols (fun x => if A y x != 0 then sq (f x) else 0) := by
    intro y hy
    let ns := cols.filter (fun x => A y x != 0)
    have he : dot cols (A y) f = ssum ns (fun x => A y x * f x) := by
      unfold dot ns
      symm
      apply ssum_filter_support
      intro x hx hzero
      have hz : A y x = 0 := by simpa using hzero
      simp [hz]
    have hsq : normSq ns (fun x => A y x * f x) = normSq ns f := by
      unfold normSq
      apply ssum_congr
      intro x hx
      have hmem := List.mem_filter.mp hx
      have hn : A y x ≠ 0 := by simpa using hmem.2
      rcases hunit y hy x hmem.1 with h | h | h
      · simp [sq, h]; grind
      · exact False.elim (hn h)
      · simp [h]
    have hc := cauchy_list ns (fun x => A y x * f x)
    rw [← he, hsq] at hc
    have hn := normSq_nonneg ns f
    have hlen : (ns.length : Int) ≤ p := hrow y hy
    have hm := Int.mul_le_mul_of_nonneg_right hlen hn
    have hfilter : normSq ns f = ssum cols (fun x => if A y x != 0 then sq (f x) else 0) :=
      ssum_filter cols _ _
    rw [← hfilter]
    exact Int.le_trans hc hm
  unfold normSq
  calc
    ssum rows (fun y => sq (dot cols (A y) f)) ≤
        ssum rows (fun y => p * ssum cols (fun x => if A y x != 0 then sq (f x) else 0)) :=
      ssum_le _ _ _ hrowBound
    _ = p * ssum cols (fun x => ssum rows (fun y => if A y x != 0 then sq (f x) else 0)) := by
      rw [ssum_mul, ssum_swap]
    _ ≤ p * ssum cols (fun x => q * sq (f x)) := by
      apply Int.mul_le_mul_of_nonneg_left _ hp
      apply ssum_le
      intro x hx
      rw [ssum_filter_const]
      exact Int.mul_le_mul_of_nonneg_right (hcol x hx) (sq_nonneg _)
    _ = p*q*ssum cols (fun x => sq (f x)) := by rw [ssum_mul, Int.mul_assoc]


theorem nodup_map_inj (xs : List α) (g : α → β) (hn : xs.Nodup)
    (hi : ∀ x y, g x = g y → x = y) : (xs.map g).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨y, hy, he⟩ := List.mem_map.mp hm
    have h := hi y x he
    subst y
    exact hn.1 hy

theorem nodup_filter_of_nodup (xs : List α) (p : α → Bool) (hn : xs.Nodup) :
    (xs.filter p).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    cases h : p x
    · simpa [h] using ih hn.2
    · simp only [List.filter_cons, h, ite_true, List.nodup_cons]
      exact ⟨fun hm => hn.1 (List.mem_filter.mp hm).1, ih hn.2⟩

theorem countI_le_length (xs : List α) (p : α → Bool) :
    countI xs p ≤ (xs.length : Int) := by
  unfold countI
  have h := List.length_filter_le p xs
  omega

theorem countI_complement (xs : List α) (p : α → Bool) :
    countI xs p + countI xs (fun x => !p x) = (xs.length : Int) := by
  have hlen : ssum xs (fun _ => 1) = (xs.length : Int) := by simp [ssum_const]
  rw [countI_eq_sum, countI_eq_sum, ← ssum_add, ← hlen]
  apply ssum_congr
  intro x hx
  cases p x <;> decide

theorem countI_mono (xs : List α) (p q : α → Bool)
    (h : ∀ x ∈ xs, p x = true → q x = true) : countI xs p ≤ countI xs q := by
  rw [countI_eq_sum, countI_eq_sum]
  apply ssum_le
  intro x hx
  cases hp : p x
  · cases q x <;> decide
  · simp [h x hx hp]

theorem intersection_lower (xs : List α) (p q : α → Bool) :
    countI xs p + countI xs q - (xs.length : Int) ≤
      countI xs (fun x => p x && q x) := by
  have hlen : ssum xs (fun _ => 1) = (xs.length : Int) := by simp [ssum_const]
  rw [countI_eq_sum, countI_eq_sum, countI_eq_sum, ← hlen, ← ssum_add, ← ssum_sub]
  apply ssum_le
  intro x hx
  cases p x <;> cases q x <;> decide

theorem finRange_perm_of_inverse {r : Nat} (f g : Fin r → Fin r)
    (h₁ : ∀ i, g (f i) = i) (h₂ : ∀ i, f (g i) = i) :
    ((List.finRange r).map f).Perm (List.finRange r) := by
  have hi : ∀ i j, f i = f j → i = j := by
    intro i j h
    rw [← h₁ i, ← h₁ j, h]
  apply (List.perm_ext_iff_of_nodup
      (nodup_map_inj _ _ (List.nodup_finRange _) hi) (List.nodup_finRange _)).mpr
  intro i
  exact ⟨fun _ => List.mem_finRange i, fun _ => List.mem_map.mpr ⟨g i, List.mem_finRange _, h₂ i⟩⟩

theorem countI_finRange_permutation {r : Nat} (f g : Fin r → Fin r)
    (h₁ : ∀ i, g (f i) = i) (h₂ : ∀ i, f (g i) = i) (p : Fin r → Bool) :
    countI (List.finRange r) (fun i => p (f i)) = countI (List.finRange r) p := by
  rw [countI_eq_sum, countI_eq_sum, ← ssum_map (List.finRange r) f (fun x => if p x then 1 else 0)]
  exact ssum_perm (finRange_perm_of_inverse f g h₁ h₂) _

/-- Layer identity: exactly a thresholds i=0,...,r-1 satisfy i<a. -/
theorem threshold_count (r : Nat) (a : Int) (ha : 0 ≤ a) (har : a ≤ (r : Int)) :
    ssum (List.range r) (fun i => if (i : Int) < a then 1 else 0) = a := by
  induction r generalizing a with
  | zero =>
    have he : a = 0 := by omega
    subst a; rfl
  | succ r ih =>
    rw [List.range_succ, ssum_append]
    simp only [ssum_cons, ssum_nil, Int.add_zero]
    by_cases h : a ≤ (r : Int)
    · rw [ih a ha h]
      have hn : ¬ (r : Int) < a := by omega
      simp [hn]
    · have he : a = (r : Int) + 1 := by omega
      have hs : ssum (List.range r) (fun i => if (i : Int) < a then 1 else 0) =
          ssum (List.range r) (fun i => if (i : Int) < (r : Int) then 1 else 0) := by
        apply ssum_congr
        intro i hi
        have hi' := List.mem_range.mp hi
        have h1 : (i : Int) < a := by omega
        have h2 : (i : Int) < (r : Int) := by omega
        simp [h1,h2]
      rw [hs, ih (r : Int) (by omega) (by omega)]
      have hlt : (r : Int) < a := by omega
      rw [ite_eq_left hlt, he]

theorem exists_positive_sum (xs : List α) (f : α → Int)
    (h : 0 < ssum xs f) : ∃ x ∈ xs, 0 < f x := by
  classical
  by_cases hn : ∃ x ∈ xs, 0 < f x
  · exact hn
  exfalso
  have hle : ∀ x ∈ xs, f x ≤ 0 := by
    intro x hx
    by_cases hh : 0 < f x
    · exact False.elim (hn ⟨x, hx, hh⟩)
    · omega
  have he := ssum_le xs f (fun _ => 0) hle
  rw [ssum_zero] at he
  omega

/-- Majority counts produce one wide rectangular submatrix. Thresholds indexed
    by i=j-1; the excluded rows have count at most r-j. -/
theorem majority_threshold (xs : List α) (r : Nat) (a : α → Int)
    (ha : ∀ x ∈ xs, 0 ≤ a x ∧ a x ≤ (r : Int))
    (hmajor : (r : Int) * (xs.length : Int) < 2 * ssum xs a) :
    ∃ i ∈ List.range r,
      countI xs (fun x => decide ((i : Int) < a x)) >
      countI xs (fun x => decide ((i : Int) < (r : Int) - a x)) := by
  let F : Nat → Int := fun i => countI xs (fun x => decide ((i : Int) < a x))
  let E : Nat → Int := fun i => countI xs (fun x => decide ((i : Int) < (r : Int) - a x))
  have hf : ssum (List.range r) F = ssum xs a := by
    unfold F
    calc
      _ = ssum (List.range r) (fun i => ssum xs (fun x => if (i : Int) < a x then 1 else 0)) := by
        apply ssum_congr; intro i hi; simp [countI_eq_sum]
      _ = _ := by
        rw [ssum_swap]
        apply ssum_congr
        intro x hx
        exact threshold_count r _ (ha x hx).1 (ha x hx).2
  have he : ssum (List.range r) E = (r : Int) * (xs.length : Int) - ssum xs a := by
    unfold E
    calc
      _ = ssum (List.range r) (fun i => ssum xs (fun x => if (i : Int) < (r : Int) - a x then 1 else 0)) := by
        apply ssum_congr; intro i hi; simp [countI_eq_sum]
      _ = ssum xs (fun x => (r : Int) - a x) := by
        rw [ssum_swap]
        apply ssum_congr
        intro x hx
        have h := ha x hx
        exact threshold_count r _ (by omega) (by omega)
      _ = _ := by rw [ssum_sub, ssum_const, Int.mul_comm]
  have hd : 0 < ssum (List.range r) (fun i => F i - E i) := by
    rw [ssum_sub, hf, he]; omega
  obtain ⟨i, hi, hpos⟩ := exists_positive_sum _ _ hd
  exact ⟨i, hi, by change E i < F i; omega⟩

/-- Scalar degree budget: at least a-j+1 edges per retained neighbor. -/
theorem degree_budget (a j k c : Int) (hj : 1 ≤ j) (ha : j ≤ a)
    (hk : 0 ≤ k) (h : c*(a-j+1) ≤ a*k) : c ≤ j*k := by
  have hp : 0 < a-j+1 := by omega
  have hm := Int.mul_nonneg (show 0 ≤ j-1 by omega) (show 0 ≤ a-j by omega)
  have hh : a ≤ j*(a-j+1) := by grind
  have hh' := Int.mul_le_mul_of_nonneg_right hh hk
  apply Int.le_of_mul_le_mul_right _ hp
  calc
    c*(a-j+1) ≤ a*k := h
    _ ≤ j*(a-j+1)*k := hh'
    _ = j*k*(a-j+1) := by grind

/-- Arbitrary finite graph cover data. The matching inverse is required on
    each edge in both directions. The actual degree counts one neighbor per
    base neighbor and no spurious edges. -/
def fiberCount {r : Nat} (sel : α → Fin r → Bool) (x : α) : Int :=
  countI (List.finRange r) (sel x)

def selectedDegree {r : Nat} (xs : List α) (adj : α → α → Bool)
    (m : α → α → Fin r → Fin r) (sel : α → Fin r → Bool) (x : α) (i : Fin r) : Int :=
  countI xs (fun y => adj x y && sel y (m x y i))

def selectedEdges {r : Nat} (m : α → α → Fin r → Fin r)
    (sel : α → Fin r → Bool) (x y : α) : Int :=
  countI (List.finRange r) (fun i => sel x i && sel y (m x y i))

theorem matching_intersection {r : Nat} (m : α → α → Fin r → Fin r)
    (sel : α → Fin r → Bool) (x y : α)
    (h₁ : ∀ i, m y x (m x y i) = i) (h₂ : ∀ i, m x y (m y x i) = i) :
    fiberCount sel x + fiberCount sel y - (r : Int) ≤ selectedEdges m sel x y := by
  have h := intersection_lower (List.finRange r) (sel x) (fun i => sel y (m x y i))
  rw [countI_finRange_permutation (m x y) (m y x) h₁ h₂, List.length_finRange] at h
  exact h

/-- Sum of selected-selected matching edges over any retained neighbor subset
    is bounded by the selected fiber's degree budget. -/
theorem matching_degree_budget {r : Nat} (xs : List α) (adj : α → α → Bool)
    (m : α → α → Fin r → Fin r) (sel : α → Fin r → Bool)
    (x : α) (P : α → Bool) (k : Int)
    (hdeg : ∀ i, sel x i = true → selectedDegree xs adj m sel x i ≤ k) :
    ssum xs (fun y => if adj x y && P y then selectedEdges m sel x y else 0) ≤
      fiberCount sel x*k := by
  have he : ssum xs (fun y => if adj x y && P y then selectedEdges m sel x y else 0) =
      ssum (List.finRange r) (fun i => if sel x i then countI xs (fun y => (adj x y && P y) && sel y (m x y i)) else 0) := by
    calc
      _ = ssum xs (fun y => ssum (List.finRange r) (fun i => if (adj x y && P y) && (sel x i && sel y (m x y i)) then 1 else 0)) := by
        apply ssum_congr
        intro y hy
        cases h : adj x y && P y
        · simp [ssum_zero]
        · simp [selectedEdges, countI_eq_sum]
      _ = _ := by
        rw [ssum_swap]
        apply ssum_congr
        intro i hi
        cases h : sel x i
        · simp [ssum_zero]
        · simp [countI_eq_sum]
  rw [he, fiberCount, ← ssum_filter_const]
  apply ssum_le
  intro i hi
  cases h : sel x i
  · simp
  · simp only [ite_true]
    apply Int.le_trans (countI_mono xs (fun y => (adj x y && P y) && sel y (m x y i)) (fun y => adj x y && sel y (m x y i)) (by
      intro y hy htrue
      cases ha : adj x y <;> cases hp : P y <;> cases hs : sel y (m x y i) <;> simp_all))
    exact hdeg i h

/-- The selected support count after a threshold restriction has the claimed
    exact j*k upper bound. -/
theorem cover_threshold_degree {r : Nat} (xs : List α) (adj : α → α → Bool)
    (m : α → α → Fin r → Fin r) (sel : α → Fin r → Bool)
    (x : α) (P : α → Bool) (j k : Int)
    (hj : 1 ≤ j) (hk : 0 ≤ k) (hx : j ≤ fiberCount sel x)
    (hy : ∀ y ∈ xs, P y = true → (r : Int)-j+1 ≤ fiberCount sel y)
    (hinv : ∀ y ∈ xs, adj x y = true →
        (∀ i, m y x (m x y i) = i) ∧ (∀ i, m x y (m y x i) = i))
    (hdeg : ∀ i, sel x i = true → selectedDegree xs adj m sel x i ≤ k) :
    countI xs (fun y => adj x y && P y) ≤ j*k := by
  apply degree_budget (fiberCount sel x) j k _ hj hx hk
  calc
    countI xs (fun y => adj x y && P y) * (fiberCount sel x-j+1) =
        ssum xs (fun y => if adj x y && P y then fiberCount sel x-j+1 else 0) := by
      rw [ssum_filter_const]
    _ ≤ ssum xs (fun y => if adj x y && P y then selectedEdges m sel x y else 0) := by
      apply ssum_le
      intro y hym
      cases h : adj x y && P y
      · simp
      · simp only [ite_true]
        have hp : adj x y = true ∧ P y = true := by
          cases ha : adj x y <;> cases hp : P y <;> simp_all
        have hi := hinv y hym hp.1
        have hs := matching_intersection m sel x y hi.1 hi.2
        have hb := hy y hym hp.2
        omega
    _ ≤ fiberCount sel x*k := matching_degree_budget xs adj m sel x P k hdeg


theorem countI_filter (xs : List α) (p q : α → Bool) :
    countI (xs.filter p) q = countI xs (fun x => p x && q x) := by
  unfold countI
  rw [List.filter_filter]
  have h : (fun a => q a && p a) = (fun a => p a && q a) := by
    funext x
    exact Bool.and_comm _ _
  rw [h]

theorem dot_filter_support (xs : List α) (P : α → Bool) (row f : α → Int)
    (h : ∀ x ∈ xs, P x = false → f x = 0) :
    dot (xs.filter P) row f = dot xs row f := by
  unfold dot
  apply ssum_filter_support
  intro x hx hn
  simp [h x hx hn]

theorem norm_filter_support (xs : List α) (P : α → Bool) (f : α → Int)
    (h : ∀ x ∈ xs, P x = false → f x = 0) :
    normSq (xs.filter P) f = normSq xs f := by
  unfold normSq
  apply ssum_filter_support
  intro x hx hn
  simp [sq, h x hx hn]

/-- Main transfer theorem with finite literal vertices and actual cover
    bijections. The integer signed matrix is allowed an arbitrary all-vector
    squared-norm lower bound D. No spectral theorem or field axioms needed. -/
theorem cover_signed_matrix_transfer [DecidableEq α] {r : Nat}
    (xs : List α) (hn : xs.Nodup) (adj : α → α → Bool)
    (m : α → α → Fin r → Fin r) (sel : α → Fin r → Bool)
    (A : α → α → Int) (D k : Int)
    (hk : 0 ≤ k)
    (hsym : ∀ x y, adj x y = adj y x)
    (hinv : ∀ x ∈ xs, ∀ y ∈ xs, adj x y = true → ∀ i, m y x (m x y i) = i)
    (hunit : ∀ y ∈ xs, ∀ x ∈ xs, A y x = -1 ∨ A y x = 0 ∨ A y x = 1)
    (hsupport : ∀ y ∈ xs, ∀ x ∈ xs, A y x ≠ 0 → adj y x = true)
    (hlower : ∀ f : α → Int, D * normSq xs f ≤ normSq xs (fun y => dot xs (A y) f))
    (hmajor : (r : Int) * (xs.length : Int) < 2 * ssum xs (fiberCount sel))
    (hdeg : ∀ x ∈ xs, ∀ i, sel x i = true → selectedDegree xs adj m sel x i ≤ k) :
    ∃ j : Int, 1 ≤ j ∧ j ≤ (r : Int) ∧ D ≤ j*((r : Int)-j+1)*k*k := by
  have ha : ∀ x ∈ xs, 0 ≤ fiberCount sel x ∧ fiberCount sel x ≤ (r : Int) := by
    intro x hx
    refine ⟨countI_nonneg _ _, ?_⟩
    have hb := countI_le_length (List.finRange r) (sel x)
    rw [List.length_finRange] at hb
    exact hb
  obtain ⟨i, hi, hwide⟩ := majority_threshold xs r (fiberCount sel) ha hmajor
  let j : Int := (i : Int)+1
  have hij := List.mem_range.mp hi
  have hj : 1 ≤ j := by dsimp [j]; omega
  have hjr : j ≤ (r : Int) := by dsimp [j]; omega
  let P : α → Bool := fun x => decide ((i : Int) < fiberCount sel x)
  let Q : α → Bool := fun x => decide ((i : Int) < (r : Int) - fiberCount sel x)
  let R : α → Bool := fun x => !Q x
  let cols := xs.filter P
  let bad := xs.filter Q
  let rows := xs.filter R
  have hcols : cols.Nodup := nodup_filter_of_nodup _ _ hn
  have hsize : bad.length < cols.length := by
    change countI xs Q < countI xs P at hwide
    unfold countI at hwide
    change (xs.filter Q).length < (xs.filter P).length
    omega
  have hrw : (bad.map A).length < cols.length := by simp [hsize]
  obtain ⟨f, hf, hnonzero, hker⟩ := rectangular_integer_kernel (bad.map A) cols hcols hrw
  have hf0 : ∀ x ∈ xs, P x = false → f x = 0 := by
    intro x hx hn
    apply hf
    intro hm
    have hb := (List.mem_filter.mp hm).2
    simp_all
  have hnorm : normSq cols f = normSq xs f := norm_filter_support xs P f hf0
  have hdots : ∀ y, dot cols (A y) f = dot xs (A y) f :=
    fun y => dot_filter_support xs P (A y) f hf0
  have hz : ∀ y ∈ xs, R y = false → dot xs (A y) f = 0 := by
    intro y hy hn
    have hQ : Q y = true := by cases h : Q y <;> simp_all [R]
    have hm : y ∈ bad := List.mem_filter.mpr ⟨hy,hQ⟩
    rw [← hdots]
    exact hker (A y) (List.mem_map.mpr ⟨y, hm, rfl⟩)
  have hnormout : normSq rows (fun y => dot xs (A y) f) = normSq xs (fun y => dot xs (A y) f) :=
    norm_filter_support xs R _ hz
  have hrowcount : ∀ y ∈ rows, countI cols (fun x => A y x != 0) ≤ ((r : Int)-j+1)*k := by
    intro y hy
    have hym : y ∈ xs := (List.mem_filter.mp hy).1
    have hyt : (r : Int)-j+1 ≤ fiberCount sel y := by
      have hyR := (List.mem_filter.mp hy).2
      change (!decide ((i : Int) < (r : Int)-fiberCount sel y)) = true at hyR
      simp at hyR
      dsimp [j]; omega
    have hcount := cover_threshold_degree xs adj m sel y P ((r : Int)-j+1) k
      (by omega) hk hyt (by
        intro x hx hP
        change decide ((i : Int) < fiberCount sel x) = true at hP
        simp at hP
        dsimp [j]; omega) (by
        intro x hx hxy
        exact ⟨hinv y hym x hx hxy, hinv x hx y hym (by rwa [hsym])⟩) (hdeg y hym)
    rw [countI_filter]
    apply Int.le_trans (countI_mono xs _ (fun x => adj y x && P x) (by
      intro x hx hh
      have hp : P x = true ∧ A y x ≠ 0 := by simpa using hh
      simp [hp.1, hsupport y hym x hx hp.2])) hcount
  have hcolcount : ∀ x ∈ cols, countI rows (fun y => A y x != 0) ≤ j*k := by
    intro x hx
    have hxm : x ∈ xs := (List.mem_filter.mp hx).1
    have hxt : j ≤ fiberCount sel x := by
      have hxP := (List.mem_filter.mp hx).2
      change decide ((i : Int) < fiberCount sel x) = true at hxP
      simp at hxP
      dsimp [j]; omega
    have hcount := cover_threshold_degree xs adj m sel x R j k hj hk hxt (by
      intro y hy hR
      change (!decide ((i : Int) < (r : Int)-fiberCount sel y)) = true at hR
      simp at hR
      dsimp [j]; omega) (by
      intro y hy hxy
      exact ⟨hinv x hxm y hy hxy, hinv y hy x hxm (by rwa [hsym])⟩) (hdeg x hxm)
    rw [countI_filter]
    apply Int.le_trans (countI_mono xs _ (fun y => adj x y && R y) (by
      intro y hy hh
      have hp : R y = true ∧ A y x ≠ 0 := by simpa using hh
      simp [hp.1, hsym x y, hsupport y hy x hxm hp.2])) hcount
  have hb := rectangular_norm_bound rows cols A f (((r : Int)-j+1)*k) (j*k)
    (Int.mul_nonneg (by omega) hk) (Int.mul_nonneg (by omega) hk)
    (fun y hy x hx => hunit y (List.mem_filter.mp hy).1 x (List.mem_filter.mp hx).1)
    hrowcount hcolcount
  have he : normSq rows (fun y => dot cols (A y) f) = normSq rows (fun y => dot xs (A y) f) := by
    unfold normSq
    apply ssum_congr
    intro y hy
    change sq (dot cols (A y) f) = sq (dot xs (A y) f)
    rw [hdots]
  rw [he, hnormout, hnorm] at hb
  have hl := hlower f
  have hp := normSq_pos cols f hnonzero
  rw [hnorm] at hp
  have hc := Int.le_trans hl hb
  have hd := Int.le_of_mul_le_mul_right hc hp
  refine ⟨j,hj,hjr,?_⟩
  calc
    D ≤ ((r : Int)-j+1)*k*(j*k) := hd
    _ = j*((r : Int)-j+1)*k*k := by grind

/-- Maximal j(r-j+1) is bounded by the floor of (r+1)^2/4. -/
theorem floor_factor (r j : Int) : j*(r-j+1) ≤ (r+1)*(r+1)/4 := by
  have hs := sq_nonneg (2*j-(r+1))
  unfold sq at hs
  have h : j*(r-j+1)*4 ≤ (r+1)*(r+1) := by grind
  exact (Int.le_ediv_iff_mul_le (by decide : (0 : Int)<4)).mpr h


/-- Literal binary words of a specified length. -/
inductive Cube : Nat → Type where
  | nil : Cube 0
  | bit : Bool → Cube d → Cube (d+1)
deriving DecidableEq

def vertices : (d : Nat) → List (Cube d)
  | 0 => [Cube.nil]
  | d+1 => (vertices d).map (Cube.bit false) ++ (vertices d).map (Cube.bit true)

theorem vertices_nodup (d : Nat) : (vertices d).Nodup := by
  induction d with
  | zero => simp [vertices]
  | succ d ih =>
    rw [vertices, List.nodup_append]
    refine ⟨nodup_map_inj _ _ ih (by intro x y he; cases he; rfl),
      nodup_map_inj _ _ ih (by intro x y he; cases he; rfl), ?_⟩
    intro a ha b hb he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
    cases he

theorem vertices_all {d : Nat} (x : Cube d) : x ∈ vertices d := by
  induction x with
  | nil => simp [vertices]
  | bit b x ih =>
    cases b <;> simp [vertices, ih]

theorem vertices_length (d : Nat) : (vertices d).length = 2^d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [vertices, ih, Nat.pow_succ]; omega

/-- Exactly one coordinate differs (ordinary simple hypercube adjacency). -/
def cubeAdj : {d : Nat} → Cube d → Cube d → Bool
  | 0, _, _ => false
  | _+1, .bit b x, .bit c y => if b = c then cubeAdj x y else decide (x = y)

theorem cubeAdj_sym {d : Nat} (x y : Cube d) : cubeAdj x y = cubeAdj y x := by
  induction x with
  | nil => cases y; rfl
  | bit b x ih =>
    cases y with
    | bit c y => cases b <;> cases c <;> simp [cubeAdj, ih, eq_comm]

theorem cubeAdj_loopless {d : Nat} (x : Cube d) : cubeAdj x x = false := by
  induction x with
  | nil => rfl
  | bit b x ih => simp [cubeAdj, ih]

/-- Huang signed cube matrix: H_(d+1) = [[H_d,I],[I,-H_d]]. -/
def Huang : {d : Nat} → Cube d → Cube d → Int
  | 0, _, _ => 0
  | _+1, .bit b x, .bit c y =>
    if b = c then (if b then -Huang x y else Huang x y) else if x = y then 1 else 0

theorem Huang_sym {d : Nat} (x y : Cube d) : Huang x y = Huang y x := by
  induction x with
  | nil => cases y; rfl
  | bit b x ih =>
    cases y with
    | bit c y => cases b <;> cases c <;> simp [Huang, ih, eq_comm]

theorem Huang_unit {d : Nat} (x y : Cube d) :
    Huang x y = -1 ∨ Huang x y = 0 ∨ Huang x y = 1 := by
  induction x with
  | nil => cases y; simp [Huang]
  | bit b x ih =>
    cases y with
    | bit c y =>
      cases b <;> cases c
      · exact ih y
      · by_cases h : x = y <;> simp [Huang, h]
      · by_cases h : x = y <;> simp [Huang, h]
      · change -Huang x y = -1 ∨ -Huang x y = 0 ∨ -Huang x y = 1
        rcases ih y with h | h | h <;> simp [h]

theorem Huang_support {d : Nat} (x y : Cube d) (h : Huang x y ≠ 0) :
    cubeAdj x y = true := by
  induction x with
  | nil => cases y; exact False.elim (h rfl)
  | bit b x ih =>
    cases y with
    | bit c y =>
      cases b <;> cases c
      · exact ih y (by simpa [Huang] using h)
      · by_cases he : x = y
        · simp [cubeAdj, he]
        · exact False.elim (h (by simp [Huang, he]))
      · by_cases he : x = y
        · simp [cubeAdj, he]
        · exact False.elim (h (by simp [Huang, he]))
      · exact ih y (by simpa [Huang] using h)

theorem ssum_vertices_succ (d : Nat) (f : Cube (d+1) → Int) :
    ssum (vertices (d+1)) f =
      ssum (vertices d) (fun x => f (Cube.bit false x)) +
      ssum (vertices d) (fun x => f (Cube.bit true x)) := by
  simp only [vertices, ssum_append, ssum_map]

theorem ssum_delta [DecidableEq α] (xs : List α) (hn : xs.Nodup)
    (x : α) (f : α → Int) : ssum xs (fun y => if x = y then f y else 0) =
      if x ∈ xs then f x else 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [ssum_cons, ih hn.2]
    by_cases h : x = a
    · subst x; simp [hn.1]
    · simp [List.mem_cons, h]

def applyH {d : Nat} (f : Cube d → Int) (x : Cube d) : Int :=
    dot (vertices d) (Huang x) f

theorem applyH_add {d : Nat} (f g : Cube d → Int) (x : Cube d) :
    applyH (fun y => f y + g y) x = applyH f x + applyH g x := by
  unfold applyH dot
  rw [← ssum_add]
  apply ssum_congr
  intro y hy
  exact Int.mul_add _ _ _

theorem applyH_sub {d : Nat} (f g : Cube d → Int) (x : Cube d) :
    applyH (fun y => f y - g y) x = applyH f x - applyH g x := by
  unfold applyH dot
  rw [← ssum_sub]
  apply ssum_congr
  intro y hy
  change Huang x y * (f y-g y) = Huang x y*f y-Huang x y*g y
  grind

theorem applyH_false {d : Nat} (f : Cube (d+1) → Int) (x : Cube d) :
    applyH f (Cube.bit false x) =
      applyH (fun y => f (Cube.bit false y)) x + f (Cube.bit true x) := by
  unfold applyH dot
  rw [ssum_vertices_succ]
  simp only [Huang, ite_true, Bool.false_eq_true, ite_false]
  have he : ssum (vertices d) (fun y => (if x = y then 1 else 0)*f (Cube.bit true y)) =
      f (Cube.bit true x) := by
    calc
      _ = ssum (vertices d) (fun y => if x = y then f (Cube.bit true y) else 0) := by
        apply ssum_congr
        intro y hy
        by_cases h : x = y <;> simp [h]
      _ = _ := by rw [ssum_delta _ (vertices_nodup d), ite_eq_left (vertices_all x)]
  rw [he]

theorem applyH_true {d : Nat} (f : Cube (d+1) → Int) (x : Cube d) :
    applyH f (Cube.bit true x) =
      f (Cube.bit false x) - applyH (fun y => f (Cube.bit true y)) x := by
  unfold applyH dot
  rw [ssum_vertices_succ]
  simp only [Huang, ite_true, Bool.true_eq_false, ite_false]
  have he : ssum (vertices d) (fun y => (if x = y then 1 else 0)*f (Cube.bit false y)) =
      f (Cube.bit false x) := by
    calc
      _ = ssum (vertices d) (fun y => if x = y then f (Cube.bit false y) else 0) := by
        apply ssum_congr
        intro y hy
        by_cases h : x = y <;> simp [h]
      _ = _ := by rw [ssum_delta _ (vertices_nodup d), ite_eq_left (vertices_all x)]
  have hn : ssum (vertices d) (fun y => -Huang x y*f (Cube.bit true y)) =
      -ssum (vertices d) (fun y => Huang x y*f (Cube.bit true y)) := by
    rw [← ssum_neg]
    apply ssum_congr
    intro y hy
    grind
  rw [he, hn]
  omega

theorem applyH_square {d : Nat} (f : Cube d → Int) (x : Cube d) :
    applyH (applyH f) x = (d : Int)*f x := by
  induction d with
  | zero => cases x; simp [applyH, dot, vertices, Huang]
  | succ d ih =>
    cases x with
    | bit b x =>
      let f0 : Cube d → Int := fun y => f (Cube.bit false y)
      let f1 : Cube d → Int := fun y => f (Cube.bit true y)
      have hf0 : (fun y => applyH f (Cube.bit false y)) = fun y => applyH f0 y + f1 y := by
        funext y; exact applyH_false f y
      have hf1 : (fun y => applyH f (Cube.bit true y)) = fun y => f0 y - applyH f1 y := by
        funext y; exact applyH_true f y
      cases b
      · rw [applyH_false, hf0, applyH_add, applyH_true, ih f0 x]
        change (d : Int)*f0 x + applyH f1 x + (f0 x-applyH f1 x) = (d+1 : Nat)*f0 x
        grind
      · rw [applyH_true, hf1, applyH_sub, applyH_false, ih f1 x]
        change (applyH f0 x+f1 x) - (applyH f0 x-(d : Int)*f1 x) = (d+1 : Nat)*f1 x
        grind

/-- Exact squared norm identity for the literal signed cube matrix. -/
theorem Huang_norm {d : Nat} (f : Cube d → Int) :
    normSq (vertices d) (applyH f) = (d : Int)*normSq (vertices d) f := by
  have hsym (g h : Cube d → Int) :
      ssum (vertices d) (fun x => applyH g x * h x) =
      ssum (vertices d) (fun x => g x * applyH h x) := by
    unfold applyH dot
    calc
      _ = ssum (vertices d) (fun x => ssum (vertices d) (fun y => Huang x y*g y*h x)) := by
        apply ssum_congr
        intro x hx
        rw [ssum_mul_right]
      _ = ssum (vertices d) (fun y => ssum (vertices d) (fun x => g y*(Huang y x*h x))) := by
        rw [ssum_swap]
        apply ssum_congr
        intro y hy
        apply ssum_congr
        intro x hx
        rw [Huang_sym x y]
        grind
      _ = _ := by
        apply ssum_congr
        intro y hy
        rw [ssum_mul]
  unfold normSq sq
  rw [hsym f (applyH f)]
  calc
    _ = ssum (vertices d) (fun x => (d : Int)*(f x*f x)) := by
      apply ssum_congr
      intro x hx
      rw [applyH_square]
      grind
    _ = _ := ssum_mul _ _ _

/-- Universal lower bound for all literal r-sheeted hypercube covers. -/
theorem cube_cover_lower_bound {d r : Nat} (m : Cube d → Cube d → Fin r → Fin r)
    (sel : Cube d → Fin r → Bool) (k : Int) (hk : 0 ≤ k)
    (hinv : ∀ x y, cubeAdj x y = true → ∀ i, m y x (m x y i) = i)
    (hmajor : (r : Int)*(2^d : Nat) < 2*ssum (vertices d) (fiberCount sel))
    (hdeg : ∀ x i, sel x i = true → selectedDegree (vertices d) cubeAdj m sel x i ≤ k) :
    (d : Int) ≤ (((r : Int)+1)*((r : Int)+1)/4)*k*k := by
  have hm : (r : Int)*((vertices d).length : Int) < 2*ssum (vertices d) (fiberCount sel) := by
    rwa [vertices_length]
  obtain ⟨j,hj,hjr,hb⟩ := cover_signed_matrix_transfer (vertices d) (vertices_nodup d)
    cubeAdj m sel Huang (d : Int) k hk cubeAdj_sym
    (fun x hx y hy => hinv x y) (fun y hy x hx => Huang_unit y x)
    (fun y hy x hx => Huang_support y x) (fun f => by
      change (d : Int)*normSq (vertices d) f ≤ normSq (vertices d) (applyH f)
      rw [Huang_norm]; exact Int.le_refl _) hm (fun x hx i => hdeg x i)
  have hfactor := floor_factor (r : Int) j
  have hh := Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_right hfactor hk) hk
  exact Int.le_trans hb hh

end CoverTransfer41
