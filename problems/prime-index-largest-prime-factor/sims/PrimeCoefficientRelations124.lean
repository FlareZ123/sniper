import Std

namespace PrimeCoefficientRelations124

/-- Congruence products, with the sign retained explicitly. -/
theorem dvd_mul_sub_mul {d a b s t : Int}
    (ha : d ∣ a - s) (hb : d ∣ b - t) : d ∣ a*b - s*t := by
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, hv⟩ := hb
  refine ⟨a*v + t*u, ?_⟩
  grind

def indexSum : List (Nat × Int) → Nat
  | [] => 0
  | (n, _) :: xs => n + indexSum xs

def coeffProd : List (Nat × Int) → Int
  | [] => 1
  | (_, a) :: xs => a * coeffProd xs

def signProd : List (Nat × Int) → Int
  | [] => 1
  | _ :: xs => - signProd xs

/-- Multiply any finite list of input congruences, allowing repeated indices. -/
theorem product_congruence (d : Int) (xs : List (Nat × Int))
    (h : ∀ a ∈ xs, d ∣ 2^a.1 * a.2 + 1) :
    d ∣ 2^(indexSum xs) * coeffProd xs - signProd xs := by
  induction xs with
  | nil => simp [indexSum, coeffProd, signProd]
  | cons a xs ih =>
    obtain ⟨n, p⟩ := a
    have h1 : d ∣ 2^n * p - (-1 : Int) := by simpa using h (n,p) (by simp)
    have h2 := ih (fun a ha => h a (by simp [ha]))
    have hh := dvd_mul_sub_mul h1 h2
    simp only [indexSum, coeffProd, signProd, Int.pow_add]
    have heq : 2^n * p * (2^indexSum xs * coeffProd xs) - (-1) * signProd xs = 2^n * 2^indexSum xs * (p * coeffProd xs) - -signProd xs := by grind
    rw [← heq]
    exact hh

theorem signProd_unit (xs : List (Nat × Int)) : signProd xs = 1 ∨ signProd xs = -1 := by
  induction xs with
  | nil => simp [signProd]
  | cons a xs ih =>
    simp only [signProd]
    rcases ih with h | h <;> simp [h]

/-- Same exponent and sign cancel without inverting anything. -/
theorem equal_exponent_cancel {d x p q s : Int}
    (hp : d ∣ x*p - s) (hq : d ∣ x*q - s)
    (hs : s = 1 ∨ s = -1) : d ∣ p-q := by
  obtain ⟨u, hu⟩ := hp
  obtain ⟨v, hv⟩ := hq
  rcases hs with hs | hs
  · subst s
    refine ⟨q*u - p*v, ?_⟩
    grind
  · subst s
    refine ⟨p*v - q*u, ?_⟩
    grind

/-- The arithmetic kernel of the multiplicative relation obstruction. -/
theorem same_sum_relation (d : Int) (xs ys : List (Nat × Int))
    (hx : ∀ a ∈ xs, d ∣ 2^a.1 * a.2 + 1)
    (hy : ∀ a ∈ ys, d ∣ 2^a.1 * a.2 + 1)
    (hsum : indexSum xs = indexSum ys) (hsign : signProd xs = signProd ys) :
    d ∣ coeffProd xs - coeffProd ys := by
  have h1 := product_congruence d xs hx
  have h2 := product_congruence d ys hy
  rw [← hsum, ← hsign] at h2
  exact equal_exponent_cancel h1 h2 (signProd_unit xs)

#print axioms dvd_mul_sub_mul
#print axioms product_congruence
#print axioms signProd_unit
#print axioms equal_exponent_cancel
#print axioms same_sum_relation

end PrimeCoefficientRelations124
