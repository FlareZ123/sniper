import Std

namespace AUBlockInterpolation15

-- A base-q digit encoding, with the least significant digit first.
def encode (q : Nat) : List Nat -> Nat
  | [] => 0
  | x :: xs => x + q * encode q xs

theorem encode_lt_pow (q : Nat) (hq : 0 < q) (xs : List Nat)
    (h : ∀ a ∈ xs, a < q) : encode q xs < q ^ xs.length := by
  induction xs with
  | nil => simp [encode]
  | cons a xs ih =>
    have ha : a < q := h a (by simp)
    have hxs : ∀ b ∈ xs, b < q := by
      intro b hb
      exact h b (by simp [hb])
    have hr := ih hxs
    have hb : encode q xs + 1 ≤ q ^ xs.length := by omega
    have hm := Nat.mul_le_mul_left q hb
    simp only [encode, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (q ^ xs.length) q]
    rw [Nat.mul_add] at hm
    omega

theorem encode_injective (q : Nat) (hq : 0 < q) (xs ys : List Nat)
    (hlen : xs.length = ys.length)
    (hx : ∀ a ∈ xs, a < q) (hy : ∀ a ∈ ys, a < q)
    (he : encode q xs = encode q ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons b ys => simp at hlen
  | cons a xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons b ys =>
      have ha := hx a (by simp)
      have hb := hy b (by simp)
      have hh := congrArg (fun z : Nat => z % q) he
      simp only [encode, Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod] at hh
      rw [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at hh
      subst b
      have hm : q * encode q xs = q * encode q ys := by
        simp only [encode] at he
        omega
      have htail : encode q xs = encode q ys := Nat.eq_of_mul_eq_mul_left hq hm
      have hl : xs.length = ys.length := by simpa using hlen
      have hxx : ∀ c ∈ xs, c < q := by intro c hc; exact hx c (by simp [hc])
      have hyy : ∀ c ∈ ys, c < q := by intro c hc; exact hy c (by simp [hc])
      rw [ih ys hl hxx hyy htail]

-- The coefficient-count step used in the primitive cofactor argument.
theorem degree_saturation (n d r : Nat) (hspan : n ≤ r)
    (hcoeff : r ≤ d + 1) (hminor : d + 1 ≤ n) : d + 1 = n := by omega

-- The rank obstruction from a nonzero polynomial pencil in a proper primary field.
theorem proper_factor_small (d e : Nat) (hd : 2 ≤ d) (he : 2 ≤ e)
    (hn : 5 ≤ d * e) : d < d * e - 2 := by
  have h0 : d * 2 ≤ d * e := Nat.mul_le_mul_left d he
  have h1 : d * 2 = d + d := by omega
  rw [h1] at h0
  omega

#print axioms encode_lt_pow
#print axioms encode_injective
#print axioms degree_saturation
#print axioms proper_factor_small
end AUBlockInterpolation15
