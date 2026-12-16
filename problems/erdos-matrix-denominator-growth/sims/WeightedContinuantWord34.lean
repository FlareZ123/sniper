import Std

/-!
Arbitrary-length weighted continuant pair injectivity for a fixed coefficient
sequence.  Digits are at least 10 and weights lie between 1 and 4.
The forward append theorem is the literal recurrence, starting at (P0,P-1)=(1,0).
No coprimality assertion is made.
-/

namespace WeightedContinuantWord34

def pair : List (Nat × Nat) → Int × Int
  | [] => (1,0)
  | (w,b)::xs => let p := pair xs; ((w:Int)*p.1-(b:Int)*p.2,p.1)

def valid (xs : List (Nat × Nat)) : Prop :=
  ∀ x ∈ xs, 10 ≤ x.1 ∧ 1 ≤ x.2 ∧ x.2 ≤ 4

theorem pair_growth (xs : List (Nat × Nat)) (hv : valid xs) :
    0 ≤ (pair xs).2 ∧ 4*(pair xs).2 < (pair xs).1 := by
  induction xs with
  | nil => simp [pair]
  | cons x xs ih =>
      obtain ⟨w,b⟩ := x
      have hx := hv (w,b) (by simp)
      have ht : valid xs := by
        intro x h
        exact hv x (by simp [h])
      have hp := ih ht
      have hp0 : 0 ≤ (pair xs).1 := by omega
      have hwp := Int.mul_le_mul_of_nonneg_right (show (10:Int) ≤ w by omega) hp0
      have hbq := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ 4 by omega) hp.1
      simp only [pair]
      constructor <;> grind

private theorem digit_unique (w z p q r : Int)
    (hp : 0 < p) (hq : 0 ≤ q) (hqp : q < p)
    (hr : 0 ≤ r) (hrp : r < p)
    (h : w*p-q = z*p-r) : w=z := by
  by_cases hwz : w ≤ z
  · by_cases he : w=z
    · exact he
    · have hstep : w+1 ≤ z := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hstep (Int.le_of_lt hp)
      grind
  · have hstep : z+1 ≤ w := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hstep (Int.le_of_lt hp)
    grind

theorem pair_injective_fixed_weights (xs ys : List (Nat × Nat))
    (hx : valid xs) (hy : valid ys)
    (hb : xs.map Prod.snd = ys.map Prod.snd)
    (he : pair xs = pair ys) : xs=ys := by
  induction xs generalizing ys with
  | nil =>
      cases ys with
      | nil => rfl
      | cons y ys => simp at hb
  | cons x xs ih =>
      obtain ⟨w,b⟩ := x
      cases ys with
      | nil => simp at hb
      | cons y ys =>
          obtain ⟨z,c⟩ := y
          have hbc : b=c := (List.cons.inj hb).1
          have hbt : xs.map Prod.snd = ys.map Prod.snd := (List.cons.inj hb).2
          subst c
          have hw := hx (w,b) (by simp)
          have hz := hy (z,b) (by simp)
          have hxt : valid xs := by
            intro x h
            exact hx x (by simp [h])
          have hyt : valid ys := by
            intro y h
            exact hy y (by simp [h])
          have hp := pair_growth xs hxt
          have hq := pair_growth ys hyt
          have hfirst := congrArg Prod.fst he
          have hsecond := congrArg Prod.snd he
          simp only [pair] at hfirst hsecond
          have hremx0 : 0 ≤ (b:Int)*(pair xs).2 := Int.mul_nonneg (by omega) hp.1
          have hremy0 : 0 ≤ (b:Int)*(pair ys).2 := Int.mul_nonneg (by omega) hq.1
          have hremx := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ 4 by omega) hp.1
          have hremy := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ 4 by omega) hq.1
          have hwz : (w:Int)=(z:Int) := by
            apply digit_unique (w:Int) (z:Int) (pair xs).1
              ((b:Int)*(pair xs).2) ((b:Int)*(pair ys).2)
            · omega
            · exact hremx0
            · omega
            · exact hremy0
            · omega
            · grind
          have hwzNat : w=z := by omega
          have hmul : (b:Int)*(pair xs).2 = (b:Int)*(pair ys).2 := by grind
          have hprev : (pair xs).2 = (pair ys).2 :=
            Int.eq_of_mul_eq_mul_left (by omega : (b:Int) ≠ 0) hmul
          have htail : pair xs=pair ys := Prod.ext hsecond hprev
          have hxy := ih ys hxt hyt hbt htail
          simp [hwzNat,hxy]

def wordPair (xs : List (Nat × Nat)) : Int × Int := pair xs.reverse

theorem wordPair_empty : wordPair [] = (1,0) := rfl

theorem wordPair_append (xs : List (Nat × Nat)) (w b : Nat) :
    wordPair (xs++[(w,b)]) =
      ((w:Int)*(wordPair xs).1-(b:Int)*(wordPair xs).2,(wordPair xs).1) := by
  simp [wordPair,List.reverse_append,pair]

theorem wordPair_growth (xs : List (Nat × Nat)) (hx : valid xs) :
    0 ≤ (wordPair xs).2 ∧ 4*(wordPair xs).2 < (wordPair xs).1 := by
  apply pair_growth
  intro x h
  exact hx x (by simpa using h)

theorem wordPair_injective_fixed_weights (xs ys : List (Nat × Nat))
    (hx : valid xs) (hy : valid ys)
    (hb : xs.map Prod.snd = ys.map Prod.snd)
    (he : wordPair xs = wordPair ys) : xs=ys := by
  have hxr : valid xs.reverse := by
    intro x h
    exact hx x (by simpa using h)
  have hyr : valid ys.reverse := by
    intro y h
    exact hy y (by simpa using h)
  have hbr : xs.reverse.map Prod.snd = ys.reverse.map Prod.snd := by
    simpa using congrArg List.reverse hb
  have hr := pair_injective_fixed_weights xs.reverse ys.reverse hxr hyr hbr he
  have hrr := congrArg List.reverse hr
  simpa using hrr

/-- Separate fixed coefficients and ordinary digit words.  Equal lengths are
explicit in forward append, full-word growth, and injectivity. -/
def terminalPair (coeffs digits : List Nat) : Int × Int :=
  wordPair (List.zip digits coeffs)

theorem terminalPair_empty : terminalPair [] [] = (1,0) := rfl

theorem terminalPair_singleton (b w : Nat) : terminalPair [b] [w] = ((w:Int),1) := by
  simp [terminalPair,wordPair,pair]

theorem terminalPair_append (coeffs digits : List Nat) (hlen : digits.length=coeffs.length)
    (b w : Nat) :
    terminalPair (coeffs++[b]) (digits++[w]) =
      ((w:Int)*(terminalPair coeffs digits).1-(b:Int)*(terminalPair coeffs digits).2,
        (terminalPair coeffs digits).1) := by
  unfold terminalPair
  rw [List.zip_append hlen]
  exact wordPair_append _ w b

theorem zip_valid (coeffs digits : List Nat)
    (hb : ∀ b ∈ coeffs, 1 ≤ b ∧ b ≤ 4)
    (hw : ∀ w ∈ digits, 10 ≤ w) : valid (List.zip digits coeffs) := by
  intro x hx
  obtain ⟨w,b⟩ := x
  have hmem := List.of_mem_zip hx
  exact ⟨hw w hmem.1,(hb b hmem.2).1,(hb b hmem.2).2⟩

theorem terminalPair_growth (coeffs digits : List Nat)
    (_hlen : digits.length=coeffs.length)
    (hb : ∀ b ∈ coeffs, 1 ≤ b ∧ b ≤ 4)
    (hw : ∀ w ∈ digits, 10 ≤ w) :
    0 ≤ (terminalPair coeffs digits).2 ∧
      4*(terminalPair coeffs digits).2 < (terminalPair coeffs digits).1 :=
  wordPair_growth _ (zip_valid coeffs digits hb hw)

/-- Arbitrary equal-length words with the same fixed coefficient sequence are
determined by their terminal pair.  This is the counting injection needed for
the three-copy weighted continuants. -/
theorem terminalPair_injective (coeffs xs ys : List Nat)
    (hxlen : xs.length=coeffs.length) (hylen : ys.length=coeffs.length)
    (hb : ∀ b ∈ coeffs, 1 ≤ b ∧ b ≤ 4)
    (hx : ∀ w ∈ xs, 10 ≤ w) (hy : ∀ w ∈ ys, 10 ≤ w)
    (he : terminalPair coeffs xs = terminalPair coeffs ys) : xs=ys := by
  have hmaps : (List.zip xs coeffs).map Prod.snd = (List.zip ys coeffs).map Prod.snd := by
    rw [List.map_snd_zip (by omega),List.map_snd_zip (by omega)]
  have hz := wordPair_injective_fixed_weights _ _ (zip_valid coeffs xs hb hx)
    (zip_valid coeffs ys hb hy) hmaps he
  have hf := congrArg (List.map Prod.fst) hz
  simpa only [List.map_fst_zip (by omega : xs.length ≤ coeffs.length),
    List.map_fst_zip (by omega : ys.length ≤ coeffs.length)] using hf

end WeightedContinuantWord34

#print axioms WeightedContinuantWord34.pair_growth
#print axioms WeightedContinuantWord34.terminalPair_append
#print axioms WeightedContinuantWord34.terminalPair_singleton
#print axioms WeightedContinuantWord34.terminalPair_growth
#print axioms WeightedContinuantWord34.terminalPair_injective
#check WeightedContinuantWord34.terminalPair_injective
