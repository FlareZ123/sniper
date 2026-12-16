import Init

/-
A product word evaluated at t = -K has factors x_i - K, all nonpositive
when every shift x_i is at most K.  derivZ is the product-rule derivative
at that evaluation point.  oddLen records the parity of the number of
factors.
-/

def prodZ : List Int → Int
| [] => 1
| x :: xs => x * prodZ xs

def derivZ : List Int → Int
| [] => 0
| x :: xs => prodZ xs + x * derivZ xs

def oddLen : List Int → Bool
| [] => false
| _ :: xs => ! oddLen xs

theorem product_derivative_sign (xs : List Int)
    (hn : ∀ x, x ∈ xs → x ≤ 0) :
    (oddLen xs = false → 0 ≤ prodZ xs) ∧
    (oddLen xs = true → prodZ xs ≤ 0) ∧
    (oddLen xs = false → derivZ xs ≤ 0) ∧
    (oddLen xs = true → 0 ≤ derivZ xs) := by
  induction xs with
  | nil =>
      simp [oddLen, prodZ, derivZ]
  | cons x xs ih =>
      have hx : x ≤ 0 := hn x (by simp)
      have htail : ∀ y, y ∈ xs → y ≤ 0 := by
        intro y hy
        exact hn y (by simp [hy])
      have h := ih htail
      cases hp : oddLen xs with
      | false =>
          refine ⟨?_, ?_, ?_, ?_⟩
          · intro hc
            simp [oddLen, hp] at hc
          · intro _
            exact Int.mul_nonpos_of_nonpos_of_nonneg hx (h.1 hp)
          · intro hc
            simp [oddLen, hp] at hc
          · intro _
            have hprod : 0 ≤ prodZ xs := h.1 hp
            have hderiv : derivZ xs ≤ 0 := h.2.2.1 hp
            have hmul : 0 ≤ x * derivZ xs :=
              Int.mul_nonneg_of_nonpos_of_nonpos hx hderiv
            have : 0 ≤ prodZ xs + x * derivZ xs :=
              Int.add_nonneg hprod hmul
            simpa [derivZ] using this
      | true =>
          refine ⟨?_, ?_, ?_, ?_⟩
          · intro _
            have hprod : prodZ xs ≤ 0 := h.2.1 hp
            exact Int.mul_nonneg_of_nonpos_of_nonpos hx hprod
          · intro hc
            simp [oddLen, hp] at hc
          · intro _
            have hprod : prodZ xs ≤ 0 := h.2.1 hp
            have hderiv : 0 ≤ derivZ xs := h.2.2.2 hp
            have hmul : x * derivZ xs ≤ 0 :=
              Int.mul_nonpos_of_nonpos_of_nonneg hx hderiv
            exact Int.add_nonpos hprod hmul
          · intro hc
            simp [oddLen, hp]

def weightedDerivative : List (Int × List Int) → Int
| [] => 0
| (c, xs) :: ts => c * derivZ xs + weightedDerivative ts

theorem weighted_derivative_nonpos (terms : List (Int × List Int))
    (hc : ∀ c xs, (c, xs) ∈ terms → 0 ≤ c)
    (he : ∀ c xs, (c, xs) ∈ terms → oddLen xs = false)
    (hf : ∀ c xs, (c, xs) ∈ terms → ∀ x, x ∈ xs → x ≤ 0) :
    weightedDerivative terms ≤ 0 := by
  induction terms with
  | nil => simp [weightedDerivative]
  | cons p ps ih =>
      cases p with
      | mk c xs =>
          have hmem : (c, xs) ∈ (c, xs) :: ps := by simp
          have hcoeff : 0 ≤ c := hc c xs hmem
          have hpar : oddLen xs = false := he c xs hmem
          have hfac : ∀ x, x ∈ xs → x ≤ 0 := hf c xs hmem
          have hderiv : derivZ xs ≤ 0 :=
            (product_derivative_sign xs hfac).2.2.1 hpar
          have hterm : c * derivZ xs ≤ 0 :=
            Int.mul_nonpos_of_nonneg_of_nonpos hcoeff hderiv
          have hct : ∀ a ys, (a, ys) ∈ ps → 0 ≤ a := by
            intro a ys hm
            exact hc a ys (by simp [hm])
          have het : ∀ a ys, (a, ys) ∈ ps → oddLen ys = false := by
            intro a ys hm
            exact he a ys (by simp [hm])
          have hft : ∀ a ys, (a, ys) ∈ ps → ∀ x, x ∈ ys → x ≤ 0 := by
            intro a ys hm x hx
            exact hf a ys (by simp [hm]) x hx
          have htail : weightedDerivative ps ≤ 0 := ih hct het hft
          exact Int.add_nonpos hterm htail

theorem oddLen_false_iff (xs : List Int) :
    oddLen xs = false ↔ xs.length % 2 = 0 := by
  induction xs with
  | nil => simp [oddLen]
  | cons x xs ih =>
      have hmod := Nat.mod_two_eq_zero_or_one xs.length
      rcases hmod with h0 | h1
      · have hb : oddLen xs = false := ih.mpr h0
        simp [oddLen, hb, Nat.add_mod, h0]
      · have hb : oddLen xs = true := by
          cases b : oddLen xs with
          | false =>
              have hz : xs.length % 2 = 0 := ih.mp b
              simp [h1] at hz
          | true => rfl
        simp [oddLen, hb, Nat.add_mod, h1]

def shiftFactors (K : Nat) (xs : List Nat) : List Int :=
  xs.map (fun a => (Int.ofNat a - Int.ofNat K))

def shiftTerms (K : Nat) : List (Nat × List Nat) → List (Int × List Int)
| [] => []
| (c, xs) :: ts => (Int.ofNat c, shiftFactors K xs) :: shiftTerms K ts

theorem even_shift_rep_derivative_nonpos (K N : Nat)
    (terms : List (Nat × List Nat))
    (hN : N % 2 = 0)
    (hlen : ∀ c xs, (c, xs) ∈ terms → xs.length = N)
    (hc : ∀ c xs, (c, xs) ∈ terms → 0 ≤ (Int.ofNat c))
    (hs : ∀ c xs, (c, xs) ∈ terms → ∀ a, a ∈ xs → a ≤ K) :
    weightedDerivative (shiftTerms K terms) ≤ 0 := by
  induction terms with
  | nil => simp [shiftTerms, weightedDerivative]
  | cons p ts ih =>
      cases p with
      | mk c xs =>
          have hmem : (c, xs) ∈ (c, xs) :: ts := by simp
          have hlenHead : xs.length = N := hlen c xs hmem
          have hcHead : 0 ≤ (Int.ofNat c) := hc c xs hmem
          have hsHead : ∀ a, a ∈ xs → a ≤ K := hs c xs hmem
          have hpar : oddLen (shiftFactors K xs) = false := by
            rw [oddLen_false_iff]
            simp [shiftFactors, hlenHead, hN]
          have hfac : ∀ x, x ∈ shiftFactors K xs → x ≤ 0 := by
            intro x hx
            simp [shiftFactors] at hx
            rcases hx with ⟨a, ha, rfl⟩
            exact Int.sub_nonpos_of_le (Int.ofNat_le.mpr (hsHead a ha))
          have hword : derivZ (shiftFactors K xs) ≤ 0 :=
            (product_derivative_sign (shiftFactors K xs) hfac).2.2.1 hpar
          have hterm : (Int.ofNat c) * derivZ (shiftFactors K xs) ≤ 0 :=
            Int.mul_nonpos_of_nonneg_of_nonpos hcHead hword
          have hlenTail : ∀ a ys, (a, ys) ∈ ts → ys.length = N := by
            intro a ys hm
            exact hlen a ys (by simp [hm])
          have hcTail : ∀ a ys, (a, ys) ∈ ts → 0 ≤ (Int.ofNat a) := by
            intro a ys hm
            exact hc a ys (by simp [hm])
          have hsTail : ∀ a ys, (a, ys) ∈ ts → ∀ b, b ∈ ys → b ≤ K := by
            intro a ys hm b hb
            exact hs a ys (by simp [hm]) b hb
          have htail : weightedDerivative (shiftTerms K ts) ≤ 0 :=
            ih hlenTail hcTail hsTail
          simp [shiftTerms, weightedDerivative]
          exact Int.add_nonpos hterm htail
