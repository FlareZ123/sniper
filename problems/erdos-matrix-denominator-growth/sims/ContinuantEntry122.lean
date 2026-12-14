import Std

/-!
Universal noncancellation certificate for the twin-path construction of Agent108.
All path potentials and matrix entries below are actual Lean rationals. A common
denominator means that multiplication makes every matrix entry an integer.
This file does not formalize the support graph, positivity, or asymptotic count.
-/
namespace ContinuantEntry122

def continuant (w : Nat → Int) : Nat → Int
  | 0 => 1
  | 1 => w 0
  | n+2 => w (n+1) * continuant w (n+1) - continuant w n

def alternating : Nat → Int
  | 0 => 1
  | n+1 => -alternating n

theorem alternating_unit (n : Nat) : alternating n = 1 ∨ alternating n = -1 := by
  induction n with
  | zero => simp [alternating]
  | succ n ih =>
    simp only [alternating]
    rcases ih with h | h <;> simp [h]

theorem consecutive_coprime (w : Nat → Int) (n : Nat) :
    Int.gcd (continuant w (n+1)) (continuant w n) = 1 := by
  induction n with
  | zero => simp [continuant]
  | succ n ih =>
    change Int.gcd (w (n+1) * continuant w (n+1) - continuant w n)
      (continuant w (n+1)) = 1
    rw [Int.gcd_mul_right_sub_left, Int.gcd_comm]
    exact ih

theorem continuant_growth (w : Nat → Int) (hw : ∀ i, 2 ≤ w i) (n : Nat) :
    0 < continuant w n ∧ continuant w n < continuant w (n+1) := by
  induction n with
  | zero =>
    simp only [continuant]
    have h := hw 0
    omega
  | succ n ih =>
    have hpos : 0 < continuant w (n+1) := by omega
    have hp := Int.mul_le_mul_of_nonneg_right (hw (n+1)) (Int.le_of_lt hpos)
    change 0 < continuant w (n+1) ∧
      continuant w (n+1) < w (n+1)*continuant w (n+1)-continuant w n
    omega

/-- Source propagation along an arbitrary finite tridiagonal rational path. -/
theorem path_identity (w : Nat → Int) (m : Nat) (x : Nat → Rat)
    (hs : (w 0 : Rat) * x 0 + x 1 = 1/3)
    (hr : ∀ i, i+1 < m → x i + (w (i+1) : Rat) * x (i+1) + x (i+2) = 0)
    (i : Nat) (hi : i < m) :
    (continuant w (i+1) : Rat) * x i +
      (continuant w i : Rat) * x (i+1) = (alternating i : Rat)/3 := by
  induction i with
  | zero => simpa [continuant, alternating] using hs
  | succ i ih =>
    have hp := ih (by omega)
    have hn := hr i (by omega)
    change ((w (i+1) * continuant w (i+1) - continuant w i : Int) : Rat) * x (i+1) +
      (continuant w (i+1) : Rat) * x (i+2) = ((-alternating i : Int) : Rat)/3
    simp only [Rat.intCast_sub, Rat.intCast_mul, Rat.intCast_neg]
    grind

theorem endpoint_identity (w : Nat → Int) (m : Nat) (hm : 0 < m) (x : Nat → Rat)
    (hs : (w 0 : Rat) * x 0 + x 1 = 1/3)
    (hr : ∀ i, i+1 < m → x i + (w (i+1) : Rat) * x (i+1) + x (i+2) = 0)
    (hb : x m = 0) :
    3 * (continuant w m : Rat) * x (m-1) = (alternating (m-1) : Rat) := by
  have h := path_identity w m x hs hr (m-1) (by omega)
  have he : m-1+1 = m := by omega
  rw [he, hb] at h
  grind

/-- A source of one third survives in the actual endpoint difference. -/
theorem twin_endpoint_identity (w : Nat → Int) (m : Nat) (hm : 0 < m)
    (a b shared : Nat → Rat)
    (ha0 : (w 0 : Rat)*a 0 + a 1 + shared 0 = 2/3)
    (hb0 : (w 0 : Rat)*b 0 + b 1 + shared 0 = 1)
    (ha : ∀ i, i+1 < m → a i + (w (i+1) : Rat)*a (i+1) + a (i+2) + shared (i+1) = 1)
    (hb : ∀ i, i+1 < m → b i + (w (i+1) : Rat)*b (i+1) + b (i+2) + shared (i+1) = 1)
    (hab : a m = 0) (hbb : b m = 0) :
    3 * (continuant w m : Rat) * (b (m-1) - a (m-1)) =
      (alternating (m-1) : Rat) := by
  apply endpoint_identity w m hm (fun i => b i - a i)
  · grind
  · intro i hi
    have h1 := ha i hi
    have h2 := hb i hi
    grind
  · simp only [hab, hbb]
    grind

def CommonDenominator {R C : Type} (E : R → C → Rat) (L : Nat) : Prop :=
  ∀ i j, ∃ k : Int, (L : Rat) * E i j = (k : Rat)

/-- An actual entry difference with numerator ±1 forces divisibility; determinants
alone would not imply this statement. -/
theorem denominator_of_entry_difference {R C : Type}
    (E : R → C → Rat) (L : Nat) (hL : CommonDenominator E L)
    (i j : R) (c : C) (K s : Int) (hs : s = 1 ∨ s = -1)
    (h : 3 * (K : Rat) * (E i c - E j c) = (s : Rat)) :
    3 * K.natAbs ∣ L := by
  obtain ⟨a, ha⟩ := hL i c
  obtain ⟨b, hb⟩ := hL j c
  have hi : (3*K) * (a-b) = (L : Int) * s := by
    apply Rat.intCast_inj.mp
    simp only [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_natCast]
    grind
  have hd : (3*K) ∣ (L : Int) := by
    rcases hs with hs | hs
    · refine ⟨a-b, ?_⟩
      grind
    · refine ⟨b-a, ?_⟩
      grind
  have hn := Int.ofNat_dvd_right.mp hd
  simpa [Int.natAbs_mul] using hn

/-- Generic bridge from two literal path margin systems and a common anchor entry
to the common denominator of an arbitrary rational matrix. -/
theorem twin_path_denominator {R C : Type}
    (E : R → C → Rat) (L : Nat) (hL : CommonDenominator E L)
    (w : Nat → Int) (m : Nat) (hm : 0 < m) (a b shared : Nat → Rat)
    (ha0 : (w 0 : Rat)*a 0 + a 1 + shared 0 = 2/3)
    (hb0 : (w 0 : Rat)*b 0 + b 1 + shared 0 = 1)
    (ha : ∀ i, i+1 < m → a i + (w (i+1) : Rat)*a (i+1) + a (i+2) + shared (i+1) = 1)
    (hb : ∀ i, i+1 < m → b i + (w (i+1) : Rat)*b (i+1) + b (i+2) + shared (i+1) = 1)
    (hab : a m = 0) (hbb : b m = 0)
    (i j : R) (c : C) (v : Rat)
    (heB : E i c = b (m-1) + v) (heA : E j c = a (m-1) + v) :
    3 * (continuant w m).natAbs ∣ L := by
  apply denominator_of_entry_difference E L hL i j c
    (continuant w m) (alternating (m-1)) (alternating_unit _)
  rw [heB, heA]
  have h := twin_endpoint_identity w m hm a b shared ha0 hb0 ha hb hab hbb
  grind

theorem common_factor_product {a b L : Nat} (hc : Nat.Coprime a b)
    (ha : 3*a ∣ L) (hb : 3*b ∣ L) : 3*a*b ∣ L := by
  obtain ⟨q, hq⟩ := Nat.dvd_trans (Nat.dvd_mul_right 3 a) ha
  have hqa : a ∣ q := Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 3) (by simpa [hq] using ha)
  have hqb : b ∣ q := Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 3) (by simpa [hq] using hb)
  obtain ⟨k, hk⟩ := hc.mul_dvd_of_dvd_of_dvd hqa hqb
  refine ⟨k, ?_⟩
  simp only [hq, hk, Nat.mul_assoc]

theorem consecutive_product_denominator (w : Nat → Int) (m : Nat) (L : Nat)
    (hm : 0 < m)
    (ha : 3*(continuant w m).natAbs ∣ L)
    (hb : 3*(continuant w (m-1)).natAbs ∣ L) :
    3*(continuant w m).natAbs*(continuant w (m-1)).natAbs ∣ L := by
  apply common_factor_product ?_ ha hb
  have h := consecutive_coprime w (m-1)
  have he : m-1+1 = m := by omega
  rw [he] at h
  exact h

#print axioms alternating_unit
#print axioms consecutive_coprime
#print axioms continuant_growth
#print axioms path_identity
#print axioms endpoint_identity
#print axioms twin_endpoint_identity
#print axioms denominator_of_entry_difference
#print axioms twin_path_denominator
#print axioms common_factor_product
#print axioms consecutive_product_denominator

end ContinuantEntry122
