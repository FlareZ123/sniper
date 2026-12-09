import Std

namespace AUMoment10

-- Finite truth vectors, packed into naturals. n counts the coordinates.
def wt : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => wt n x + if x.testBit n then 1 else 0

def bil (n x y : Nat) : Nat := wt n (x &&& y) % 2

def quad (n x : Nat) : Nat := (wt n x / 2) % 2

theorem wt_zero (n : Nat) : wt n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [wt, ih]

theorem wt_xor (n x y : Nat) :
    wt n (x ^^^ y) + 2 * wt n (x &&& y) = wt n x + wt n y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [wt, Nat.testBit_xor, Nat.testBit_and]
    cases hx : x.testBit n <;> cases hy : y.testBit n <;> simp [hx, hy] at * <;> omega

theorem bil_xor (n x y z : Nat) :
    bil n (x ^^^ y) z = (bil n x z + bil n y z) % 2 := by
  unfold bil
  have h := wt_xor n (x &&& z) (y &&& z)
  have he : (x ^^^ y) &&& z = (x &&& z) ^^^ (y &&& z) := by
    apply Nat.eq_of_testBit_eq
    intro i
    simp [Nat.testBit_and, Nat.testBit_xor, Bool.and_xor_distrib_right]
  rw [he]
  omega

theorem bil_comm (n x y : Nat) : bil n x y = bil n y x := by
  simp [bil, Nat.and_comm]

theorem bil_zero (n x : Nat) : bil n 0 x = 0 := by simp [bil, wt_zero]

theorem bil_xor_right (n x y z : Nat) :
    bil n x (y ^^^ z) = (bil n x y + bil n x z) % 2 := by
  rw [bil_comm n x (y ^^^ z), bil_xor, bil_comm n y x, bil_comm n z x]

theorem even_xor (n x y : Nat) (hx : wt n x % 2 = 0) (hy : wt n y % 2 = 0) :
    wt n (x ^^^ y) % 2 = 0 := by have := wt_xor n x y; omega

theorem quad_xor (n x y : Nat) (hx : wt n x % 2 = 0) (hy : wt n y % 2 = 0) :
    quad n (x ^^^ y) = (quad n x + quad n y + bil n x y) % 2 := by
  unfold quad bil
  have he := even_xor n x y hx hy
  have hw := wt_xor n x y
  omega

theorem doubly_even_xor (n x y : Nat) (hx : wt n x % 4 = 0)
    (hy : wt n y % 4 = 0) (hb : bil n x y = 0) : wt n (x ^^^ y) % 4 = 0 := by
  unfold bil at hb
  have hw := wt_xor n x y
  omega

def addAll (xs : List Nat) : Nat := xs.foldr (· ^^^ ·) 0

theorem bil_addAll (n x : Nat) (xs : List Nat)
    (h : ∀ y ∈ xs, bil n x y = 0) : bil n x (addAll xs) = 0 := by
  induction xs with
  | nil => rw [bil_comm]; exact bil_zero n x
  | cons y ys ih =>
    change bil n x (y ^^^ addAll ys) = 0
    rw [bil_xor_right, h y (by simp), ih (fun z hz => h z (by simp [hz]))]

theorem doubly_even_span (n : Nat) (xs : List Nat)
    (hwt : ∀ x ∈ xs, wt n x % 4 = 0)
    (hbil : ∀ x ∈ xs, ∀ y ∈ xs, bil n x y = 0) : wt n (addAll xs) % 4 = 0 := by
  induction xs with
  | nil => simp [addAll, wt_zero]
  | cons x xs ih =>
    change wt n (x ^^^ addAll xs) % 4 = 0
    apply doubly_even_xor n x (addAll xs) (hwt x (by simp))
    · exact ih (fun y hy => hwt y (by simp [hy]))
        (fun y hy z hz => hbil y (by simp [hy]) z (by simp [hz]))
    · exact bil_addAll n x xs (fun y hy => hbil x (by simp) y (by simp [hy]))

-- Recursion on monomial masks: the truth vector of a monomial in n variables.
-- We only use the first 2^n bits, so no upper-bit side conditions are needed.
def mono : Nat → Nat → Nat
  | 0, _ => 1
  | n+1, m => let a := mono n m
              if m.testBit n then a <<< (2^n) else a ||| (a <<< (2^n))

theorem wt_congr (n x y : Nat)
    (h : ∀ i, i < n → x.testBit i = y.testBit i) : wt n x = wt n y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [wt, wt, h n (by omega), ih (fun i hi => h i (by omega))]

theorem wt_split (n k x : Nat) :
    wt (n+k) x = wt n x + wt k (x >>> n) := by
  induction k with
  | zero => simp [wt]
  | succ k ih =>
    rw [Nat.add_succ, wt, ih, wt, Nat.testBit_shiftRight]
    omega

theorem mono_high_zero (n m i : Nat) (h : 2^n ≤ i) : (mono n m).testBit i = false := by
  induction n generalizing i with
  | zero =>
    rw [mono, show (1 : Nat) = 2^0 by rfl, Nat.testBit_two_pow]
    simp at h
    simp [show 0 ≠ i by omega]
  | succ n ih =>
    simp only [mono]
    have h1 : 2^n ≤ i := by rw [Nat.pow_succ] at h; omega
    have h2 : 2^n ≤ i-2^n := by rw [Nat.pow_succ] at h; omega
    have h3 := ih i h1
    have h4 := ih (i-2^n) h2
    by_cases b : m.testBit n = true <;> simp [b, Nat.testBit_shiftLeft, Nat.testBit_or, h3, h4]

-- Correspondence with ordinary Boolean monomials, not merely a weight model.
theorem mono_truth (n m z : Nat) (hz : z < 2^n) :
    (mono n m).testBit z = true ↔ ∀ i, i < n → m.testBit i = true → z.testBit i = true := by
  induction n generalizing z with
  | zero =>
    have h : z = 0 := by simpa using hz
    subst z
    simp [mono]
  | succ n ih =>
    by_cases h : z < 2^n
    · have hbit := Nat.testBit_lt_two_pow h
      have hm := ih z h
      simp only [mono, Nat.testBit_shiftLeft, Nat.testBit_or]
      have hn : ¬ z ≥ 2^n := by omega
      cases hb : m.testBit n
      · simp [hb, hn, hm]
        constructor
        · intro H i hi hm'
          by_cases he : i = n
          · subst i; simp [hb] at hm'
          · exact H i (by omega) hm'
        · intro H i hi hm'
          exact H i (by omega) hm'
      · simp [hb, hn]
        exact ⟨n, by omega, hb, hbit⟩
    · have hge : 2^n ≤ z := by omega
      have hlow : z-2^n < 2^n := by rw [Nat.pow_succ] at hz; omega
      have hbit : z.testBit n = true := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt hge hz
      have hbits : ∀ i, i < n → (z-2^n).testBit i = z.testBit i := by
        intro i hi
        have hsum : z = 2^n + (z-2^n) := by omega
        exact (Nat.testBit_two_pow_add_gt hi (z-2^n)).symm.trans (congrArg (fun t : Nat => t.testBit i) hsum.symm)
      have hm := ih (z-2^n) hlow
      have hzero := mono_high_zero n m z hge
      simp only [mono, Nat.testBit_or, Nat.testBit_shiftLeft, hzero]
      have hg : decide (z ≥ 2^n) = true := by simp [hge]
      cases hb : m.testBit n <;> simp [hb, hg, hm, hzero] <;>
        constructor <;> intro H i hi hm'
      all_goals first
        | by_cases he : i = n
          · subst i; exact hbit
          · rw [← hbits i (by omega)]; exact H i (by omega) hm'
        | rw [hbits i hi]; exact H i (by omega) hm'

theorem mono_weight (n m : Nat) : wt (2^n) (mono n m) = 2^(n-wt n m) := by
  induction n with
  | zero => simp [mono, wt]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_two, wt_split]
    have hshift : wt (2^n) (mono n m <<< (2^n)) = 0 := by
      rw [← wt_zero (2^n)]
      apply wt_congr
      intro i hi
      simp [Nat.testBit_shiftLeft, show ¬ i ≥ 2^n by omega]
    have hlow : wt (2^n) (mono n m ||| (mono n m <<< (2^n))) = wt (2^n) (mono n m) := by
      apply wt_congr
      intro i hi
      simp [Nat.testBit_or, Nat.testBit_shiftLeft, show ¬ i ≥ 2^n by omega]
    have hright : wt (2^n) ((mono n m <<< (2^n)) >>> (2^n)) = wt (2^n) (mono n m) := by
      apply wt_congr
      intro i hi
      simp [Nat.testBit_shiftRight, Nat.testBit_shiftLeft]
    have hright2 : wt (2^n) ((mono n m ||| (mono n m <<< (2^n))) >>> (2^n)) = wt (2^n) (mono n m) := by
      apply wt_congr
      intro i hi
      simp [Nat.testBit_shiftRight, Nat.testBit_or, Nat.testBit_shiftLeft, mono_high_zero n m (2^n+i) (by omega)]
    have hbound : wt n m ≤ n := by
      clear ih hshift hlow hright hright2
      induction n with
      | zero => exact Nat.le_refl _
      | succ n ih => simp only [wt]; split <;> omega
    simp only [mono, wt]
    cases hb : m.testBit n
    · simp [hb, hlow, hright2, ih]
      have h : n+1-wt n m = n-wt n m+1 := by omega
      rw [h, Nat.pow_succ, Nat.mul_two]
    · simp [hb, hshift, hright, ih]

-- A product of two monomials is the monomial on the union of their masks.
theorem mono_inter (n m k : Nat) : mono n m &&& mono n k = mono n (m ||| k) := by
  induction n with
  | zero => simp [mono]
  | succ n ih =>
    apply Nat.eq_of_testBit_eq
    intro i
    have h := congrArg (fun x : Nat => x.testBit i) ih
    have h' := congrArg (fun x : Nat => x.testBit (i-2^n)) ih
    simp only [Nat.testBit_and] at h h'
    simp only [mono, Nat.testBit_or, Nat.testBit_and, Nat.testBit_shiftLeft]
    cases hm : m.testBit n <;> cases hk : k.testBit n <;>
      by_cases hi : i ≥ 2^n <;> simp [hm, hk, hi, h, h', mono_high_zero n m i, mono_high_zero n k i, mono_high_zero n (m ||| k) i]

theorem wt_le (n m : Nat) : wt n m ≤ n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih => simp only [wt]; split <;> omega

theorem wt_or_le (n m k : Nat) : wt n (m ||| k) ≤ wt n m + wt n k := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [wt, Nat.testBit_or]
    cases hm : m.testBit n <;> cases hk : k.testBit n <;> simp [hm,hk] at * <;> omega

theorem monomial_doubly_even (n m : Nat) (h : wt n m + 2 ≤ n) : wt (2^n) (mono n m) % 4 = 0 := by
  rw [mono_weight]
  have he : n-wt n m = (n-wt n m-2)+2 := by omega
  rw [he, Nat.pow_add]
  omega

theorem monomial_orthogonal (n m k : Nat) (h : wt n m + wt n k + 1 ≤ n) : bil (2^n) (mono n m) (mono n k) = 0 := by
  unfold bil
  rw [mono_inter, mono_weight]
  have hh := wt_or_le n m k
  have he : n-wt n (m ||| k) = (n-wt n (m ||| k)-1)+1 := by omega
  rw [he, Nat.pow_succ]
  omega

theorem reed_muller_doubly_even (n r : Nat) (h : 2*r+1 ≤ n) (hr : r+2 ≤ n)
    (ms : List Nat) (hm : ∀ m ∈ ms, wt n m ≤ r) :
    wt (2^n) (addAll (ms.map (mono n))) % 4 = 0 := by
  apply doubly_even_span
  · intro x hx
    obtain ⟨m, hm', rfl⟩ := List.mem_map.mp hx
    exact monomial_doubly_even n m (by have := hm m hm'; omega)
  · intro x hx y hy
    obtain ⟨m, hm', rfl⟩ := List.mem_map.mp hx
    obtain ⟨k, hk', rfl⟩ := List.mem_map.mp hy
    exact monomial_orthogonal n m k (by have := hm m hm'; have := hm k hk'; omega)

-- The exact identity underlying the quadratic coefficient construction.
-- Each even-weight vector has a quadratic value; the cross term is bil.
def crossSum (n x : Nat) (xs : List Nat) : Nat :=
  xs.foldr (fun y acc => (bil n x y + acc) % 2) 0

def quadraticExpansion (n : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => (quad n x + quadraticExpansion n xs + crossSum n x xs) % 2

theorem even_addAll (n : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, wt n x % 2 = 0) : wt n (addAll xs) % 2 = 0 := by
  induction xs with
  | nil => simp [addAll, wt_zero]
  | cons x xs ih =>
    change wt n (x ^^^ addAll xs) % 2 = 0
    exact even_xor n x (addAll xs) (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem crossSum_spec (n x : Nat) (xs : List Nat) :
    crossSum n x xs = bil n x (addAll xs) := by
  induction xs with
  | nil => rw [show addAll [] = 0 by rfl, bil_comm, bil_zero]; rfl
  | cons y ys ih =>
    change (bil n x y + crossSum n x ys) % 2 = bil n x (y ^^^ addAll ys)
    rw [bil_xor_right, ih]

theorem quadratic_expansion_sound (n : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, wt n x % 2 = 0) :
    quad n (addAll xs) = quadraticExpansion n xs := by
  induction xs with
  | nil => simp [addAll, quad, wt_zero, quadraticExpansion]
  | cons x xs ih =>
    change quad n (x ^^^ addAll xs) = (quad n x + quadraticExpansion n xs + crossSum n x xs) % 2
    rw [quad_xor n x (addAll xs) (h x (by simp))
      (even_addAll n xs (fun y hy => h y (by simp [hy]))),
      ih (fun y hy => h y (by simp [hy])), crossSum_spec]

#print axioms mono_truth
#print axioms reed_muller_doubly_even
#print axioms quadratic_expansion_sound

end AUMoment10
