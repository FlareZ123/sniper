import Std

/-! Algebraic core of Agent 46's integer rational Bernstein bound.
    No analytic inequalities are claimed to be formalized. -/
namespace IntegerRationalCore

abbrev Atom := Rat × Rat

def den : List Atom → Rat
  | [] => 1
  | (_, q) :: xs => q * den xs

def num : List Atom → Rat
  | [] => 0
  | (c, q) :: xs => c * den xs + q * num xs

def value : List Atom → Rat
  | [] => 0
  | (c, q) :: xs => c / q + value xs

theorem common_denominator (xs : List Atom)
    (h : ∀ a ∈ xs, a.2 ≠ 0) : num xs = den xs * value xs := by
  induction xs with
  | nil => simp [num, den, value]
  | cons a xs ih =>
    obtain ⟨c,q⟩ := a
    have hq : q ≠ 0 := h (c,q) (by simp)
    have ht : ∀ a ∈ xs, a.2 ≠ 0 := by
      intro a ha
      exact h a (by simp [ha])
    simp only [num, den, value, ih ht]
    have hc : c / q * q = c := Rat.div_mul_cancel hq
    calc
      c * den xs + q * (den xs * value xs) =
          q * den xs * (c / q) + q * den xs * value xs := by
            have hh : q * den xs * (c / q) = (c / q * q) * den xs := by
              rw [Rat.mul_comm (q * den xs) (c / q), ← Rat.mul_assoc]
            rw [hh, hc, Rat.mul_assoc q (den xs) (value xs)]
      _ = q * den xs * (c / q + value xs) := by rw [Rat.mul_add]

/-! Exponent-list representations ignore coefficients; cancellation can
    only remove terms.  Products concatenate all pairwise exponent sums. -/

def expProd (a b : List Int) : List Int :=
  a.flatMap (fun x => b.map (fun y => x+y))

def expPow (a : List Int) : Nat → List Int
  | 0 => [0]
  | n+1 => expProd a (expPow a n)

def shift (k : Int) (a : List Int) := a.map (k+·)

theorem expProd_bounds (a b : List Int) (l u l' u' : Int)
    (ha : ∀ x ∈ a, l ≤ x ∧ x ≤ u) (hb : ∀ y ∈ b, l' ≤ y ∧ y ≤ u') :
    ∀ z ∈ expProd a b, l+l' ≤ z ∧ z ≤ u+u' := by
  intro z hz
  obtain ⟨x,hx,hh⟩ := List.mem_flatMap.mp hz
  obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hh
  exact ⟨Int.add_le_add (ha x hx).1 (hb y hy).1,
         Int.add_le_add (ha x hx).2 (hb y hy).2⟩

theorem expPow_bounds (a : List Int) (l u : Int)
    (ha : ∀ x ∈ a, l ≤ x ∧ x ≤ u) (n : Nat) :
    ∀ z ∈ expPow a n, (n:Int)*l ≤ z ∧ z ≤ (n:Int)*u := by
  induction n with
  | zero => simp [expPow]
  | succ n ih =>
    intro z hz
    have h := expProd_bounds a (expPow a n) l u ((n:Int)*l) ((n:Int)*u) ha ih z hz
    have hn : ((n+1 : Nat):Int) = (n:Int)+1 := by omega
    change ((n+1 : Nat):Int)*l ≤ z ∧ z ≤ ((n+1 : Nat):Int)*u
    rw [hn, Int.add_mul, Int.add_mul, Int.one_mul, Int.one_mul]
    constructor <;> omega

/-! Multiplying any N truncated power series in z^{-1} and shifting by
    z^{-2N} never introduces an exponent larger than -2N. -/

theorem exterior_support (N : Nat) (a : List Int) (l : Int)
    (ha : ∀ x ∈ a, l ≤ x ∧ x ≤ 0) :
    ∀ z ∈ shift (-2*(N:Int)) (expPow a N), z ≤ -2*(N:Int) := by
  intro z hz
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
  have h := (expPow_bounds a l 0 ha N x hx).2
  simp at h
  omega

theorem interior_support (N : Nat) (a : List Int) (u : Int)
    (ha : ∀ x ∈ a, 0 ≤ x ∧ x ≤ u) :
    ∀ z ∈ expPow a N, 0 ≤ z := by
  intro z hz
  simpa using (expPow_bounds a 0 u ha N z hz).1

theorem annular_gap (N : Nat) (a b : List Int)
    (ha : ∀ x ∈ a, x ≤ -2*(N:Int)) (hb : ∀ x ∈ b, 0 ≤ x) :
    ∀ z ∈ a ++ b, z ≤ -2*(N:Int) ∨ 0 ≤ z := by
  intro z hz
  rcases List.mem_append.mp hz with h | h
  · exact Or.inl (ha z h)
  · exact Or.inr (hb z h)

theorem no_intermediate_exponent (N : Nat) (a b : List Int)
    (ha : ∀ x ∈ a, x ≤ -2*(N:Int)) (hb : ∀ x ∈ b, 0 ≤ x)
    (j : Int) (h1 : -2*(N:Int) < j) (h2 : j < 0) : j ∉ a ++ b := by
  intro hj
  rcases annular_gap N a b ha hb j hj with h | h <;> omega

#print axioms common_denominator
#print axioms expProd_bounds
#print axioms expPow_bounds
#print axioms exterior_support
#print axioms interior_support
#print axioms annular_gap
#print axioms no_intermediate_exponent
end IntegerRationalCore
