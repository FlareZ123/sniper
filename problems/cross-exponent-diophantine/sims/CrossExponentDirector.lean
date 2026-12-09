import Std

namespace CrossExponentDirector

/-- The gap to a smaller natural nth power contains at least the largest
    base to the (n-1)th power. This does not use primality or coprimality. -/
theorem power_gap (A B n : Nat) (h : B < A) :
    B ^ (n + 1) + A ^ n <= A ^ (n + 1) := by
  rw [Nat.pow_succ B, Nat.pow_succ A]
  calc
    B ^ n * B + A ^ n <= A ^ n * B + A ^ n :=
      Nat.add_le_add_right (Nat.mul_le_mul_right B (Nat.pow_le_pow_left (Nat.le_of_lt h) n)) _
    _ = A ^ n * (B + 1) := by rw [Nat.mul_add, Nat.mul_one]
    _ <= A ^ n * A := Nat.mul_le_mul_left _ (by omega)

theorem power_gap_pos (A B n : Nat) (hn : 0 < n) (h : B < A) :
    B ^ n + A ^ (n - 1) <= A ^ n := by
  have hh : n - 1 + 1 = n := by omega
  simpa only [hh] using power_gap A B (n - 1) h

/-- A monotone positive exponent function allows a solution only on a plateau.
    No number-theoretic theorem is assumed. -/
theorem monotone_plateau
    (f : Nat -> Nat) (hmono : forall i j, i <= j -> f i <= f j)
    (hpos : forall i, 0 < i -> 0 < f i)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (eq : a ^ (f a * f b) + b ^ (f b * f c) = c ^ (f a * f c)) :
    a < c ∧ b < c ∧ f a = f b ∧ f b = f c := by
  let u := f a
  let v := f b
  let w := f c
  change a ^ (u*v) + b ^ (v*w) = c ^ (u*w) at eq
  have hu : 0 < u := hpos a ha
  have hv : 0 < v := hpos b hb
  have hw : 0 < w := hpos c hc
  have hleft : a ^ (u*v) < c ^ (u*w) := by
    have h : 0 < b ^ (v*w) := Nat.pow_pos hb
    omega
  have hright : b ^ (v*w) < c ^ (u*w) := by
    have h : 0 < a ^ (u*v) := Nat.pow_pos ha
    omega
  have lroot : a ^ v < c ^ w := by
    apply (Nat.pow_lt_pow_iff_left (n := u) (by omega)).mp
    simpa only [← Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hleft
  have rroot : b ^ v < c ^ u := by
    apply (Nat.pow_lt_pow_iff_left (n := w) (by omega)).mp
    simpa only [← Nat.pow_mul] using hright
  have bc : b < c := by
    by_cases h : b < c
    · exact h
    · have hcb : c <= b := by omega
      by_cases hca : c <= a
      · have hcv : w <= v := hmono c b hcb
        have h1 := Nat.pow_le_pow_left hca w
        have h2 := Nat.pow_le_pow_right ha hcv
        omega
      · have hab : a <= b := by omega
        have huv : u <= v := hmono a b hab
        have h1 := Nat.pow_le_pow_left hcb u
        have h2 := Nat.pow_le_pow_right hb huv
        omega
  have gap1 : a ^ (u*v) + c ^ (w*(u-1)) <= c ^ (u*w) := by
    have h := power_gap_pos (c ^ w) (a ^ v) u hu lroot
    simpa only [← Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using h
  have uv : u <= v := by
    by_cases h : u <= v
    · exact h
    · have hex : v*w <= w*(u-1) := by
        rw [Nat.mul_comm w (u-1)]
        exact Nat.mul_le_mul_right w (by omega)
      have hn : v*w ≠ 0 := Nat.ne_of_gt (Nat.mul_pos hv hw)
      have h1 := Nat.pow_lt_pow_left bc hn
      have h2 := Nat.pow_le_pow_right hc hex
      omega
  have ac : a < c := by
    by_cases h : a < c
    · exact h
    · have hca : c <= a := by omega
      have hwu : w <= u := hmono c a hca
      have hwv : w <= v := by omega
      have h1 := Nat.pow_le_pow_left hca w
      have h2 := Nat.pow_le_pow_right ha hwv
      omega
  have gap2 : b ^ (v*w) + c ^ (u*(w-1)) <= c ^ (u*w) := by
    simpa only [← Nat.pow_mul] using power_gap_pos (c ^ u) (b ^ v) w hw rroot
  have wv : w <= v := by
    by_cases h : w <= v
    · exact h
    · have hex : u*v <= u*(w-1) := Nat.mul_le_mul_left u (by omega)
      have hn : u*v ≠ 0 := Nat.ne_of_gt (Nat.mul_pos hu hv)
      have h1 := Nat.pow_lt_pow_left ac hn
      have h2 := Nat.pow_le_pow_right hc hex
      omega
  have vw : v <= w := hmono b c (Nat.le_of_lt bc)
  have veq : v = w := by omega
  have ueq : u = v := by
    by_cases h : u = v
    · exact h
    · have huv : u < v := by omega
      have ab : a < b := by
        by_cases hab : a < b
        · exact hab
        · have hvu : v <= u := hmono b a (by omega)
          omega
      have h1 : a ^ w < b ^ w := Nat.pow_lt_pow_left ab (by omega)
      have h2 : b ^ w < c ^ u := by simpa only [← veq] using rroot
      have h3 : c ^ u <= c ^ (w-1) := Nat.pow_le_pow_right hc (by omega)
      have h4 : a ^ w < c ^ (w-1) := by omega
      have h5 : (a ^ w) ^ u < (c ^ (w-1)) ^ u := Nat.pow_lt_pow_left h4 (by omega)
      have h6 : a ^ (u*v) < c ^ (u*(w-1)) := by
        simpa only [← Nat.pow_mul, ← veq, Nat.mul_comm v u, Nat.mul_comm (v-1) u] using h5
      omega
  exact ⟨ac, bc, ueq, veq⟩

/-- The literal original, kernel-proved without external number-theoretic hypotheses. -/
theorem original_no_solution (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    a ^ (a*b) + b ^ (b*c) ≠ c ^ (a*c) := by
  intro eq
  obtain ⟨_, hbc, _, hbcEq⟩ := monotone_plateau (fun n => n) (by intro i j h; exact h)
    (by intro i h; exact h) a b c ha hb hc eq
  change b = c at hbcEq
  omega

#print axioms power_gap
#print axioms power_gap_pos
#print axioms monotone_plateau
#print axioms original_no_solution
end CrossExponentDirector
