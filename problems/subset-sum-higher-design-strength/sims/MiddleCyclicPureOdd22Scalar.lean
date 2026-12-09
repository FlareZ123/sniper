import Std

-- Only scalar support; character and group arguments remain analytic.
theorem weightRatio (l : Nat) (hl : 9 ≤ l) :
    2 * (l + 2) * (l + 1) < 4 * l * (l - 2) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hl
  have he : 9 + d - 2 = 7 + d := by omega
  rw [he]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- Complement equation in a cyclic 2-primary component of size 4q.
theorem complementPrimary (q b : Nat) (hq : 0 < q) (hb : b < 4*q) :
    2*b % (4*q) = 2*q ↔ b = q ∨ b = 3*q := by
  constructor
  · intro hm
    have hd : 2*b / (4*q) < 2 := (Nat.div_lt_iff_lt_mul (by omega)).2 (by omega)
    have he := Nat.mod_add_div (2*b) (4*q)
    rw [hm] at he
    have hc := Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ hd)
    rcases hc with h0 | h1
    · rw [h0] at he; simp at he; omega
    · rw [h1] at he; simp at he; omega
  · rintro (rfl | rfl)
    · exact Nat.mod_eq_of_lt (by omega)
    · have he : 2*(3*q) = 2*q + (4*q)*1 := by omega
      rw [he, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def signedMoment (L : Nat) : Int :=
  ((List.range ((L+1)/2)).map fun j =>
    ((-1 : Int)^j) * (choose L j : Int) * ((L : Int)-2*(j : Int))^2).sum

theorem smallMoment : signedMoment 9 + 2*3^2*signedMoment 3 = 18 := by decide
theorem smallDominance : choose 12 6 * 6 > 15*14*8 := by decide

theorem finiteMomentIdentity : ∀ i : Fin 5,
    let L := 2*i.val+3
    let h := (L-1)/2
    ((L-2 : Nat) : Int)*signedMoment L = (-1 : Int)^(h+1)*(L : Int)*(choose (L-1) h : Int) := by
  -- A bounded arithmetic check, not the general identity.
  decide

#print axioms weightRatio
#print axioms complementPrimary
#print axioms smallMoment
#print axioms smallDominance
#print axioms finiteMomentIdentity
