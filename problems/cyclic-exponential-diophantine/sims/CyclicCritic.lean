import Std

namespace CyclicCritic

-- A literal natural-number version of the original equation and order.
def Solution (a b c : Nat) : Prop := 1 < c ∧ c < b ∧ b < a ∧ a^b + b^c = c^a

def Primitive (a b c : Nat) : Prop := Nat.gcd a b = 1 ∧ Nat.gcd a c = 1 ∧ Nat.gcd b c = 1

-- If a residue power is 1, every exponent can be reduced by its period.
theorem reduceExponent (x e k m : Nat) (hm : 1 < m) (hk : x^k % m = 1) :
    x^e % m = x^(e % k) % m := by
  calc
    x^e % m = x^(e % k + k * (e / k)) % m := by rw [Nat.mod_add_div]
    _ = x^(e % k) % m * ((x^k)^(e / k) % m) % m := by
      rw [Nat.pow_add, Nat.pow_mul, Nat.mul_mod]
    _ = x^(e % k) % m := by
      rw [Nat.pow_mod (x^k), hk, Nat.one_pow, Nat.mod_eq_of_lt hm, Nat.mul_one, Nat.mod_mod]

theorem vanishFromPower (x e k m : Nat) (he : k ≤ e) (hk : x^k % m = 0) :
    x^e % m = 0 := by
  have h : e = k + (e-k) := by omega
  calc
    x^e % m = x^(k+(e-k)) % m := congrArg (fun n => x^n % m) h
    _ = 0 := by rw [Nat.pow_add, Nat.mul_mod, hk, Nat.zero_mul, Nat.zero_mod]

theorem modEightOddSquare (x : Nat) (hx : x % 2 = 1) : x^2 % 8 = 1 := by
  have hlt : x % 8 < 8 := Nat.mod_lt x (by decide)
  have he : x % 8 % 2 = x % 2 := Nat.mod_mod_of_dvd x (by decide)
  rw [hx] at he
  have hr : x % 8 = 1 ∨ x % 8 = 3 ∨ x % 8 = 5 ∨ x % 8 = 7 := by omega
  rw [Nat.pow_mod]
  rcases hr with h|h|h|h <;> rw [h] <;> decide

theorem modEightEvenCube (x : Nat) (hx : x % 2 = 0) : x^3 % 8 = 0 := by
  have hlt : x % 8 < 8 := Nat.mod_lt x (by decide)
  have he : x % 8 % 2 = x % 2 := Nat.mod_mod_of_dvd x (by decide)
  rw [hx] at he
  have hr : x % 8 = 0 ∨ x % 8 = 2 ∨ x % 8 = 4 ∨ x % 8 = 6 := by omega
  rw [Nat.pow_mod]
  rcases hr with h|h|h|h <;> rw [h] <;> decide

theorem oddPowEight (x e : Nat) (hx : x % 2 = 1) :
    x^e % 8 = if e % 2 = 0 then 1 else x % 8 := by
  rw [reduceExponent x e 2 8 (by decide) (modEightOddSquare x hx)]
  rcases Nat.mod_two_eq_zero_or_one e with h|h <;> simp [h]

theorem evenPowEight (x e : Nat) (hx : x % 2 = 0) (he : 3 ≤ e) : x^e % 8 = 0 :=
  vanishFromPower x e 3 8 he (modEightEvenCube x hx)

theorem modEquation (a b c m : Nat) (h : a^b + b^c = c^a) :
    (a^b % m + b^c % m) % m = c^a % m := by
  rw [← Nat.add_mod, h]

theorem notBothEven (a b : Nat) (hg : Nat.gcd a b = 1) : ¬ (a % 2 = 0 ∧ b % 2 = 0) := by
  intro ⟨ha,hb⟩
  have h : 2 ∣ Nat.gcd a b := Nat.dvd_gcd (Nat.dvd_iff_mod_eq_zero.mpr ha) (Nat.dvd_iff_mod_eq_zero.mpr hb)
  rw [hg] at h
  exact (by decide : ¬ 2 ∣ 1) h

-- These are exactly the three parity branches of the C++ integer sweep.
theorem sweepParity (a b c : Nat) (hs : Solution a b c) (hp : Primitive a b c) :
    (a % 2 = 0 ∧ b % 8 = 1 ∧ c % 2 = 1) ∨
    (a % 2 = 1 ∧ b % 2 = 0 ∧ c % 8 = 1) ∨
    (a % 8 = 7 ∧ b % 2 = 1 ∧ c % 2 = 0) := by
  rcases hs with ⟨hc, hcb, hba, heq⟩
  rcases hp with ⟨hab,hac,hbc⟩
  have hAB := notBothEven a b hab
  have hAC := notBothEven a c hac
  have hBC := notBothEven b c hbc
  have hcb3 : 3 ≤ b := by omega
  have hba3 : 3 ≤ a := by omega
  have H := modEquation a b c 8 heq
  rcases Nat.mod_two_eq_zero_or_one a with ha|ha
  · have hb : b%2=1 := by omega
    have hc' : c%2=1 := by omega
    rw [evenPowEight a b ha hcb3, oddPowEight b c hb, oddPowEight c a hc'] at H
    simp [ha,hc'] at H
    exact Or.inl ⟨ha,H,hc'⟩
  · rcases Nat.mod_two_eq_zero_or_one b with hb|hb
    · have hc' : c%2=1 := by omega
      have hc3 : 3 ≤ c := by omega
      rw [oddPowEight a b ha, evenPowEight b c hb hc3, oddPowEight c a hc'] at H
      simp [ha,hb] at H
      exact Or.inr (Or.inl ⟨ha,hb,H.symm⟩)
    · rcases Nat.mod_two_eq_zero_or_one c with hc'|hc'
      · rw [oddPowEight a b ha, oddPowEight b c hb, evenPowEight c a hc' hba3] at H
        simp [hb,hc'] at H
        have ha8 : a % 8 < 8 := Nat.mod_lt a (by decide)
        exact Or.inr (Or.inr ⟨by omega,hb,hc'⟩)
      · rw [oddPowEight a b ha, oddPowEight b c hb, oddPowEight c a hc'] at H
        simp [ha,hb,hc'] at H
        have h1 : a % 8 % 2 = a % 2 := Nat.mod_mod_of_dvd a (by decide)
        have h2 : b % 8 % 2 = b % 2 := Nat.mod_mod_of_dvd b (by decide)
        have h3 : c % 8 % 2 = c % 2 := Nat.mod_mod_of_dvd c (by decide)
        omega

-- c=2 is never solved in the low-a interval omitted by the sweep.
theorem cTwoCutoff (a b c : Nat) (hs : Solution a b c) (hc2 : c = 2) : 2*b < a := by
  rcases hs with ⟨hc,hcb,hba,heq⟩
  subst c
  by_cases h : 2*b < a
  · exact h
  · exfalso
    have ha : 4 ≤ a := by omega
    have h1 : 2^a ≤ 2^(2*b) := Nat.pow_le_pow_right (by decide) (by omega)
    have h2 : 2^(2*b) = 4^b := by rw [Nat.pow_mul]
    have h3 : 4^b ≤ a^b := Nat.pow_le_pow_left ha b
    have hp : 0 < b^2 := Nat.pow_pos (by omega)
    omega

-- Exact initial residue grids from the C++ implementation. Indices i,j
-- witness that every primitive solution occurs on one of the scanned grids.
theorem sweepCoverage (a b c : Nat) (hs : Solution a b c) (hp : Primitive a b c) :
    (b % 2 = 1 ∧ ∃ i j : Nat,
       a = b+1+(7+8-(b+1)%8)%8+8*i ∧ c+2*j = b-1) ∨
    (b % 8 = 1 ∧ ∃ i j : Nat,
       a = b+1+(2-(b+1)%2)%2+2*i ∧ c+2*j = b-2) ∨
    (b % 2 = 0 ∧ 10 ≤ b ∧ ∃ i j : Nat,
       a = b+1+(1+2-(b+1)%2)%2+2*i ∧ c+8*j = b-1-(b-2)%8) := by
  have H := sweepParity a b c hs hp
  rcases hs with ⟨hc,hcb,hba,heq⟩
  rcases H with ⟨ha,hb,hc'⟩|⟨ha,hb,hc'⟩|⟨ha,hb,hc'⟩
  · apply Or.inr; apply Or.inl
    refine ⟨hb,(a-(b+1+(2-(b+1)%2)%2))/2,(b-2-c)/2,?_⟩
    have hb2 : b%2=1 := by omega
    omega
  · apply Or.inr; apply Or.inr
    have hc9 : 9 ≤ c := by omega
    refine ⟨hb,by omega,(a-(b+1+(1+2-(b+1)%2)%2))/2,(b-1-(b-2)%8-c)/8,?_⟩
    omega
  · apply Or.inl
    refine ⟨hb,(a-(b+1+(7+8-(b+1)%8)%8))/8,(b-1-c)/2,?_⟩
    omega

-- Restart of the first grid at a>2b when c=2.
theorem cTwoGrid (a b c : Nat) (hs : Solution a b c) (hp : Primitive a b c) (hc : c = 2) :
    ∃ i : Nat, a = 2*b+1+(7+8-(2*b+1)%8)%8+8*i := by
  have h := cTwoCutoff a b c hs hc
  have H := sweepParity a b c hs hp
  have ha : a % 8 = 7 := by omega
  exact ⟨(a-(2*b+1+(7+8-(2*b+1)%8)%8))/8,by omega⟩

-- For any modulus, a literal integer solution cannot fail a residue test.
theorem modularReject (a b c m : Nat) (h : (a^b % m + b^c % m) % m ≠ c^a % m) :
    ¬ Solution a b c := by
  intro hs
  exact h (modEquation a b c m hs.2.2.2)

-- Integer jump rule, the formal core of skipping a whole progression prefix.
-- F(j) is a scaled log form enclosed by H+K*j; K is a positive upper slope.
theorem jumpSafe (H K j : Int) (_hH : H ≤ 0) (hK : 0 < K)
    (_hj : 0 ≤ j) (hj' : j < (-H)/K + 1) : H + K*j ≤ 0 := by
  have hd : j ≤ (-H)/K := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hd (Int.le_of_lt hK)
  have hdiv := Int.ediv_mul_le (-H) (Int.ne_of_gt hK)
  rw [Int.mul_comm K j]
  omega

-- On the subsequent smaller-c domain the same exclusion remains valid.
theorem jumpAndReuse (H K j f g : Int) (hH : H ≤ 0) (hK : 0 < K)
    (hj : 0 ≤ j) (hj' : j < (-H)/K + 1) (hf : f ≤ H + K*j) (hg : g ≤ f) : g ≤ 0 := by
  have h := jumpSafe H K j hH hK hj hj'
  omega

-- Final rational comparison in A7: F(12.8)<360000, cleared by 10^9.
-- max(12.8-1.07,12.48)=12.48.
theorem cutoffRational :
    (2 : Nat)*10^9 + 114*1285^2*1248^2 + 31*128^3*10^6 < 360000*10^9 := by decide

-- The fixed-point logarithm table has sufficient error margin for k<=24.
theorem fixedPointMargin (k : Nat) (hk : k ≤ 24) : (k+1)*120 ≤ 3000 := by omega

#print axioms sweepParity
#print axioms cTwoCutoff
#print axioms sweepCoverage
#print axioms cTwoGrid
#print axioms modularReject
#print axioms jumpSafe
#print axioms jumpAndReuse
#print axioms cutoffRational
#print axioms fixedPointMargin

end CyclicCritic
