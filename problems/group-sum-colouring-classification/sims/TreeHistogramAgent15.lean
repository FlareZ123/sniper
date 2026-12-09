import UniversalTreeAgent15

namespace TreeHistogramAgent15
open UniversalTreeAgent15 (eval eval_mod)

def nonneg (xs : List Int) : Prop := ∀ a ∈ xs, 0 ≤ a

def compatible : List Int → List Int → Prop
  | [], [] => True
  | a :: xs, b :: ys => (a = 1 → 0 < b) ∧ (b = 1 → 0 < a) ∧ compatible xs ys
  | _, _ => False

theorem nonneg_cons {a : Int} {xs : List Int} (h : nonneg (a :: xs)) :
    0 ≤ a ∧ nonneg xs := by
  constructor
  · exact h a (by simp)
  · intro b hb
    exact h b (by simp [hb])

theorem sum_nonneg (xs : List Int) (h : nonneg xs) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hp := nonneg_cons h
    have ht := ih hp.2
    simp only [List.sum_cons]
    omega

theorem eval_zero (B : Int) (xs : List Int) (h : nonneg xs) (hs : xs.sum ≤ 0) :
    eval B xs = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have hp := nonneg_cons h
    have ht := sum_nonneg xs hp.2
    simp only [List.sum_cons] at hs
    have ha : a = 0 := by omega
    have hs' : xs.sum ≤ 0 := by omega
    simp [eval, ha, ih hp.2 hs']

theorem compat_symm (xs ys : List Int) (h : compatible xs ys) : compatible ys xs := by
  induction xs generalizing ys with
  | nil =>
    cases ys <;> simp [compatible] at *
  | cons a xs ih =>
    cases ys with
    | nil => simp [compatible] at h
    | cons b ys =>
      have hc : (a = 1 → 0 < b) ∧ (b = 1 → 0 < a) ∧ compatible xs ys := h
      exact ⟨hc.2.1, hc.1, ih ys hc.2.2⟩

theorem no_singleton_against_zero (xs ys : List Int) (h : nonneg xs)
    (hs : xs.sum ≤ 0) (hc : compatible xs ys) : 1 ∉ ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys <;> simp [compatible] at *
  | cons a xs ih =>
    cases ys with
    | nil => simp
    | cons b ys =>
      have hp := nonneg_cons h
      have ht := sum_nonneg xs hp.2
      have hc' : (a = 1 → 0 < b) ∧ (b = 1 → 0 < a) ∧ compatible xs ys := hc
      simp only [List.sum_cons] at hs
      have ha : a = 0 := by omega
      have hs' : xs.sum ≤ 0 := by omega
      have hb : b ≠ 1 := by
        intro e
        have z := hc'.2.1 e
        omega
      have htail := ih ys hp.2 hs' hc'.2.2
      simp only [List.mem_cons, not_or]
      exact ⟨Ne.symm hb, htail⟩

theorem eval_one_has_one (B : Int) (hB : 2 ≤ B) (xs : List Int)
    (h : nonneg xs) (hs : xs.sum ≤ 1) (he : eval B xs = 1) : 1 ∈ xs := by
  cases xs with
  | nil => simp [eval] at he
  | cons a xs =>
    have hp := nonneg_cons h
    have ht := sum_nonneg xs hp.2
    simp only [List.sum_cons] at hs
    have ha : a < B := by omega
    have hm := congrArg (fun z : Int => z % B) he
    rw [eval_mod, Int.emod_eq_of_lt hp.1 ha,
        Int.emod_eq_of_lt (by omega : (0:Int) ≤ 1) (by omega : (1:Int) < B)] at hm
    simp [hm]

theorem neg_one_mod (B : Int) (hB : 2 ≤ B) : (-1 : Int) % B = B-1 := by
  have h := Int.add_emod_right (-1) B
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ (-1 : Int)+B) (by omega : (-1 : Int)+B < B)] at h
  omega

theorem eval_neg_one_has_one (B : Int) (hB : 2 ≤ B) (xs : List Int)
    (h : nonneg xs) (hs : xs.sum ≤ B) (he : eval B xs = -1) : 1 ∈ xs := by
  cases xs with
  | nil => simp [eval] at he
  | cons a xs =>
    have hp := nonneg_cons h
    have ht := sum_nonneg xs hp.2
    simp only [List.sum_cons] at hs
    have ha : a ≤ B := by omega
    have hm := congrArg (fun z : Int => z % B) he
    rw [eval_mod, neg_one_mod B hB] at hm
    have ha' : a < B := by
      by_cases e : a = B
      · rw [e, Int.emod_self] at hm
        omega
      · omega
    rw [Int.emod_eq_of_lt hp.1 ha'] at hm
    have hs' : xs.sum ≤ 1 := by omega
    have hm' : (-B) * eval B xs = (-B) * 1 := by
      change a + (-B) * eval B xs = -1 at he
      simp only [Int.mul_one]
      omega
    have he' := Int.eq_of_mul_eq_mul_left (by omega : -B ≠ 0) hm'
    exact List.mem_cons.mpr (Or.inr (eval_one_has_one B hB xs hp.2 hs' he'))

theorem equal_mod_cases (B a b : Int) (_hB : 2 ≤ B)
    (ha : 0 ≤ a) (ha' : a ≤ B) (hb : 0 ≤ b) (hb' : b ≤ B)
    (hm : a % B = b % B) : a = b ∨ (a = B ∧ b = 0) ∨ (a = 0 ∧ b = B) := by
  by_cases ea : a = B
  · by_cases eb : b = B
    · exact Or.inl (ea.trans eb.symm)
    · have hlt : b < B := by omega
      rw [ea, Int.emod_self, Int.emod_eq_of_lt hb hlt] at hm
      exact Or.inr (Or.inl ⟨ea, hm.symm⟩)
  · by_cases eb : b = B
    · have hlt : a < B := by omega
      rw [eb, Int.emod_self, Int.emod_eq_of_lt ha hlt] at hm
      exact Or.inr (Or.inr ⟨hm, eb⟩)
    · have hlt : a < B := by omega
      have hlt' : b < B := by omega
      rw [Int.emod_eq_of_lt ha hlt, Int.emod_eq_of_lt hb hlt'] at hm
      exact Or.inl hm

theorem exceptional_impossible (B : Int) (hB : 2 ≤ B) (xs ys : List Int)
    (hx : nonneg xs) (hy : nonneg ys) (hsx : xs.sum ≤ 0) (hsy : ys.sum ≤ B)
    (hc : compatible xs ys) (he : B + (-B) * eval B xs = (-B) * eval B ys) : False := by
  have hz := eval_zero B xs hx hsx
  have hm : (-B) * (-1) = (-B) * eval B ys := by
    rw [hz, Int.mul_zero, Int.add_zero] at he
    simpa using he
  have he' := (Int.eq_of_mul_eq_mul_left (by omega : -B ≠ 0) hm).symm
  exact no_singleton_against_zero xs ys hx hsx hc (eval_neg_one_has_one B hB ys hy hsy he')

-- If a singleton digit in either histogram forces positive support in the other,
-- the negative-base encoding is injective even when a digit may equal the base.
theorem histogram_injective (B : Int) (hB : 2 ≤ B) (xs ys : List Int)
    (hx : nonneg xs) (hy : nonneg ys) (hsx : xs.sum ≤ B) (hsy : ys.sum ≤ B)
    (hc : compatible xs ys) (he : eval B xs = eval B ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons b ys => simp [compatible] at hc
  | cons a xs ih =>
    cases ys with
    | nil => simp [compatible] at hc
    | cons b ys =>
      have hxp := nonneg_cons hx
      have hyp := nonneg_cons hy
      have hxt := sum_nonneg xs hxp.2
      have hyt := sum_nonneg ys hyp.2
      simp only [List.sum_cons] at hsx hsy
      have hc' : (a = 1 → 0 < b) ∧ (b = 1 → 0 < a) ∧ compatible xs ys := hc
      have hm := congrArg (fun z : Int => z % B) he
      rw [eval_mod, eval_mod] at hm
      have cases := equal_mod_cases B a b hB hxp.1 (by omega) hyp.1 (by omega) hm
      rcases cases with hab | h | h
      · have ht : (-B) * eval B xs = (-B) * eval B ys := by
          change a + (-B) * eval B xs = b + (-B) * eval B ys at he
          omega
        have ht' := Int.eq_of_mul_eq_mul_left (by omega : -B ≠ 0) ht
        have hr := ih ys hxp.2 hyp.2 (by omega) (by omega) hc'.2.2 ht'
        rw [hab, hr]
      · exfalso
        have hxz : xs.sum ≤ 0 := by omega
        have hyb : ys.sum ≤ B := by omega
        change a + (-B) * eval B xs = b + (-B) * eval B ys at he
        rw [h.1, h.2, Int.zero_add] at he
        exact exceptional_impossible B hB xs ys hxp.2 hyp.2 hxz hyb hc'.2.2 he
      · exfalso
        have hyz : ys.sum ≤ 0 := by omega
        have hxb : xs.sum ≤ B := by omega
        change a + (-B) * eval B xs = b + (-B) * eval B ys at he
        rw [h.1, h.2, Int.zero_add] at he
        exact exceptional_impossible B hB ys xs hyp.2 hxp.2 hyz hxb (compat_symm xs ys hc'.2.2) he.symm

#print axioms histogram_injective
#print axioms exceptional_impossible
#print axioms eval_neg_one_has_one

end TreeHistogramAgent15
