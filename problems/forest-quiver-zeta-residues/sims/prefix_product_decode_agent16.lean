import Lean

/-!
# Finite-precision uniqueness of 2-adic prefix products

A proper-prefix set S is encoded by the polynomial product
  ∏_{e ∈ S} (1 + T^e) ∈ F₂[T].
The bit at j in the Nat representation is the coefficient of T^j.
The theorem `encode_injective_below` proves that, for two strictly
increasing lists of positive exponents below n, equality of all coefficients
of degrees < n forces equality of the lists. This is the exact uniqueness
principle used when recovering a suffix's proper-prefix set from the normalized
2-adic unit modulo T^n in the mixed-mass-241 analysis.

This file formalizes the polynomial decoding lemma only. It does not formalize
the analytic candidate filter or the full forest-quiver residue theorem.
-/

namespace PrefixProductDecode16

def mulFactor (p e : Nat) : Nat := p ^^^ (p <<< e)
def encode : List Nat → Nat
  | [] => 1
  | e :: es => mulFactor (encode es) e

inductive Increasing : List Nat → Prop
  | nil : Increasing []
  | cons {e : Nat} {es : List Nat} :
      0 < e → (∀ s, s ∈ es → e < s) → Increasing es → Increasing (e :: es)

theorem factor_low_injective (e n p q : Nat) (he : 0 < e)
    (h : ∀ j, j < n → (mulFactor p e).testBit j = (mulFactor q e).testBit j) :
    ∀ j, j < n → p.testBit j = q.testBit j := by
  intro j hj
  exact Nat.strongRecOn j (fun j ih => fun hjn => by
    have hb :
        (p.testBit j ^^ (decide (j ≥ e) && p.testBit (j-e))) =
        (q.testBit j ^^ (decide (j ≥ e) && q.testBit (j-e))) := by
      simpa [mulFactor, Nat.testBit_xor, Nat.testBit_shiftLeft] using h j hjn
    by_cases hje : j < e
    · have hd : decide (j ≥ e) = false := by simp [Nat.not_le_of_gt hje]
      simpa [hd] using hb
    · have hle : e ≤ j := Nat.le_of_not_gt hje
      have hlt : j-e < j := by omega
      have hsub : j-e ≤ j := Nat.sub_le _ _
      have hjn' : j-e < n := Nat.lt_of_le_of_lt hsub hjn
      have hpv := ih (j-e) hlt hjn'
      have hd : decide (j ≥ e) = true := by simp [hle]
      have hprev : q.testBit (j-e) = p.testBit (j-e) := hpv.symm
      rw [hprev] at hb
      have hout : p.testBit j = q.testBit j := by
        cases hp : p.testBit (j-e) <;> simpa [hd, hp] using hb
      exact hout
  ) hj

theorem encode_bit_zero (xs : List Nat)
    (hpos : ∀ e, e ∈ xs → 0 < e) : (encode xs).testBit 0 = true := by
  induction xs with
  | nil => simp [encode, Nat.testBit_zero]
  | cons e es ih =>
    have he : 0 < e := hpos e (by simp)
    have htail : ∀ s, s ∈ es → 0 < s := by
      intro s hs
      exact hpos s (by simp [hs])
    simp only [encode, mulFactor, Nat.testBit_xor, Nat.testBit_shiftLeft]
    have hdec : decide (0 ≥ e) = false := by simp [Nat.not_le_of_gt he]
    simp [Nat.ne_of_gt he, ih htail]

theorem encode_bit_below (xs : List Nat) (j : Nat)
    (hj : 0 < j) (habove : ∀ e, e ∈ xs → j < e) :
    (encode xs).testBit j = false := by
  induction xs with
  | nil =>
    cases j with
    | zero => omega
    | succ j => simp [encode, Nat.testBit_succ]
  | cons e es ih =>
    have he : j < e := habove e (by simp)
    have htail : ∀ s, s ∈ es → j < s := by
      intro s hs
      exact habove s (by simp [hs])
    simp only [encode, mulFactor, Nat.testBit_xor, Nat.testBit_shiftLeft]
    have hdec : decide (j ≥ e) = false := by simp [Nat.not_le_of_gt he]
    simp [he, ih htail]

theorem encode_head_bit (e : Nat) (es : List Nat)
    (he : 0 < e) (habove : ∀ s, s ∈ es → e < s) :
    (encode (e :: es)).testBit e = true := by
  have hpos : ∀ s, s ∈ es → 0 < s := by
    intro s hs
    have hlt := habove s hs
    omega
  have h0 := encode_bit_zero es hpos
  have hbelow := encode_bit_below es e he habove
  simp only [encode, mulFactor, Nat.testBit_xor, Nat.testBit_shiftLeft]
  simp [h0, hbelow]

theorem one_bit_positive (e : Nat) (he : 0 < e) : (1 : Nat).testBit e = false := by
  cases e with
  | zero => omega
  | succ e => simp [Nat.testBit_succ]

/-- Equality of the products modulo T^n determines the sorted positive
    exponent set, provided every exponent is below n. -/
theorem encode_injective_below (n : Nat) :
    ∀ xs ys : List Nat, Increasing xs → Increasing ys →
      (∀ e, e ∈ xs → e < n) → (∀ e, e ∈ ys → e < n) →
      (∀ j, j < n → (encode xs).testBit j = (encode ys).testBit j) → xs = ys := by
  intro xs
  induction xs with
  | nil =>
    intro ys hx hy hxs hys hbits
    cases ys with
    | nil => rfl
    | cons b bs =>
      cases hy with
      | cons hbpos hbs hbsInc =>
        have hbn := hys b (by simp)
        have hleft := hbits b hbn
        have hright : (encode (b :: bs)).testBit b = true :=
          encode_head_bit b bs hbpos hbs
        have hzero : (encode ([] : List Nat)).testBit b = false :=
          one_bit_positive b hbpos
        rw [hzero, hright] at hleft
        cases hleft
  | cons a as ih =>
    intro ys hx hy hxs hys hbits
    cases hx with
    | cons hapos has hasInc =>
      cases ys with
      | nil =>
        have han := hxs a (by simp)
        have hleft := hbits a han
        have htrue : (encode (a :: as)).testBit a = true :=
          encode_head_bit a as hapos has
        have hfalse : (encode ([] : List Nat)).testBit a = false :=
          one_bit_positive a hapos
        rw [htrue, hfalse] at hleft
        cases hleft
      | cons b bs =>
        cases hy with
        | cons hbpos hbs hbsInc =>
          by_cases hab : a = b
          · subst b
            have htail : ∀ j, j < n → (encode as).testBit j = (encode bs).testBit j := by
              intro j hj
              exact factor_low_injective a n (encode as) (encode bs) hapos
                (by
                  intro k hk
                  simpa [encode, mulFactor] using hbits k hk)
                j hj
            have hEq := ih bs hasInc hbsInc
              (by intro e he; exact hxs e (by simp [he]))
              (by intro e he; exact hys e (by simp [he])) htail
            simp [hEq]
          · by_cases hablt : a < b
            · have hleft : (encode (a :: as)).testBit a = true :=
                encode_head_bit a as hapos has
              have hright : (encode (b :: bs)).testBit a = false :=
                encode_bit_below (b :: bs) a hapos (by
                  intro e he
                  simp only [List.mem_cons] at he
                  rcases he with hEq | he'
                  · subst e
                    exact hablt
                  · have hbe := hbs e he'
                    omega)
              have hbit := hbits a (hxs a (by simp))
              rw [hleft, hright] at hbit
              cases hbit
            · have hblt : b < a := by omega
              have hleft : (encode (a :: as)).testBit b = false :=
                encode_bit_below (a :: as) b hbpos (by
                  intro e he
                  simp only [List.mem_cons] at he
                  rcases he with hEq | he'
                  · subst e
                    exact hblt
                  · have hae := has e he'
                    omega)
              have hright : (encode (b :: bs)).testBit b = true :=
                encode_head_bit b bs hbpos hbs
              have hbit := hbits b (hys b (by simp))
              rw [hleft, hright] at hbit
              cases hbit

end PrefixProductDecode16

#print axioms PrefixProductDecode16.factor_low_injective
#print axioms PrefixProductDecode16.encode_injective_below
