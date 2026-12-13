import Std

namespace TransferComplexity33

-- A binary assignment is encoded by the product of the moduli of false bits.
def encode : List (Nat × Bool) → Nat
  | [] => 1
  | (p,b) :: xs => if b then encode xs else p * encode xs

theorem coprime_encode (p : Nat) (xs : List (Nat × Bool))
    (h : ∀ x ∈ xs, p.Coprime x.1) : p.Coprime (encode xs) := by
  induction xs with
  | nil => simp [encode, Nat.Coprime]
  | cons x xs ih =>
    obtain ⟨q,b⟩ := x
    have hq : p.Coprime q := h (q,b) (by simp)
    have ht : p.Coprime (encode xs) := ih (fun x hx => h x (by simp [hx]))
    cases b with
    | false => simpa [encode] using Nat.Coprime.mul_right hq ht
    | true => simpa [encode] using ht

theorem dvd_encode_iff (xs : List (Nat × Bool))
    (hp : xs.Pairwise (fun x y => x.1.Coprime y.1))
    (x : Nat × Bool) (hx : x ∈ xs) (hgt : 1 < x.1) :
    x.1 ∣ encode xs ↔ x.2 = false := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    obtain ⟨q,c⟩ := y
    obtain ⟨hhead, htail⟩ := List.pairwise_cons.mp hp
    rw [List.mem_cons] at hx
    rcases hx with rfl | hx
    · have hcop : q.Coprime (encode ys) := coprime_encode q ys hhead
      cases c with
      | false => simp [encode, Nat.dvd_mul_right]
      | true =>
        simp [encode]
        intro hd
        have hd1 : q ∣ 1 := by
          have hh := Nat.Coprime.dvd_of_dvd_mul_left hcop
            (show q ∣ encode ys * 1 by simpa using hd)
          exact hh
        have hq1 := Nat.dvd_one.mp hd1
        simp at hgt
        omega
    · have hcop : x.1.Coprime q := (hhead x hx).symm
      have ht := ih htail hx
      cases c with
      | true => simpa [encode] using ht
      | false =>
        simp only [encode, Bool.false_eq_true, ite_false]
        constructor
        · intro hd
          exact ht.mp (hcop.dvd_of_dvd_mul_left hd)
        · intro hb
          exact Nat.dvd_trans (ht.mpr hb) (Nat.dvd_mul_left (encode ys) q)

theorem mod_encode_iff (xs : List (Nat × Bool))
    (hp : xs.Pairwise (fun x y => x.1.Coprime y.1))
    (x : Nat × Bool) (hx : x ∈ xs) (hgt : 1 < x.1) :
    encode xs % x.1 = 0 ↔ x.2 = false := by
  rw [← Nat.dvd_iff_mod_eq_zero]
  exact dvd_encode_iff xs hp x hx hgt

-- In the hard subclass, the second separator changes the value to one.
def kernel (f : Nat → Nat) (a z : Nat) : Nat := if z = 0 then f a else 1

-- The high-tail comparator may include additional support, but not remove it.
def envelope (n p : Nat) (f : Nat → Nat) : Prop :=
  ∀ a z A Z : Nat, (a = 0 ∨ A > 0) → (z = 0 ∨ Z > 0) →
    (A = 0 ∨ n ≤ A) → (Z = 0 ∨ n ≤ Z) →
    a % p = A % p → kernel f A Z ≤ kernel f a z

theorem envelope_iff (n p : Nat) (f : Nat → Nat) (hp : 0 < p)
    (hperiod : ∀ a A, a % p = A % p → f a = f A) :
    envelope n p f ↔ ∀ a, 1 ≤ f a := by
  constructor
  · intro h a
    have hmul : n + 1 ≤ p * (n + 1) := Nat.le_mul_of_pos_left _ hp
    have ha : a % p = (a + p * (n + 1)) % p :=
      (Nat.add_mul_mod_self_left a p (n + 1)).symm
    have H := h a 0 (a + p * (n + 1)) (n + 1)
      (Or.inr (by omega)) (Or.inl rfl) (Or.inr (by omega))
      (Or.inr (by omega)) ha
    simpa [kernel] using H
  · intro h a z A Z ha hz hA hZ hm
    by_cases hz0 : z = 0
    · by_cases hZ0 : Z = 0
      · simp [kernel, hz0, hZ0, hperiod a A hm]
      · simpa [kernel, hz0, hZ0] using h a
    · have hZ0 : Z ≠ 0 := by omega
      simp [kernel, hz0, hZ0]

-- If a natural-valued bad-clause count vanishes exactly for satisfaction,
-- surjectivity of the assignment coding reduces the envelope to UNSAT.
theorem envelope_iff_unsat {α : Type} (n p : Nat) (hp : 0 < p)
    (code : Nat → α) (surj : ∀ x, ∃ a, code a = x)
    (bad : α → Nat) (sat : α → Prop)
    (hbad : ∀ x, bad x = 0 ↔ sat x)
    (hperiod : ∀ a A, a % p = A % p → bad (code a) = bad (code A)) :
    envelope n p (fun a => bad (code a)) ↔ ∀ x, ¬ sat x := by
  rw [envelope_iff n p _ hp hperiod]
  constructor
  · intro h x hs
    obtain ⟨a, ha⟩ := surj x
    have hzero := (hbad x).mpr hs
    have hpos := h a
    rw [ha, hzero] at hpos
    omega
  · intro h a
    have hn : bad (code a) ≠ 0 := fun hzero => h (code a) ((hbad _).mp hzero)
    omega

-- Capped representatives used by the polynomial-bit certificate.
def cap (n p d : Nat) : Nat := if d < n then d else n + (d - n) % p

theorem cap_bound (n p d : Nat) (hp : 0 < p) : cap n p d < n + p := by
  unfold cap
  split
  · omega
  · have := Nat.mod_lt (d-n) hp
    omega

theorem cap_support (n p d : Nat) (hn : 0 < n) : cap n p d = 0 ↔ d = 0 := by
  unfold cap
  split <;> omega

end TransferComplexity33

#print axioms TransferComplexity33.coprime_encode
#print axioms TransferComplexity33.dvd_encode_iff
#print axioms TransferComplexity33.mod_encode_iff
#print axioms TransferComplexity33.envelope_iff
#print axioms TransferComplexity33.envelope_iff_unsat
#print axioms TransferComplexity33.cap_bound
#print axioms TransferComplexity33.cap_support
