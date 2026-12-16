import Std

namespace DesignStrength71

/-- Pascal binomial coefficients, including the zero extension. -/
def binom : Nat -> Nat -> Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => binom n k + binom n (k + 1)

@[simp] theorem binom_zero (n : Nat) : binom n 0 = 1 := by
  cases n <;> rfl

@[simp] theorem binom_above (n k : Nat) (h : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [binom, ih k (by omega), ih (k+1) (by omega), Nat.add_zero]

@[simp] theorem binom_top (n : Nat) : binom n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [binom, ih, binom_above n (n+1) (by omega), Nat.add_zero]

theorem binom_pos (n k : Nat) (h : k <= n) : 0 < binom n k := by
  induction n generalizing k with
  | zero =>
    have : k = 0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => simp
    | succ k =>
      have hp := ih k (by omega)
      simp only [binom]
      omega

/-- The standard weighted Pascal identity, proved for every n and k. -/
theorem weighted_pascal (n k : Nat) :
    (k+1) * binom (n+1) (k+1) = (n+1) * binom n k := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp [binom]
  | succ n ih =>
    cases k with
    | zero =>
      have hh := ih 0
      simp only [binom_zero, Nat.zero_add, Nat.one_mul, Nat.mul_one] at hh
      simp only [Nat.zero_add, Nat.one_mul, binom_zero, Nat.mul_one]
      change binom (n+1) 0 + binom (n+1) 1 = n+1+1
      rw [binom_zero]
      rw [hh]
      omega
    | succ k =>
      have h1 := ih k
      have h2 := ih (k+1)
      change (k+1+1) * (binom (n+1) (k+1) + binom (n+1) (k+1+1)) =
        (n+1+1) * (binom n k + binom n (k+1))
      calc
        _ = (k+1) * binom (n+1) (k+1) + (k+1+1) * binom (n+1) (k+1+1) + binom (n+1) (k+1) := by
          simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul]
          omega
        _ = (n+1) * binom n k + (n+1) * binom n (k+1) + binom (n+1) (k+1) := by rw [h1,h2]
        _ = _ := by
          rw [show binom (n+1) (k+1) = binom n k + binom n (k+1) from rfl]
          simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul]
          omega

/-- Adjacent coefficients of an even row differ, including its right zero. -/
theorem adjacent_even_neq (n k : Nat) (hn : n % 2 = 0) (hk : k <= n) :
    Ne (binom n k) (binom n (k+1)) := by
  intro h
  have hp := binom_pos n k hk
  have w := weighted_pascal n k
  change (k+1) * (binom n k + binom n (k+1)) = (n+1) * binom n k at w
  rw [<- h] at w
  have eq : (2*(k+1)) * binom n k = (n+1) * binom n k := by
    calc
      _ = (k+1)*(binom n k + binom n k) := by
        rw [Nat.mul_comm 2 (k+1), Nat.mul_assoc, Nat.two_mul]
      _ = _ := w
  have e := Nat.eq_of_mul_eq_mul_right hp eq
  omega

/-- Binary four-point comparison: the exact binomial coefficient is positive. -/
theorem binary_plane_gap (m s : Nat) (hm : 4 <= m) (hs : 2 <= s) (ht : s <= m-2) :
    0 < binom (m-4) (s-2) := by
  apply binom_pos
  omega

/-- Total pair multiplicity at residue r cannot equal its -1 class multiplicity.
    Twice the strict deviation avoids all rational arithmetic. -/
theorem negative_slope_above_mean (p r : Nat) (hr : 2 <= r) (ht : r <= p-3) :
    r*(r-1) < 2*(p-2)*(r/2) := by
  by_cases he : r % 2 = 0
  · have h : 2*(r/2) = r := by omega
    calc
      _ < r*(p-2) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
      _ = _ := by calc
          r*(p-2) = (2*(r/2))*(p-2) := congrArg (fun x => x*(p-2)) h.symm
          _ = _ := by ac_rfl
  · have h : 2*(r/2) = r-1 := by omega
    calc
      _ < (p-2)*(r-1) := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
      _ = _ := by rw [<- h]; ac_rfl

/-- All prime powers have the congruence needed for the residue-one obstruction.
    This factorization also works for composite bases p >= 2. -/
theorem pow_sub_one_dvd (p e : Nat) : p-1 ∣ p^e-1 := by
  by_cases hp : p = 0
  · subst p
    cases e <;> simp
  · have hpp : 0 < p := by omega
    induction e with
    | zero => simp
    | succ e ih =>
      have hpos : 0 < p^e := Nat.pow_pos hpp
      obtain ⟨a, ha⟩ := ih
      have h : p^e = (p-1)*a+1 := by omega
      rw [Nat.pow_succ, h, Nat.add_mul, Nat.one_mul]
      refine ⟨a*p+1, ?_⟩
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
      omega

/-- Interior residue-one obstruction. A positive adjacent Pascal pair cannot
    have the target ratio (p-3)/(p+1), when p>=5 and m=1 mod p-1. -/
theorem punctured_residue_one_neq (p m j : Nat)
    (hp : 5 <= p) (hm : 3 <= m) (hj : j <= m-3)
    (hdiv : p-1 ∣ m-1) :
    Ne ((p-3)*binom (m-3) j) ((p+1)*binom (m-3) (j+1)) := by
  intro h
  have w := weighted_pascal (m-3) j
  change (j+1)*(binom (m-3) j + binom (m-3) (j+1)) = (m-3+1)*binom (m-3) j at w
  have hsum : (p+1)*binom (m-3) j + (p+1)*binom (m-3) (j+1) =
      (2*(p-1))*binom (m-3) j := by
    rw [<- h, <- Nat.add_mul]
    congr 1
    omega
  have w' : ((j+1)*(2*(p-1)))*binom (m-3) j =
      ((p+1)*(m-3+1))*binom (m-3) j := by
    calc
      _ = (j+1)*((2*(p-1))*binom (m-3) j) := by ac_rfl
      _ = (j+1)*((p+1)*binom (m-3) j + (p+1)*binom (m-3) (j+1)) := by rw [hsum]
      _ = (p+1)*((j+1)*(binom (m-3) j + binom (m-3) (j+1))) := by
        simp [Nat.mul_add, Nat.mul_left_comm]
      _ = _ := by rw [w, Nat.mul_assoc]
  have he := Nat.eq_of_mul_eq_mul_right (binom_pos (m-3) j hj) w'
  obtain ⟨a, ha⟩ := hdiv
  have h1 : (m-3+1)+1 = (p-1)*a := by omega
  have h2 : (j+1)*(2*(p-1)) + (p+1) = (p+1)*((p-1)*a) := by
    rw [<- h1, Nat.mul_add, Nat.mul_one, <- he]
  have hd1 : p-1 ∣ (j+1)*(2*(p-1)) := by
    refine ⟨(j+1)*2, ?_⟩
    ac_rfl
  have hd2 : p-1 ∣ (j+1)*(2*(p-1)) + (p+1) := by
    rw [h2]
    refine ⟨(p+1)*a, ?_⟩
    ac_rfl
  have hd3 := (Nat.dvd_add_iff_right hd1).mpr hd2
  have hd4 := Nat.dvd_sub hd3 (Nat.dvd_refl (p-1))
  have hd5 : p-1 ∣ 2 := by
    have ee : p+1-(p-1) = 2 := by omega
    rwa [ee] at hd4
  have := Nat.le_of_dvd (by decide : 0 < 2) hd5
  omega

#print axioms weighted_pascal
#print axioms adjacent_even_neq
#print axioms binary_plane_gap
#print axioms negative_slope_above_mean
#print axioms pow_sub_one_dvd
#print axioms punctured_residue_one_neq

end DesignStrength71
