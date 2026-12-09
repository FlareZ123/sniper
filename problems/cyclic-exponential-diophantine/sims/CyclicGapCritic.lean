import Std

namespace CyclicGapCritic

def Positive (a b c : Nat) : Prop := a^b + b^c = c^a
def Negative (a b c : Nat) : Prop := a^b = b^c + c^a
def Primitive (a b c : Nat) : Prop := Nat.Coprime a b ∧ Nat.Coprime a c ∧ Nat.Coprime b c

def PatternA (a b c : Nat) : Prop := a%2=0 ∧ b%2=1 ∧ c%2=1
def PatternB (a b c : Nat) : Prop := a%2=1 ∧ b%2=0 ∧ c%2=1
def PatternC (a b c : Nat) : Prop := a%2=1 ∧ b%2=1 ∧ c%2=0

def PosClass (a b c : Nat) : Prop :=
  (PatternA a b c ∧ b%8=1) ∨ (PatternB a b c ∧ c%8=1) ∨ (PatternC a b c ∧ a%8=7)
def NegClass (a b c : Nat) : Prop :=
  (PatternA a b c ∧ b%8=7) ∨ (PatternB a b c ∧ c%8=1) ∨ (PatternC a b c ∧ a%8=1)

theorem pow_mod_two (x n : Nat) (hn : 0<n) : x^n%2=x%2 := by
  rw [Nat.pow_mod]
  rcases Nat.mod_two_eq_zero_or_one x with h|h
  · rw [h, Nat.zero_pow hn]
  · rw [h, Nat.one_pow]

theorem not_both_even (x y : Nat) (h : Nat.Coprime x y) : ¬ (x%2=0 ∧ y%2=0) := by
  intro hxy
  have hd : 2 ∣ Nat.gcd x y := Nat.dvd_gcd (Nat.dvd_iff_mod_eq_zero.mpr hxy.1) (Nat.dvd_iff_mod_eq_zero.mpr hxy.2)
  change Nat.gcd x y=1 at h
  rw [h] at hd
  exact (by decide : ¬ 2 ∣ (1:Nat)) hd

theorem parity_patterns (a b c : Nat) (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hp : Primitive a b c) (h : Positive a b c ∨ Negative a b c) :
    PatternA a b c ∨ PatternB a b c ∨ PatternC a b c := by
  have hab := not_both_even a b hp.1
  have hac := not_both_even a c hp.2.1
  have hbc := not_both_even b c hp.2.2
  have hm : (a%2+b%2)%2=c%2 ∨ a%2=(b%2+c%2)%2 := by
    rcases h with h|h
    · left
      have hh := congrArg (fun x : Nat => x%2) h
      change (a^b+b^c)%2=c^a%2 at hh
      rw [Nat.add_mod, pow_mod_two a b hb, pow_mod_two b c hc, pow_mod_two c a ha] at hh
      exact hh
    · right
      have hh := congrArg (fun x : Nat => x%2) h
      change a^b%2=(b^c+c^a)%2 at hh
      rw [Nat.add_mod, pow_mod_two a b hb, pow_mod_two b c hc, pow_mod_two c a ha] at hh
      exact hh
  rcases Nat.mod_two_eq_zero_or_one a with ha'|ha' <;>
    rcases Nat.mod_two_eq_zero_or_one b with hb'|hb' <;>
    rcases Nat.mod_two_eq_zero_or_one c with hc'|hc' <;>
    simp_all [PatternA, PatternB, PatternC]

theorem odd_square_mod8 (x : Nat) (h : x%2=1) : x^2%8=1 := by
  have hh : x%8%2=x%2 := Nat.mod_mod_of_dvd x (by decide)
  have hl : x%8<8 := Nat.mod_lt x (by decide)
  have hr : x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega
  rw [Nat.pow_mod]
  rcases hr with h'|h'|h'|h' <;> rw [h'] <;> decide

theorem odd_even_exp (x n : Nat) (hx : x%2=1) (hn : n%2=0) : x^n%8=1 := by
  have he : n=2*(n/2) := by omega
  calc
    x^n%8 = (x^2)^(n/2)%8 := by rw [← Nat.pow_mul, ← he]
    _ = 1 := by rw [Nat.pow_mod, odd_square_mod8 x hx, Nat.one_pow]

theorem odd_odd_exp (x n : Nat) (hx : x%2=1) (hn : n%2=1) : x^n%8=x%8 := by
  have he : n=2*(n/2)+1 := by omega
  have hz : (2*(n/2))%2=0 := by omega
  have hp := odd_even_exp x (2*(n/2)) hx hz
  calc
    x^n%8 = x^(2*(n/2)+1)%8 := congrArg (fun k : Nat => x^k%8) he
    _ = (x^(2*(n/2))*x)%8 := by rw [Nat.pow_succ]
    _ = x%8 := by rw [Nat.mul_mod, hp]; simp

theorem even_cube_mod8 (x : Nat) (h : x%2=0) : x^3%8=0 := by
  have hh : x%8%2=x%2 := Nat.mod_mod_of_dvd x (by decide)
  have hl : x%8<8 := Nat.mod_lt x (by decide)
  have hr : x%8=0 ∨ x%8=2 ∨ x%8=4 ∨ x%8=6 := by omega
  rw [Nat.pow_mod]
  rcases hr with h'|h'|h'|h' <;> rw [h'] <;> decide

theorem even_exp_ge3 (x n : Nat) (hx : x%2=0) (hn : 3≤n) : x^n%8=0 := by
  have hd : 8 ∣ x^3 := Nat.dvd_iff_mod_eq_zero.mpr (even_cube_mod8 x hx)
  exact Nat.mod_eq_zero_of_dvd (Nat.dvd_trans hd (Nat.pow_dvd_pow x hn))

-- Literal ordered positive equation, not an abstract surrogate.
theorem positive_classes (a b c : Nat) (hab : b<a) (hbc : c<b) (hc : 1<c)
    (hp : Primitive a b c) (h : Positive a b c) : PosClass a b c := by
  have pat := parity_patterns a b c (by omega) (by omega) (by omega) hp (Or.inl h)
  have hm := congrArg (fun x : Nat => x%8) h
  change (a^b+b^c)%8=c^a%8 at hm
  rw [Nat.add_mod] at hm
  rcases pat with p|p|p
  · rcases p with ⟨ha,hb,hc'⟩
    rw [even_exp_ge3 a b ha (by omega), odd_odd_exp b c hb hc', odd_even_exp c a hc' ha] at hm
    exact Or.inl ⟨⟨ha,hb,hc'⟩, by omega⟩
  · rcases p with ⟨ha,hb,hc'⟩
    rw [odd_even_exp a b ha hb, even_exp_ge3 b c hb (by omega), odd_odd_exp c a hc' ha] at hm
    exact Or.inr (Or.inl ⟨⟨ha,hb,hc'⟩, by omega⟩)
  · rcases p with ⟨ha,hb,hc'⟩
    rw [odd_odd_exp a b ha hb, odd_even_exp b c hb hc', even_exp_ge3 c a hc' (by omega)] at hm
    exact Or.inr (Or.inr ⟨⟨ha,hb,hc'⟩, by omega⟩)

-- Literal ordered opposite-sign equation.
theorem negative_classes (a b c : Nat) (hab : b<a) (hbc : c<b) (hc : 1<c)
    (hp : Primitive a b c) (h : Negative a b c) : NegClass a b c := by
  have pat := parity_patterns a b c (by omega) (by omega) (by omega) hp (Or.inr h)
  have hm := congrArg (fun x : Nat => x%8) h
  change a^b%8=(b^c+c^a)%8 at hm
  rw [Nat.add_mod] at hm
  rcases pat with p|p|p
  · rcases p with ⟨ha,hb,hc'⟩
    rw [even_exp_ge3 a b ha (by omega), odd_odd_exp b c hb hc', odd_even_exp c a hc' ha] at hm
    exact Or.inl ⟨⟨ha,hb,hc'⟩, by omega⟩
  · rcases p with ⟨ha,hb,hc'⟩
    rw [odd_even_exp a b ha hb, even_exp_ge3 b c hb (by omega), odd_odd_exp c a hc' ha] at hm
    exact Or.inr (Or.inl ⟨⟨ha,hb,hc'⟩, by omega⟩)
  · rcases p with ⟨ha,hb,hc'⟩
    rw [odd_odd_exp a b ha hb, odd_even_exp b c hb hc', even_exp_ge3 c a hc' (by omega)] at hm
    exact Or.inr (Or.inr ⟨⟨ha,hb,hc'⟩, by omega⟩)

-- The high-range gap representation is lossless; both gaps even can be skipped.
theorem gap_parity_exclusion (a b c : Nat) (hab : b<a) (hbc : c<b) (hc : 1<c)
    (hp : Primitive a b c) (h : Positive a b c ∨ Negative a b c) :
    (a-b)%2=1 ∨ (b-c)%2=1 := by
  have pat := parity_patterns a b c (by omega) (by omega) (by omega) hp h
  rcases pat with p|p|p <;> rcases p with ⟨ha,hb,hc'⟩ <;> omega

-- A genuine equality is preserved modulo any modulus, including 2^64.
theorem positive_modular (a b c m : Nat) (h : Positive a b c) :
    (a^b%m+b^c%m)%m=c^a%m := by
  have hh := congrArg (fun x : Nat => x%m) h
  change (a^b+b^c)%m=c^a%m at hh
  rw [Nat.add_mod] at hh
  exact hh

theorem negative_modular (a b c m : Nat) (h : Negative a b c) :
    a^b%m=(b^c%m+c^a%m)%m := by
  have hh := congrArg (fun x : Nat => x%m) h
  change a^b%m=(b^c+c^a)%m at hh
  rw [Nat.add_mod] at hh
  exact hh

-- Exact integer arithmetic core of the gap scan's floor jump.
-- F is the true scaled form at offset j, bounded above by H+j*D.
theorem jump_floor_sound (H T D j F : Int) (hD : 0<D) (_hH : H≤-T)
    (_hj : 0≤j) (hjlt : j<(-H-T)/D+1) (hF : F≤H+j*D) : F≤-T := by
  have hq : j≤(-H-T)/D := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hD)
  have hd := Int.ediv_mul_le (-H-T) (by omega : D≠0)
  omega

-- The threshold decreases in e, as does the scaled form.
theorem transfer_negative_prune (F F' T T' : Int) (hF : F'≤F) (hT : T'≤T)
    (h : F≤-T) : F'≤-T' := by omega

-- Both endpoint prunes used by the search follow from the strict window.
theorem prune_from_upper (F F' T H : Int) (hF : F'≤F) (hH : F≤H)
    (h : H≤-T) : ¬ (-T<F') := by omega
theorem prune_from_lower (F F' T L : Int) (hF : F≤F') (hL : L≤F)
    (h : T≤L) : ¬ (F'<T) := by omega

-- Numeric gap caps (t<12.8) using integer-scaled rational endpoints.
theorem gap_caps : 51*128^2 < 8356*100 ∧ 26*128^3 < 54526*1000 := by decide

-- The tail inequality for the interval logs at Q=2^60:
-- 2*Q*(1/3)^41/(41*(1-1/9)) < 1, cleared of denominators.
theorem log_tail_bound : 18*2^60 < 41*8*3^41 := by decide

#print axioms positive_classes
#print axioms negative_classes
#print axioms gap_parity_exclusion
#print axioms positive_modular
#print axioms negative_modular
#print axioms jump_floor_sound
#print axioms transfer_negative_prune
#print axioms prune_from_upper
#print axioms prune_from_lower
#print axioms gap_caps
#print axioms log_tail_bound

end CyclicGapCritic
