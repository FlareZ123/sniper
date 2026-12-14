import Std

/-!
Independent structural continuant checks for the A108 denominator-counting proof.
Only Std is imported.  No finite samples or axioms stand in for the induction.

`wordPair` reads a chronological word: appending a digit a sends (p,q) to
(a*p-q,p).  Thus its final pair is exactly (K_m,K_(m-1)) in the manuscript.
The tridiagonal theorems use zero-based row indices: x i is its x_(i+1).
The final divisibility theorem connects the endpoint to two rational entries
whose common denominator is the integer L.
-/

namespace ContinuantWord44

def Digits (w : List Int) : Prop := ∀ a, a ∈ w → 2 ≤ a

-- Internal tail-first recursion; wordPair reverses the chronological input.
def reversePair : List Int → Int × Int
  | [] => (1, 0)
  | a :: w =>
      let p := reversePair w
      (a * p.1 - p.2, p.1)

def wordPair (w : List Int) : Int × Int := reversePair w.reverse

theorem wordPair_nil : wordPair [] = (1, 0) := rfl

theorem wordPair_append (w : List Int) (a : Int) :
    wordPair (w ++ [a]) =
      (a * (wordPair w).1 - (wordPair w).2, (wordPair w).1) := by
  simp [wordPair, reversePair]

theorem reversePair_bounds (w : List Int) :
    Digits w → 0 ≤ (reversePair w).2 ∧
      (reversePair w).2 < (reversePair w).1 := by
  induction w with
  | nil =>
      intro _
      decide
  | cons a w ih =>
      intro hw
      have ha : 2 ≤ a := hw a (by simp)
      have ht : Digits w := by
        intro b hb
        exact hw b (by simp [hb])
      obtain ⟨hq, hqp⟩ := ih ht
      have hp : 0 ≤ (reversePair w).1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right ha hp
      simp only [reversePair]
      constructor <;> omega

-- Uniqueness of the negative-continued-fraction digit; no division oracle.
theorem digit_unique (p q r a b : Int)
    (hq : 0 ≤ q) (hqp : q < p) (hr : 0 ≤ r) (hrp : r < p)
    (he : a * p - q = b * p - r) : a = b := by
  have hp : 0 ≤ p := by omega
  by_cases hab : a = b
  · exact hab
  have ht : a < b ∨ b < a := by omega
  cases ht with
  | inl h =>
      have hnext : a + 1 ≤ b := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hnext hp
      simp only [Int.add_mul, Int.one_mul] at hm
      omega
  | inr h =>
      have hnext : b + 1 ≤ a := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hnext hp
      simp only [Int.add_mul, Int.one_mul] at hm
      omega

theorem reversePair_injective (xs : List Int) :
    ∀ ys : List Int, Digits xs → Digits ys →
      reversePair xs = reversePair ys → xs = ys := by
  induction xs with
  | nil =>
      intro ys hx hy he
      cases ys with
      | nil => rfl
      | cons b ys =>
          have ht : Digits ys := by
            intro c hc
            exact hy c (by simp [hc])
          obtain ⟨hq, hp⟩ := reversePair_bounds ys ht
          have hs := congrArg Prod.snd he
          simp only [reversePair] at hs
          omega
  | cons a xs ih =>
      intro ys hx hy he
      have hxt : Digits xs := by
        intro c hc
        exact hx c (by simp [hc])
      obtain ⟨hxq, hxp⟩ := reversePair_bounds xs hxt
      cases ys with
      | nil =>
          have hs := congrArg Prod.snd he
          simp only [reversePair] at hs
          omega
      | cons b ys =>
          have hyt : Digits ys := by
            intro c hc
            exact hy c (by simp [hc])
          obtain ⟨hyq, hyp⟩ := reversePair_bounds ys hyt
          have hf := congrArg Prod.fst he
          have hs := congrArg Prod.snd he
          simp only [reversePair] at hf hs
          have hab : a = b := by
            apply digit_unique (reversePair xs).1 (reversePair xs).2
              (reversePair ys).2 a b hxq hxp hyq
            · simpa only [hs] using hyp
            · simpa only [hs] using hf
          subst b
          have hq : (reversePair xs).2 = (reversePair ys).2 := by
            rw [hs] at hf
            omega
          have hp : reversePair xs = reversePair ys := Prod.ext hs hq
          exact congrArg (fun w : List Int => a :: w) (ih ys hxt hyt hp)

theorem wordPair_injective (xs ys : List Int)
    (hx : Digits xs) (hy : Digits ys)
    (he : wordPair xs = wordPair ys) : xs = ys := by
  have hxr : Digits xs.reverse := by
    intro a ha
    exact hx a (by simpa using ha)
  have hyr : Digits ys.reverse := by
    intro a ha
    exact hy a (by simpa using ha)
  have h := reversePair_injective xs.reverse ys.reverse hxr hyr he
  have hh := congrArg List.reverse h
  simpa using hh

-- This is stronger than coprimality and avoids a library-specific gcd API.
theorem reversePair_bezout (w : List Int) :
    ∃ a b : Int, a * (reversePair w).1 + b * (reversePair w).2 = 1 := by
  induction w with
  | nil => exact ⟨1, 0, by decide⟩
  | cons c w ih =>
      obtain ⟨a, b, hab⟩ := ih
      refine ⟨-b, a + c * b, ?_⟩
      simp only [reversePair]
      grind

theorem wordPair_bezout (w : List Int) :
    ∃ a b : Int, a * (wordPair w).1 + b * (wordPair w).2 = 1 :=
  reversePair_bezout w.reverse

def continuant (w : Nat → Int) : Nat → Int
  | 0 => 1
  | 1 => w 0
  | i + 2 => w (i + 1) * continuant w (i + 1) - continuant w i

def alternating (c : Rat) : Nat → Rat
  | 0 => c
  | i + 1 => -alternating c i

theorem tridiagonal_step (p q d x y z c : Rat)
    (hp : p * x + q * y = c) (hx : x + d * y + z = 0) :
    (d * p - q) * y + p * z = -c := by
  have hx' : p * x + p * (d * y) + p * z = 0 := by
    simpa only [Rat.mul_add, Rat.mul_zero] using
      congrArg (fun t : Rat => p * t) hx
  have hcomm : (d * p) * y = p * (d * y) := by
    rw [Rat.mul_comm d p, Rat.mul_assoc]
  simp only [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul]
  rw [hcomm]
  grind

theorem tridiagonal_invariant (w : Nat → Int) (x : Nat → Rat) (c : Rat)
    (hfirst : (w 0 : Rat) * x 0 + x 1 = c) :
    ∀ m : Nat,
      (∀ i : Nat, i < m → x i + (w (i + 1) : Rat) * x (i + 1) + x (i + 2) = 0) →
      (continuant w (m + 1) : Rat) * x m +
        (continuant w m : Rat) * x (m + 1) = alternating c m := by
  intro m
  induction m with
  | zero =>
      intro _
      simpa only [continuant, alternating, Rat.intCast_one, Rat.one_mul] using hfirst
  | succ m ih =>
      intro hrows
      have hp := ih (fun i hi => hrows i (by omega))
      have hr := hrows m (by omega)
      have hh := tridiagonal_step (continuant w (m + 1) : Rat)
        (continuant w m : Rat) (w (m + 1) : Rat)
        (x m) (x (m + 1)) (x (m + 2)) (alternating c m) hp hr
      simpa only [continuant, Rat.intCast_sub, Rat.intCast_mul, alternating] using hh

theorem tridiagonal_endpoint (w : Nat → Int) (x : Nat → Rat) (c : Rat) (m : Nat)
    (hfirst : (w 0 : Rat) * x 0 + x 1 = c)
    (hrows : ∀ i : Nat, i < m → x i + (w (i + 1) : Rat) * x (i + 1) + x (i + 2) = 0)
    (hboundary : x (m + 1) = 0) :
    (continuant w (m + 1) : Rat) * x m = alternating c m := by
  simpa only [hboundary, Rat.mul_zero, Rat.add_zero] using
    tridiagonal_invariant w x c hfirst m hrows

theorem alternating_nonzero (c : Rat) (hc : c ≠ 0) (m : Nat) :
    alternating c m ≠ 0 := by
  induction m with
  | zero => exact hc
  | succ m ih =>
      simp only [alternating]
      grind

theorem tridiagonal_endpoint_nonzero (w : Nat → Int) (x : Nat → Rat) (c : Rat) (m : Nat)
    (hc : c ≠ 0)
    (hfirst : (w 0 : Rat) * x 0 + x 1 = c)
    (hrows : ∀ i : Nat, i < m → x i + (w (i + 1) : Rat) * x (i + 1) + x (i + 2) = 0)
    (hboundary : x (m + 1) = 0) : x m ≠ 0 := by
  have he := tridiagonal_endpoint w x c m hfirst hrows hboundary
  have hn := alternating_nonzero c hc m
  intro hz
  simp only [hz, Rat.mul_zero] at he
  exact hn he.symm

theorem alternating_third (m : Nat) :
    alternating ((1 : Rat) / 3) m = 1 / 3 ∨
      alternating ((1 : Rat) / 3) m = -(1 / 3) := by
  induction m with
  | zero => exact Or.inl rfl
  | succ m ih =>
      simp only [alternating]
      grind

theorem clears_difference_divides (d L a b : Int) (y z : Rat)
    (hy : (L : Rat) * y = (a : Rat))
    (hz : (L : Rat) * z = (b : Rat))
    (hunit : (d : Rat) * (y - z) = 1) : d ∣ L := by
  have hd : (L : Rat) * (y - z) = ((a - b : Int) : Rat) := by
    simp only [Rat.intCast_sub, Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg]
    rw [hy, hz]
  have hh : ((d * (a - b) : Int) : Rat) = (L : Rat) := by
    rw [Rat.intCast_mul, ← hd, ← Rat.mul_assoc,
      Rat.mul_comm (d : Rat) (L : Rat), Rat.mul_assoc, hunit, Rat.mul_one]
  exact ⟨a - b, (Rat.intCast_inj.mp hh).symm⟩

theorem clears_signed_difference_divides (d L a b : Int) (y z : Rat)
    (hy : (L : Rat) * y = (a : Rat))
    (hz : (L : Rat) * z = (b : Rat))
    (hunit : (d : Rat) * (y - z) = 1 ∨ (d : Rat) * (y - z) = -1) : d ∣ L := by
  cases hunit with
  | inl h => exact clears_difference_divides d L a b y z hy hz h
  | inr h =>
      have hrev : (d : Rat) * (z - y) = 1 := by
        rw [← Rat.neg_sub y z, Rat.mul_neg, h]
        decide
      exact clears_difference_divides d L b a z y hz hy hrev

theorem tridiagonal_entry_divides (w : Nat → Int) (x : Nat → Rat) (m : Nat)
    (hfirst : (w 0 : Rat) * x 0 + x 1 = 1 / 3)
    (hrows : ∀ i : Nat, i < m → x i + (w (i + 1) : Rat) * x (i + 1) + x (i + 2) = 0)
    (hboundary : x (m + 1) = 0)
    (L a b : Int) (y z : Rat)
    (hy : (L : Rat) * y = (a : Rat))
    (hz : (L : Rat) * z = (b : Rat))
    (hentry : x m = y - z) : 3 * continuant w (m + 1) ∣ L := by
  have he := tridiagonal_endpoint w x ((1 : Rat) / 3) m hfirst hrows hboundary
  rw [hentry] at he
  have hu : (((3 * continuant w (m + 1) : Int)) : Rat) * (y - z) = 1 ∨
      (((3 * continuant w (m + 1) : Int)) : Rat) * (y - z) = -1 := by
    rcases alternating_third m with hp | hn
    · left
      rw [Rat.intCast_mul, Rat.intCast_ofNat, Rat.mul_assoc, he, hp]
      decide
    · right
      rw [Rat.intCast_mul, Rat.intCast_ofNat, Rat.mul_assoc, he, hn]
      decide
  exact clears_signed_difference_divides (3 * continuant w (m + 1)) L a b y z hy hz hu

theorem common_factor_product (c p q L : Int)
    (hbez : ∃ a b : Int, a * p + b * q = 1)
    (hp : c * p ∣ L) (hq : c * q ∣ L) : c * p * q ∣ L := by
  obtain ⟨a, b, hab⟩ := hbez
  obtain ⟨r, hr⟩ := hp
  obtain ⟨s, hs⟩ := hq
  refine ⟨a * s + b * r, ?_⟩
  have hi : c * p * q * (a * s + b * r) =
      (a * p) * (c * q * s) + (b * q) * (c * p * r) := by grind
  rw [← hs, ← hr, ← Int.add_mul, hab, Int.one_mul] at hi
  exact hi.symm

theorem wordPair_common_denominator (w : List Int) (L : Int)
    (hp : 3 * (wordPair w).1 ∣ L) (hq : 3 * (wordPair w).2 ∣ L) :
    3 * (wordPair w).1 * (wordPair w).2 ∣ L :=
  common_factor_product 3 (wordPair w).1 (wordPair w).2 L (wordPair_bezout w) hp hq

#print axioms wordPair_append
#print axioms wordPair_injective
#print axioms wordPair_bezout
#print axioms tridiagonal_endpoint
#print axioms tridiagonal_endpoint_nonzero
#print axioms tridiagonal_entry_divides
#print axioms wordPair_common_denominator

end ContinuantWord44
