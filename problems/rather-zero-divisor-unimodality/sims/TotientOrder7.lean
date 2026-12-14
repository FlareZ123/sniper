import Std

/-!
Totient order on a fixed prime-exponent box.

The local factors are Euler's prime-power totients. boxPhi is their
multiplicative product for one fixed ordered list of primes. divisorRank_mono
shows that the pair (totient score, lexicographic exponent vector) extends
coordinatewise exponent order, i.e. divisibility. The connection to Euler's
multiplicative formula uses distinct prime factorization; the formal kernel
below verifies the profile arithmetic and order consequences.
-/

def primePowerPhi (p e : Nat) : Nat :=
  if e = 0 then 1 else (p - 1) * p ^ (e - 1)

theorem primePowerPhi_mono (p a b : Nat) (hp : 2 <= p) (hab : a <= b) :
    primePowerPhi p a <= primePowerPhi p b := by
  unfold primePowerPhi
  by_cases ha : a = 0
  · subst a
    cases b with
    | zero => simp
    | succ b =>
      simp only [if_neg (by omega : b + 1 ≠ 0)]
      have hp1 : 1 <= p - 1 := by omega
      have hpow : 1 <= p ^ b := Nat.one_le_pow b p (by omega)
      have hh := Nat.mul_le_mul hp1 hpow
      simpa using hh
  · have hb : b ≠ 0 := by omega
    simp only [if_neg ha, if_neg hb]
    have hexp : a - 1 <= b - 1 := by omega
    have hpow : p ^ (a - 1) <= p ^ (b - 1) :=
      Nat.pow_le_pow_right (by omega : 0 < p) hexp
    exact Nat.mul_le_mul_left (p - 1) hpow

def boxPhi : List (Nat × Nat) → Nat
  | [] => 1
  | (p,e)::xs => primePowerPhi p e * boxPhi xs

def SamePrimeExponentLe : List (Nat × Nat) → List (Nat × Nat) → Prop
  | [], [] => True
  | (p,e)::xs, (q,f)::ys => p = q ∧ e <= f ∧ SamePrimeExponentLe xs ys
  | _, _ => False

theorem boxPhi_mono (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys)
    (hp : ∀ p e, (p,e) ∈ xs → 2 <= p) : boxPhi xs <= boxPhi ys := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => simp [boxPhi]
    | cons y ys => simp [SamePrimeExponentLe] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [SamePrimeExponentLe] at h
    | cons y ys =>
      rcases x with ⟨p,e⟩
      rcases y with ⟨q,f⟩
      simp [SamePrimeExponentLe] at h
      rcases h with ⟨hpq, hef, htail⟩
      simp only [boxPhi]
      have hlocal : primePowerPhi p e <= primePowerPhi q f := by
        rw [← hpq]
        exact primePowerPhi_mono p e f (hp p e (by simp)) hef
      have hrest : boxPhi xs <= boxPhi ys := by
        apply ih ys htail
        intro p' e' hin
        exact hp p' e' (by simp [hin])
      exact Nat.mul_le_mul hlocal hrest

def exponents : List (Nat × Nat) → List Nat
  | [] => []
  | (_,e)::xs => e :: exponents xs

def LexLe : List Nat → List Nat → Prop
  | [], [] => True
  | a::as, b::bs => a < b ∨ (a = b ∧ LexLe as bs)
  | _, _ => False

theorem exponent_lex_mono (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys) : LexLe (exponents xs) (exponents ys) := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => simp [LexLe, exponents]
    | cons y ys => simp [SamePrimeExponentLe] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [SamePrimeExponentLe] at h
    | cons y ys =>
      rcases x with ⟨p,e⟩
      rcases y with ⟨q,f⟩
      simp [SamePrimeExponentLe] at h
      rcases h with ⟨hpq, hef, htail⟩
      simp only [exponents, LexLe]
      rcases Nat.lt_or_eq_of_le hef with hlt | heq
      · exact Or.inl hlt
      · exact Or.inr ⟨heq, ih ys htail⟩

theorem primePowerPhi_succ (p e : Nat) (he : 1 <= e) :
    primePowerPhi p (e + 1) = primePowerPhi p e * p := by
  unfold primePowerPhi
  have he0 : e ≠ 0 := by omega
  have he1 : e + 1 ≠ 0 := by omega
  simp only [if_neg he0, if_neg he1]
  have hpow : p ^ (e - 1) * p = p ^ e := by
    rw [← Nat.pow_succ]
    congr 1
    omega
  have heq : e + 1 - 1 = e := by omega
  rw [heq]
  calc
    (p - 1) * p ^ e = (p - 1) * (p ^ (e - 1) * p) := by rw [hpow]
    _ = (p - 1) * p ^ (e - 1) * p := by ac_rfl

def DivisorRankLe (xs ys : List (Nat × Nat)) : Prop :=
  boxPhi xs < boxPhi ys ∨
    (boxPhi xs = boxPhi ys ∧ LexLe (exponents xs) (exponents ys))

theorem divisorRank_mono (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys)
    (hp : ∀ p e, (p,e) ∈ xs → 2 <= p) : DivisorRankLe xs ys := by
  have hphi := boxPhi_mono xs ys h hp
  have hlex := exponent_lex_mono xs ys h
  rcases Nat.lt_or_eq_of_le hphi with hlt | heq
  · exact Or.inl hlt
  · exact Or.inr ⟨heq, hlex⟩

#print axioms primePowerPhi_mono
#print axioms boxPhi_mono
#print axioms exponent_lex_mono
#print axioms divisorRank_mono


def LexLt : List Nat → List Nat → Prop
  | [], [] => False
  | a::as, b::bs => a < b ∨ (a = b ∧ LexLt as bs)
  | _, _ => False

theorem exponent_lex_strict_of_ne (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys)
    (hne : exponents xs ≠ exponents ys) : LexLt (exponents xs) (exponents ys) := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => simp [exponents] at hne
    | cons y ys => simp [SamePrimeExponentLe] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [SamePrimeExponentLe] at h
    | cons y ys =>
      rcases x with ⟨p,e⟩
      rcases y with ⟨q,f⟩
      simp [SamePrimeExponentLe] at h
      rcases h with ⟨hpq, hef, htail⟩
      simp only [exponents] at hne
      simp only [LexLt, exponents]
      rcases Nat.lt_or_eq_of_le hef with hlt | heq
      · exact Or.inl hlt
      · have htailne : exponents xs ≠ exponents ys := by
          intro heqtail
          apply hne
          simp [heq, heqtail]
        exact Or.inr ⟨heq, ih ys htail htailne⟩

def DivisorRankLt (xs ys : List (Nat × Nat)) : Prop :=
  boxPhi xs < boxPhi ys ∨
    (boxPhi xs = boxPhi ys ∧ LexLt (exponents xs) (exponents ys))

theorem divisorRank_strict (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys)
    (hne : exponents xs ≠ exponents ys)
    (hp : ∀ p e, (p,e) ∈ xs → 2 <= p) : DivisorRankLt xs ys := by
  have hphi := boxPhi_mono xs ys h hp
  have hlex := exponent_lex_strict_of_ne xs ys h hne
  rcases Nat.lt_or_eq_of_le hphi with hlt | heq
  · exact Or.inl hlt
  · exact Or.inr ⟨heq, hlex⟩

#print axioms divisorRank_strict

def boxValue : List (Nat × Nat) → Nat
  | [] => 1
  | (p,e)::xs => p ^ e * boxValue xs

theorem boxValue_dvd (xs ys : List (Nat × Nat))
    (h : SamePrimeExponentLe xs ys) : boxValue xs ∣ boxValue ys := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => simp [boxValue]
    | cons y ys => simp [SamePrimeExponentLe] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [SamePrimeExponentLe] at h
    | cons y ys =>
      rcases x with ⟨p,e⟩
      rcases y with ⟨q,f⟩
      simp [SamePrimeExponentLe] at h
      rcases h with ⟨hpq, hef, htail⟩
      simp only [boxValue]
      rw [← hpq]
      exact Nat.mul_dvd_mul (Nat.pow_dvd_pow p hef) (ih ys htail)

#print axioms boxValue_dvd
