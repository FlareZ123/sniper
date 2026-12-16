import Lean

namespace Additive73

-- A scaled equation, for any positive multiplier. FLT handles multiplier >=3.
-- Order reductions are purely arithmetic and do not depend on logs.
theorem binomial_first (b n : Nat) :
    b^(n+1)+(n+1)*b^n ≤ (b+1)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := Nat.mul_le_mul_right (b+1) ih
    calc
      b^(n.succ+1)+(n.succ+1)*b^n.succ
          = (b^(n+1)+(n+1)*b^n)*(b+1) - (n+1)*b^n := by
            simp only [Nat.succ_eq_add_one, Nat.pow_succ, Nat.add_mul,
              Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc]
            omega
      _ ≤ (b^(n+1)+(n+1)*b^n)*(b+1) := Nat.sub_le _ _
      _ ≤ (b+1)^(n+1)*(b+1) := h
      _ = (b+1)^(n.succ+1) := (Nat.pow_succ (b+1) (n+1)).symm

theorem doubled_smaller (b c q : Nat) (hb : 0 < b) (hbc : b<c)
    (hq : c≤q) : 2*b^q < c^q := by
  obtain ⟨n, rfl⟩ : ∃ n, q=n+1 := ⟨q-1, by omega⟩
  have hp : 0 < b^n := Nat.pow_pos hb
  have h := Nat.mul_lt_mul_of_pos_right (show b<n+1 by omega) hp
  have hh := binomial_first b n
  have h2 := Nat.pow_le_pow_left (show b+1≤c by omega) (n+1)
  have hprod : b*b^n = b^(n+1) := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [hprod] at h
  omega

theorem scaled_order (a b c t : Nat) (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (ht : 0<t) (he : a^(t*(a+b))+b^(t*(b+c))=c^(t*(c+a))) :
    (b<c ∧ c<a) ∨ (a<b ∧ b<c) := by
  have hA : 0<a^(t*(a+b)) := Nat.pow_pos ha
  have hB : 0<b^(t*(b+c)) := Nat.pow_pos hb
  have hC : 0<c^(t*(c+a)) := Nat.pow_pos hc
  have hbc : b<c := by
    by_cases h : b<c
    · exact h
    · exfalso
      have hbge : c≤b := by omega
      by_cases hab : a≤b
      · have h1 := Nat.pow_le_pow_left hbge (t*(c+a))
        have h2 := Nat.pow_le_pow_right hb (Nat.mul_le_mul_left t (show c+a≤b+c by omega))
        omega
      · have h1 := Nat.pow_le_pow_left (show c≤a by omega) (t*(c+a))
        have h2 := Nat.pow_le_pow_right ha (Nat.mul_le_mul_left t (show c+a≤a+b by omega))
        omega
  by_cases hab : a<b
  · exact Or.inr ⟨hab,hbc⟩
  · apply Or.inl
    refine ⟨hbc,?_⟩
    by_cases hn : c<a
    · exact hn
    · exfalso
      have hac : a≤c := by omega
      have hc2 : 2≤c := by omega
      have h1 := Nat.pow_le_pow_left hac (t*(a+b))
      have hgap : t*(a+b) < t*(c+a) := Nat.mul_lt_mul_of_pos_left (by omega) ht
      have h2 := Nat.pow_le_pow_right hc (show t*(a+b)≤t*(c+a)-1 by omega)
      have hh : c^(t*(c+a)-1)*c=c^(t*(c+a)) := by
        rw [← Nat.pow_succ]
        congr 1 <;> omega
      have h3 := Nat.mul_le_mul_left (c^(t*(c+a)-1)) hc2
      rw [hh] at h3
      have h4 : 2*a^(t*(a+b))≤c^(t*(c+a)) := by
        rw [Nat.mul_comm _ 2] at h3
        exact Nat.le_trans (Nat.mul_le_mul_left 2 (Nat.le_trans h1 h2)) h3
      have hq : c ≤ t*(b+c) := by
        have h := Nat.mul_le_mul_right (b+c) (show 1≤t by omega)
        simp only [Nat.one_mul] at h
        omega
      have h5 := doubled_smaller b c (t*(b+c)) hb hbc hq
      have h6 := Nat.pow_le_pow_right hc (Nat.mul_le_mul_left t (show b+c≤c+a by omega))
      omega

-- Exact interval-pruning logic used by the independent rectangle search.
-- P may be the floor of a scaled real phase. Real monotonicity and the
-- enclosure supply these hypotheses; no monotonicity of F is assumed.
theorem endpoint_filters (P F : Nat → Int) (lo m hi : Nat) (E D : Int)
    (hl : lo ≤ m) (hh : m ≤ hi)
    (mono : ∀ i j, i ≤ j → P i ≤ P j)
    (err : ∀ i, -E ≤ F i-P i ∧ F i-P i ≤ E)
    (near : -D ≤ P m ∧ P m ≤ D) :
    F lo ≤ E+D ∧ -(E+D) ≤ F hi := by
  have h1 := mono lo m hl
  have h2 := mono m hi hh
  have h3 := err lo
  have h4 := err hi
  omega

theorem gap_filter (l U V tauLo tauHi T : Int)
    (hlo : l*U-tauLo ≤ T) (hhi : -T ≤ l*V-tauHi) :
    tauHi-T ≤ l*V ∧ l*U ≤ tauLo+T := by omega

theorem rectangle_split (m lo hi mid : Nat) (hlo : lo ≤ m) (hhi : m ≤ hi) :
    (lo ≤ m ∧ m ≤ mid) ∨ (mid+1 ≤ m ∧ m ≤ hi) := by omega

-- Exact modular exponentiation, with structural recursion for kernel decide.
-- Only the six pairwise-coprime small listed cases need evaluation.
def mpow (a : Nat) : Nat → Nat → Nat
  | 0, modulus => 1 % modulus
  | n+1, modulus => (mpow a n modulus * (a%modulus)) % modulus

theorem mpow_correct (a n modulus : Nat) : mpow a n modulus = a^n % modulus := by
  induction n with
  | zero => simp [mpow]
  | succ n ih =>
    rw [mpow, ih, ← Nat.mul_mod, Nat.pow_succ]

abbrev Triple := Nat × Nat × Nat
-- (k,l,m), exhaustive candidates of the independent high-precision search.
def gaps : List Triple := [(1,1,3),(1,1,4),(1,1,5),(1,1,6),(1,1,7),(1,1,8),
    (8,6,8),(32,16,32),(128,48,128),(486,162,243),(2048,512,2048),
    (13122,2916,6561),(32768,6144,32768)]
def orientations : List Triple := gaps.flatMap (fun (k,l,m) => [(m+k,m-l,m),(m-l,m,m+k)])
def admissible (t : Nat) (x : Triple) : Bool :=
  let (a,b,c) := x
  Nat.gcd a b == 1 && Nat.gcd a c == 1 && Nat.gcd b c == 1 &&
  (mpow a (t*(a+b)) (2^64) + mpow b (t*(b+c)) (2^64)) % (2^64) ==
      mpow c (t*(c+a)) (2^64)

theorem reject_one : orientations.all (fun x => !admissible 1 x) = true := by decide
theorem reject_two : orientations.all (fun x => !admissible 2 x) = true := by decide

theorem true_equation_admissible (t a b c : Nat)
    (h1 : Nat.gcd a b=1) (h2 : Nat.gcd a c=1) (h3 : Nat.gcd b c=1)
    (he : a^(t*(a+b)) + b^(t*(b+c)) = c^(t*(c+a))) :
    admissible t (a,b,c) = true := by
  simp only [admissible, h1, h2, h3, beq_self_eq_true, Bool.true_and]
  rw [mpow_correct, mpow_correct, mpow_correct, ← Nat.add_mod, he]
  simp

theorem listed_rejection (t a b c : Nat) (ht : t=1 ∨ t=2)
    (hm : (a,b,c) ∈ orientations)
    (h1 : Nat.gcd a b=1) (h2 : Nat.gcd a c=1) (h3 : Nat.gcd b c=1) :
    a^(t*(a+b)) + b^(t*(b+c)) ≠ c^(t*(c+a)) := by
  intro he
  have had := true_equation_admissible t a b c h1 h2 h3 he
  rcases ht with rfl | rfl
  · have h := List.all_eq_true.mp reject_one (a,b,c) hm
    simp [had] at h
  · have h := List.all_eq_true.mp reject_two (a,b,c) hm
    simp [had] at h

#print axioms scaled_order
#print axioms endpoint_filters
#print axioms gap_filter
#print axioms rectangle_split
#print axioms mpow_correct
#print axioms reject_one
#print axioms reject_two
#print axioms true_equation_admissible
#print axioms listed_rejection
end Additive73
