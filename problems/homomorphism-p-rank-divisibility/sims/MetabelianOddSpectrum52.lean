import Std

/-! Arithmetic and Walsh-character lemmas for the odd-modulus cyclic spectrum.
The group-theoretic construction and Fourier inversion on finite abelian groups
are proved separately in the accompanying manuscript. -/
namespace MetabelianOddSpectrum52

-- A residue can avoid three specified values at a prime at least five.
theorem avoidThree (p a b c : Nat) (hp : 5 <= p) :
    ∃ x : Nat, x < p ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c := by
  by_cases h0 : 0 = a ∨ 0 = b ∨ 0 = c
  · by_cases h1 : 1 = a ∨ 1 = b ∨ 1 = c
    · by_cases h2 : 2 = a ∨ 2 = b ∨ 2 = c
      · refine ⟨3, by omega, ?_, ?_, ?_⟩ <;> omega
      · exact ⟨2, by omega, by omega, by omega, by omega⟩
    · exact ⟨1, by omega, by omega, by omega, by omega⟩
  · exact ⟨0, by omega, by omega, by omega, by omega⟩

theorem avoidTwo (p a b : Nat) (hp : 3 <= p) :
    ∃ x : Nat, x < p ∧ x ≠ a ∧ x ≠ b := by
  by_cases h0 : 0 = a ∨ 0 = b
  · by_cases h1 : 1 = a ∨ 1 = b
    · exact ⟨2, by omega, by omega, by omega⟩
    · exact ⟨1, by omega, by omega⟩
  · exact ⟨0, by omega, by omega⟩

-- Padding an F3 vector sum with opposite pairs and equal triples.
theorem pad23 (n : Nat) (hn : 2 <= n) :
    ∃ a b : Nat, n = 2*a + 3*b := by
  by_cases h : n % 2 = 0
  · exact ⟨n/2, 0, by omega⟩
  · exact ⟨(n-3)/2, 1, by omega⟩

-- First differences of the min(j,k) matrix, used to adjust ternary signs.
theorem minDiff (j k : Nat) :
    min (j+1) k - min j k = if j < k then 1 else 0 := by
  split <;> omega

def allBits : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (allBits n).map (false :: ·) ++ (allBits n).map (true :: ·)

def chi : List Bool → List Bool → Int
  | a::as, b::bs => (if a && b then -1 else 1) * chi as bs
  | _, _ => 1

def inner (n : Nat) (s t : List Bool) : Int :=
  ((allBits n).map (fun z => chi s z * chi t z)).sum

theorem sum_map_mul (f : α → Int) (xs : List α) (c : Int) :
    (xs.map (fun x => c * f x)).sum = c * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem sum_map_neg (f : α → Int) (xs : List α) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  simpa using sum_map_mul f xs (-1)

theorem inner_cons (n : Nat) (a b : Bool) (s t : List Bool) :
    inner (n+1) (a::s) (b::t) =
      if a = b then 2 * inner n s t else 0 := by
  unfold inner
  simp only [allBits, List.map_append, List.sum_append, List.map_map]
  cases a <;> cases b <;> simp [Function.comp_def, chi, Int.mul_neg, Int.neg_mul, sum_map_neg] <;> omega

theorem walshOrthogonal (n : Nat) (s t : List Bool)
    (hs : s.length = n) (ht : t.length = n) :
    inner n s t = if s = t then (2 : Int)^n else 0 := by
  induction n generalizing s t with
  | zero =>
    cases s <;> cases t <;> simp_all [inner, allBits, chi]
  | succ n ih =>
    cases s with
    | nil => simp at hs
    | cons a s =>
      cases t with
      | nil => simp at ht
      | cons b t =>
        simp only [List.length_cons, Nat.succ.injEq] at hs ht
        rw [inner_cons, ih s t hs ht]
        by_cases hab : a = b <;> by_cases hst : s = t <;>
          simp [hab, hst, Int.pow_succ, Int.mul_comm]

theorem powTwoModThree (n : Nat) :
    (2^n : Nat) % 3 = if n % 2 = 0 then 1 else 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod, ih]
    by_cases h : n % 2 = 0
    · have h' : (n+1) % 2 ≠ 0 := by omega
      simp [h,h']
    · have h' : (n+1) % 2 = 0 := by omega
      simp [h,h']

-- The coefficient of the last divisor in multiplication is the weighted
-- evaluation of all divisors of that order (the lcm/gcd pivot).
theorem divisorPivot (i d : Nat) (h : i ∣ d) (weight : Nat → Int) :
    Nat.lcm i d = d ∧ weight (Nat.gcd i d) = weight i := by
  exact ⟨Nat.lcm_eq_right h, congrArg weight (Nat.gcd_eq_left h)⟩

#print axioms avoidThree
#print axioms avoidTwo
#print axioms pad23
#print axioms minDiff
#print axioms walshOrthogonal
#print axioms powTwoModThree
#print axioms divisorPivot
end MetabelianOddSpectrum52
