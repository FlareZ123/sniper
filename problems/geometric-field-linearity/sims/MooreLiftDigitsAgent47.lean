import Std

namespace MooreLiftDigits
def value (q : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => a + q * value q as

theorem value_injective_fixed_length (q : Nat) (hq : 0 < q)
    (a b : List Nat) (hlen : a.length = b.length)
    (ha : ∀ x ∈ a, x < q) (hb : ∀ x ∈ b, x < q)
    (he : value q a = value q b) : a = b := by
  induction a generalizing b with
  | nil =>
    cases b with
    | nil => rfl
    | cons x xs => simp at hlen
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      have hx : x < q := ha x (by simp)
      have hy : y < q := hb y (by simp)
      have hm := congrArg (fun n => n % q) he
      simp [value, Nat.add_mod, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at hm
      have hxy : x = y := by simpa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] using hm
      subst y
      simp only [value, Nat.add_left_cancel_iff] at he
      have htail : value q xs = value q ys := Nat.eq_of_mul_eq_mul_left hq he
      have hl : xs.length = ys.length := by simpa using hlen
      have hh := ih ys hl (fun z hz => ha z (by simp [hz]))
        (fun z hz => hb z (by simp [hz])) htail
      simp [hh]

theorem two_digit_lift (q : Nat) (hq : 3 ≤ q) (a b : List Nat)
    (hlen : a.length = b.length)
    (ha : ∀ x ∈ a, x ≤ 2) (hb : ∀ x ∈ b, x ≤ 2)
    (he : value q a = value q b) : a = b := by
  apply value_injective_fixed_length q (by omega) a b hlen _ _ he
  · intro x hx
    have := ha x hx
    omega
  · intro x hx
    have := hb x hx
    omega

example : value 2 [2,0] = value 2 [0,1] := by decide

#print axioms two_digit_lift
end MooreLiftDigits
