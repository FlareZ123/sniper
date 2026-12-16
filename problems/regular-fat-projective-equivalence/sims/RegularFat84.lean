import Std

namespace RegularFat84
open Lean.Grind

-- The rank-four shared-anchor obstruction in a genuine characteristic-two field.
-- c9=0 and c5=c12 are the forbidden t^6 and t^2 coefficients after translating
-- the squarefree support polynomial by 1. The hypotheses are the actual Moore
-- minors after normalizing both factors to contain 1.
theorem shared_anchor {F : Type} [Field F] [IsCharP F 2]
    (x y : F) (hx : x^2 + x ≠ 0) (hy : y^4 + y^2 ≠ 0)
    (h9 : (x^8 + x) * (y^4 + y^2) = 0)
    (h5 : (x^4 + x) * (y^8 + y^2) = (x^8 + x^4) * (y^2 + y)) :
    x^8 = x /\ y^8 = y := by
  have h8 : x^8 = x := by grind
  have h4 : x^4 + x ≠ 0 := by
    intro h
    have h44 : x^8 = x^2 := by grind
    grind
  have hprod : (x^4 + x) * (y^8 + y) = 0 := by grind
  exact ⟨h8, by grind⟩

-- Lucas parity for translating the only possible affine exponents of the
-- squarefree rank-four support polynomial. These are exact finite identities.
def sparse : List Nat := [1,3,4,7,8,10]
def contributes (j e : Nat) : Bool := Nat.land j e == j

theorem translation6 : sparse.filter (contributes 6) = [7] := by decide
theorem translation2 : sparse.filter (contributes 2) = [3,7,10] := by decide

-- Signed bit balance for an even-length binary block, expressed in base four.
def digitDelta (d : Nat) : Int := if d = 1 then 1 else if d = 2 then -1 else 0
def delta : Nat -> Nat -> Int
  | 0, _ => 0
  | n+1, h => digitDelta (h%4) + delta n (h/4)
def alt : Nat -> Nat
  | 0 => 0
  | n+1 => 4 * alt n + 1

theorem alt_geom (n : Nat) : 3 * alt n + 1 = 4^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [alt, Nat.pow_succ]; omega

theorem alt_lt (n : Nat) : alt n < 4^n := by
  have := alt_geom n
  omega

theorem digit_upper (d : Nat) : digitDelta d <= 1 := by
  by_cases h : d = 1
  · simp [digitDelta, h]
  · by_cases h2 : d = 2 <;> simp [digitDelta, h, h2]

theorem digit_eq_one (d : Nat) : digitDelta d = 1 -> d = 1 := by
  by_cases h : d = 1
  · simp [digitDelta, h]
  · by_cases h2 : d = 2 <;> simp [digitDelta, h, h2]

theorem delta_upper (n h : Nat) : delta n h <= (n : Int) := by
  induction n generalizing h with
  | zero => simp [delta]
  | succ n ih =>
    simp only [delta, Int.natCast_succ]
    have h1 := digit_upper (h%4)
    have h2 := ih (h/4)
    omega

theorem delta_unique (n h : Nat) (hh : h < 4^n) (hd : delta n h = n) :
    h = alt n := by
  induction n generalizing h with
  | zero => simp [alt] at *; omega
  | succ n ih =>
    have hq : h/4 < 4^n := by rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 4)]; simpa [Nat.pow_succ] using hh
    have h1 := digit_upper (h%4)
    have h2 := delta_upper n (h/4)
    have hs : digitDelta (h%4) = 1 := by simp only [delta, Int.natCast_succ] at hd; omega
    have hr : h%4 = 1 := digit_eq_one _ hs
    have he : delta n (h/4) = n := by simp only [delta, Int.natCast_succ] at hd; omega
    have hdiv := ih (h/4) hq he
    simp only [alt]
    omega

theorem delta_alternating (n : Nat) : delta n (2 * alt n) = -(n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hmod : 2 * alt (n+1) % 4 = 2 := by simp only [alt]; omega
    have hdiv : 2 * alt (n+1) / 4 = 2 * alt n := by simp only [alt]; omega
    simp [delta, hmod, hdiv, ih, digitDelta]
    omega

theorem delta_sub_six (n : Nat) : delta (n+2) (2 * alt (n+2) - 6) = -(n : Int) + 1 := by
  have ha : 2 * alt (n+2) - 6 = 16 * (2 * alt n) + 4 := by simp only [alt]; omega
  rw [ha]
  have hmod : (16 * (2 * alt n) + 4) % 4 = 0 := by omega
  have hdiv : (16 * (2 * alt n) + 4) / 4 = 4 * (2 * alt n) + 1 := by omega
  have hmod2 : (4 * (2 * alt n) + 1) % 4 = 1 := by omega
  have hdiv2 : (4 * (2 * alt n) + 1) / 4 = 2 * alt n := by omega
  simp [delta, hmod, hdiv, hmod2, hdiv2, digitDelta, delta_alternating]
  omega

-- In the exceptional coefficient calculation, Q=18k+4, h=6k+1 and l=2h.
-- This is the exact relation 6s=Qh+l with s=(6k+1)(3k+1).
theorem exceptional_index (k : Nat) :
    6 * ((6*k+1)*(3*k+1)) = (18*k+4)*(6*k+1) + 2*(6*k+1) := by grind

theorem exceptional_mod (k : Nat) : ((6*k+1)*(3*k+1)) % 3 = 1 := by
  rw [Nat.mul_mod]
  have h1 : (6*k+1)%3 = 1 := by omega
  have h2 : (3*k+1)%3 = 1 := by omega
  rw [h1,h2]

theorem adjacent_interval (s K : Int) (hs : s%3 = 1) (hK : K%3 = 2) :
    (s-K)/3 = (s-1-K)/3 /\ s/3 = (s-1)/3 := by omega

-- If the high block is balanced against the low alternating block, it is
-- uniquely the even-position pattern. Moving the low block by -6 breaks balance.
theorem unique_balanced_high (n h : Nat) (hh : h < 4^n)
    (hb : delta n (2*alt n) + delta n h = 0) : h = alt n := by
  apply delta_unique n h hh
  rw [delta_alternating] at hb
  omega

theorem adjacent_unbalanced (n h : Nat) :
    delta (n+2) (2*alt (n+2)) + delta (n+2) h = 0 ->
    delta (n+2) (2*alt (n+2)-6) + delta (n+2) h ≠ 0 := by
  rw [delta_alternating, delta_sub_six]
  omega

-- Periodic modular powers; using the division algorithm rather than bounded
-- testing to justify the exclusions uniformly for all ranks.
theorem pow_period (a m period n : Nat) (hm : 1 < m) (hp : a^period % m = 1) :
    a^n % m = a^(n%period) % m := by
  have hbase : forall t : Nat, a^(period*t) % m = 1 := by
    intro t
    induction t with
    | zero => simp [Nat.mod_eq_of_lt hm]
    | succ t ih => rw [Nat.mul_succ, Nat.pow_add, Nat.mul_mod, ih, hp]; simpa using Nat.mod_eq_of_lt hm
  have hn : n = period*(n/period)+n%period := (Nat.div_add_mod n period).symm
  conv => lhs; rw [hn, Nat.pow_add, Nat.mul_mod, hbase]
  simp

theorem no_five_odd (s : Nat) (hs : s%2 = 1) : ¬ 5 ∣ 2^s+1 := by
  intro h
  have hm := Nat.mod_eq_zero_of_dvd h
  rw [Nat.add_mod, pow_period 2 5 4 s (by decide) (by decide)] at hm
  have hr : s%4 = 1 \/ s%4 = 3 := by omega
  rcases hr with h1 | h3 <;> simp_all

theorem no_seven (s : Nat) : ¬ 7 ∣ 2^s+1 := by
  intro h
  have hm := Nat.mod_eq_zero_of_dvd h
  rw [Nat.add_mod, pow_period 2 7 3 s (by decide) (by decide)] at hm
  have hr : s%3 = 0 \/ s%3 = 1 \/ s%3 = 2 := by omega
  rcases hr with h0 | h1 | h2 <;> simp_all

theorem nine_implies_three (s : Nat) (h : 9 ∣ 2^s+1) : s%3 = 0 := by
  have hm := Nat.mod_eq_zero_of_dvd h
  rw [Nat.add_mod, pow_period 2 9 6 s (by decide) (by decide)] at hm
  have hr : s%6 = 0 \/ s%6 = 1 \/ s%6 = 2 \/ s%6 = 3 \/ s%6 = 4 \/ s%6 = 5 := by omega
  rcases hr with h0 | h1 | h2 | h3 | h4 | h5 <;> simp_all <;> omega

-- Use an equivalent nonnegative polynomial congruence: N divisible by 9
-- iff Q^2+5 and 3Q have the same residue modulo 9. Avoid truncated subtraction.
theorem nine_support_congruence (i : Nat)
    (h : ((2^i)^2+5)%9 = (3*2^i)%9) : i%6=2 \/ i%6=3 := by
  rw [Nat.add_mod, Nat.pow_mod, Nat.mul_mod, pow_period 2 9 6 i (by decide) (by decide)] at h
  have hr : i%6 = 0 \/ i%6 = 1 \/ i%6 = 2 \/ i%6 = 3 \/ i%6 = 4 \/ i%6 = 5 := by omega
  rcases hr with h0 | h1 | h2 | h3 | h4 | h5 <;> simp_all <;> omega

theorem odd_degree_congruence (i s : Nat) (hs : 3 ∣ s) (hd : s ∣ 2*i-1)
    (hi : i%6=2 \/ i%6=3) : i%6=2 := by
  have h3 := Nat.dvd_trans hs hd
  have hm := Nat.mod_eq_zero_of_dvd h3
  omega

-- 2^i mod 18 is periodic from i>=1, with period 6.
theorem pow2_mod18 (i : Nat) (hi : i%6=2) : 2^i%18=4 := by
  have hp : i = 6*(i/6)+2 := by omega
  have haux : forall k : Nat, 2^(6*k+2)%18 = 4 := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      have he : 6*(k+1)+2 = (6*k+2)+6 := by omega
      rw [he, Nat.pow_add, Nat.mul_mod, ih]
  rw [hp]
  exact haux _

#print axioms pow_period
#print axioms no_five_odd
#print axioms no_seven
#print axioms nine_implies_three
#print axioms nine_support_congruence
#print axioms odd_degree_congruence
#print axioms pow2_mod18
#print axioms shared_anchor
#print axioms translation6
#print axioms translation2
#print axioms alt_geom
#print axioms delta_unique
#print axioms delta_alternating
#print axioms delta_sub_six
#print axioms exceptional_index
#print axioms exceptional_mod
#print axioms adjacent_interval
#print axioms unique_balanced_high
#print axioms adjacent_unbalanced
end RegularFat84
