import Std

namespace ExplicitDirections13

def encode (q : Nat) : List Nat → Nat
  | [] => 0
  | a::as => a+q*encode q as

theorem encode_mod (q a : Nat) (as : List Nat) (h : a<q) :
    encode q (a::as)%q=a := by
  simp [encode,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt h]

theorem encode_injective (q : Nat) (hq : 0<q) (xs ys : List Nat)
    (hl : xs.length=ys.length)
    (hx : ∀ a ∈ xs, a<q) (hy : ∀ a ∈ ys, a<q)
    (h : encode q xs=encode q ys) : xs=ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons a as ih =>
    cases ys with
    | nil => simp at hl
    | cons b bs =>
      have ha := hx a (by simp)
      have hb := hy b (by simp)
      have hm := congrArg (fun z : Nat => z%q) h
      rw [encode_mod q a as ha,encode_mod q b bs hb] at hm
      subst b
      have ht : q*encode q as=q*encode q bs := by simpa [encode] using h
      have he := Nat.eq_of_mul_eq_mul_left hq ht
      have hs := ih bs (by simpa using hl) (fun x hx' => hx x (by simp [hx']))
        (fun x hy' => hy x (by simp [hy'])) he
      simp [hs]

theorem encode_bound (q : Nat) (hq : 0<q) (xs : List Nat)
    (hx : ∀ a ∈ xs, a<q) : encode q xs < q^xs.length := by
  induction xs with
  | nil => simp [encode]
  | cons a as ih =>
    have ha := hx a (by simp)
    have ht := ih (fun x hx' => hx x (by simp [hx']))
    have ht' : encode q as+1 ≤ q^as.length := by omega
    have hmul := Nat.mul_le_mul_left q ht'
    rw [Nat.mul_add,Nat.mul_one] at hmul
    simp only [encode,List.length_cons,Nat.pow_succ]
    rw [Nat.mul_comm (q^as.length) q]
    omega

-- A monomial's exponent digits are bounded by its total degree.
theorem digit_bound_of_total (xs : List Nat) (D : Nat) (h : xs.sum≤D) :
    ∀ a ∈ xs, a<D+1 := by
  intro a ha
  induction xs with
  | nil => simp at ha
  | cons b bs ih =>
    simp at ha
    simp at h
    rcases ha with rfl|ha
    · omega
    · exact ih (by omega) ha

-- The chosen base dominates every lower integer coefficient contribution.
-- This is the denominator-cleared geometric-series inequality used in the
-- huge-integer specialization (H = determinant coefficient bound).
theorem integer_leading_dominates (H B N : Nat) (hB : B≥H+2) (hN : N>0) :
    H*(B^N-1) < (B-1)*B^N := by
  have hBp : 0<B := by omega
  have hp : 0<B^N := Nat.pow_pos hBp
  have hm := Nat.mul_lt_mul_of_pos_right (show H<B-1 by omega) hp
  have hle := Nat.mul_le_mul_left H (show B^N-1≤B^N by omega)
  omega

end ExplicitDirections13
#print axioms ExplicitDirections13.encode_mod
#print axioms ExplicitDirections13.encode_injective
#print axioms ExplicitDirections13.encode_bound
#print axioms ExplicitDirections13.digit_bound_of_total
#print axioms ExplicitDirections13.integer_leading_dominates
