import Lean
namespace RecordRadix25

/-- The signed Euclidean quotient/remainder step in the height-two
record-PGF decoder. The strict digit bound is the essential hypothesis. -/
theorem decode_signed_digit
    (B c E : Nat) (hB : 0 < B) (hE : E < B) :
    (Int.ofNat E - Int.ofNat B * Int.ofNat c) / Int.ofNat B = -Int.ofNat c ∧
    (Int.ofNat E - Int.ofNat B * Int.ofNat c) % Int.ofNat B = Int.ofNat E := by
  have hBpos : (0 : Int) < Int.ofNat B := Int.natCast_pos.mpr hB
  have hBz : (Int.ofNat B) ≠ 0 := by
    intro hz
    have : B = 0 := Int.ofNat_eq_zero.mp hz
    omega
  have hElt : Int.ofNat E < Int.ofNat B := Int.ofNat_lt.mpr hE
  have hEdiv : (Int.ofNat E) / (Int.ofNat B) = 0 :=
    Int.ediv_eq_zero_of_lt (Int.natCast_nonneg E) hElt
  have hEmod : (Int.ofNat E) % (Int.ofNat B) = Int.ofNat E :=
    Int.emod_eq_of_lt (Int.natCast_nonneg E) hElt
  have hmuldiv : (Int.ofNat B * Int.ofNat c) / (Int.ofNat B) = Int.ofNat c :=
    Int.mul_ediv_cancel_left _ hBz
  have hmulmod : (Int.ofNat B * Int.ofNat c) % (Int.ofNat B) = 0 :=
    Int.mul_emod_right (Int.ofNat B) (Int.ofNat c)
  have hnegdiv : (-(Int.ofNat B * Int.ofNat c)) / (Int.ofNat B) = -Int.ofNat c := by
    rw [Int.neg_ediv]
    rw [hmuldiv]
    simp
  have hnegmod : (-(Int.ofNat B * Int.ofNat c)) % (Int.ofNat B) = 0 := by
    rw [Int.neg_emod]
    simp
  have hrewrite : Int.ofNat E - Int.ofNat B * Int.ofNat c =
      (-(Int.ofNat B * Int.ofNat c)) + Int.ofNat E := by
    rw [Int.sub_eq_add_neg, Int.add_comm]
  constructor
  · rw [hrewrite, Int.add_ediv hBz, hnegdiv, hEdiv, hnegmod, hEmod]
    simp [Nat.not_le.mpr hE]
  · rw [hrewrite, Int.add_emod, hnegmod]
    simp only [Int.zero_add, hEmod]

/-- The quotient and remainder uniquely recover the multiplicity and digit. -/
theorem decode_signed_digit_injective
    (B c₁ c₂ E₁ E₂ : Nat) (hB : 0 < B)
    (hE₁ : E₁ < B) (hE₂ : E₂ < B)
    (hq : (Int.ofNat E₁ - Int.ofNat B * Int.ofNat c₁) / Int.ofNat B =
          (Int.ofNat E₂ - Int.ofNat B * Int.ofNat c₂) / Int.ofNat B)
    (hr : (Int.ofNat E₁ - Int.ofNat B * Int.ofNat c₁) % Int.ofNat B =
          (Int.ofNat E₂ - Int.ofNat B * Int.ofNat c₂) % Int.ofNat B) :
    c₁ = c₂ ∧ E₁ = E₂ := by
  have a := decode_signed_digit B c₁ E₁ hB hE₁
  have b := decode_signed_digit B c₂ E₂ hB hE₂
  rw [a.1, b.1] at hq
  rw [a.2, b.2] at hr
  constructor
  · have hc : Int.ofNat c₁ = Int.ofNat c₂ := Int.neg_inj.mp hq
    exact Int.ofNat_inj.mp hc
  · exact Int.ofNat_inj.mp hr

end RecordRadix25
