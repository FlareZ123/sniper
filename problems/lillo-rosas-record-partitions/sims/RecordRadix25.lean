import Lean
namespace RecordRadix25

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n (k + 1) + choose n k

theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem choose_succ_succ (n k : Nat) :
    choose (n + 1) (k + 1) = choose n (k + 1) + choose n k := by
  rfl

theorem choose_mono (n k : Nat) : choose n k ≤ choose (n + 1) k := by
  cases k with
  | zero => rw [choose_zero, choose_zero]; exact Nat.le_refl 1
  | succ k => simp only [choose]; omega

theorem choose_mono_add (n x k : Nat) : choose n k ≤ choose (n + x) k := by
  induction x with
  | zero => simp
  | succ x ih =>
    have h := choose_mono (n + x) k
    exact Nat.le_trans ih (by simpa [Nat.add_assoc] using h)

theorem choose_add_lower (n x k : Nat) :
    choose (n + x) (k + 1) ≥ choose n (k + 1) + x * choose n k := by
  induction x with
  | zero => simp
  | succ x ih =>
    have hm := choose_mono_add n x k
    calc
      choose (n + (x + 1)) (k + 1) =
          choose (n + x) (k + 1) + choose (n + x) k := by
            rw [Nat.add_succ, choose_succ_succ]
      _ ≥ (choose n (k + 1) + x * choose n k) + choose n k :=
            Nat.add_le_add ih hm
      _ = choose n (k + 1) + (x + 1) * choose n k := by
            simp [Nat.succ_mul, Nat.add_assoc, Nat.add_comm]

def elementary : List Nat → Nat → Nat
  | [], 0 => 1
  | [], _ + 1 => 0
  | _ :: _, 0 => 1
  | a :: xs, k + 1 => elementary xs (k + 1) + a * elementary xs k

theorem elementary_le_choose (xs : List Nat) (k : Nat) :
    elementary xs k ≤ choose xs.sum k := by
  revert k
  induction xs with
  | nil => intro k; cases k <;> simp [elementary, choose]
  | cons a xs ih =>
    intro k
    cases k with
    | zero => simp [elementary, choose_zero]
    | succ k =>
      simp only [elementary, List.sum_cons]
      have h1 : elementary xs (k + 1) ≤ choose xs.sum (k + 1) := ih (k + 1)
      have h2 : elementary xs k ≤ choose xs.sum k := ih k
      rw [Nat.add_comm a xs.sum]
      have h := choose_add_lower xs.sum a k
      have h2' := Nat.mul_le_mul_left a h2
      omega

theorem choose_pos_of_le (n : Nat) : ∀ k, k ≤ n → 0 < choose n k := by
  induction n with
  | zero =>
    intro k hk
    have : k = 0 := by omega
    subst k
    simp [choose]
  | succ n ih =>
    intro k hk
    cases k with
    | zero => simp [choose]
    | succ k =>
      simp only [choose]
      by_cases hkn : k + 1 ≤ n
      · have hp := ih (k + 1) hkn
        omega
      · have hkEq : k = n := by omega
        subst k
        have hp := ih n (Nat.le_refl n)
        omega

theorem choose_strict_succ (n k : Nat) (hk : 0 < k) (hkn : k ≤ n) :
    choose n k < choose (n + 1) k := by
  cases k with
  | zero => omega
  | succ k =>
    rw [choose_succ_succ]
    have hp := choose_pos_of_le n k (by omega)
    omega

theorem elementary_lt_choose_succ (xs : List Nat) (k : Nat)
    (hk : 0 < k) (hkn : k ≤ xs.sum) :
    elementary xs k < choose (xs.sum + 1) k := by
  have h₁ := elementary_le_choose xs k
  have h₂ := choose_strict_succ xs.sum k hk hkn
  exact Nat.lt_of_le_of_lt h₁ h₂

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

theorem decode_elementary_digit (xs : List Nat) (k c : Nat)
    (hk : 0 < k) (hkn : k ≤ xs.sum) :
    (Int.ofNat (elementary xs k) -
      Int.ofNat (choose (xs.sum + 1) k) * Int.ofNat c) /
        Int.ofNat (choose (xs.sum + 1) k) = -Int.ofNat c ∧
    (Int.ofNat (elementary xs k) -
      Int.ofNat (choose (xs.sum + 1) k) * Int.ofNat c) %
        Int.ofNat (choose (xs.sum + 1) k) = Int.ofNat (elementary xs k) := by
  apply decode_signed_digit
  · exact choose_pos_of_le (xs.sum + 1) k (by omega)
  · exact elementary_lt_choose_succ xs k hk hkn

end RecordRadix25
