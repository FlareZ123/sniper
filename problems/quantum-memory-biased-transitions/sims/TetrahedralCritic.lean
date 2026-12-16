import Std

set_option warningAsError true

namespace TetrahedralCritic

-- The real Walsh-Hadamard constraints determine all four masses.
theorem equal_masses {F : Type} [Lean.Grind.Field F] [Lean.Grind.IsCharP F 0] (a b c d : F)
    (h0 : a + b + c + d = 1)
    (h1 : a + b - c - d = 0)
    (h2 : a - b + c - d = 0)
    (h3 : a - b - c + d = 0) :
    a = 1/4 ∧ b = 1/4 ∧ c = 1/4 ∧ d = 1/4 := by
  grind

-- In the rational span of the four normalized projectors the coefficient
-- vector is uniquely determined by the four signed block tests.
theorem independent_masses {F : Type} [Lean.Grind.Field F] [Lean.Grind.IsCharP F 0] (a b c d : F)
    (h0 : a + b + c + d = 0)
    (h1 : a + b - c - d = 0)
    (h2 : a - b + c - d = 0)
    (h3 : a - b - c + d = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  grind

-- Algebraic parameter identity in A52's compression calculation.
theorem compression_squared {F : Type} [Lean.Grind.CommRing F] (t r : F)
    (hr : r*r = 3) (ht : t*t = 8*r*t + 7) :
    12*(r+t)^2*(1+t^2) = (14*t^2-2)*(t^2+17) := by
  grind

-- Denominator-cleared real symmetric and imaginary compression equations.
-- The third is squared; the analytic argument checks both sides positive.
theorem compression_entries {F : Type} [Lean.Grind.Field F] [Lean.Grind.IsCharP F 0]
    (r t c s z : F) (hr : r*r = 3) (ht : t*t = 8*r*t + 7)
    (hc : c*c*(1+t*t) = 1) (hs : s=t*c) (hz : 15*z=14-16*c*c) :
    16*c*s+4*r-5*r*z=0 ∧ 8*(c*c-s*s)+15*z-6=0 ∧
    4*(r*c+s)^2=75*z*(1-z) := by
  grind

-- If finite recent contributions have even numerators and odd denominators,
-- a common odd denominator yields an even numerator.
def EvenNumerator (x : Int) : Prop := ∃ k : Int, x = 2*k

theorem even_sum (xs : List Int) (h : ∀ x ∈ xs, EvenNumerator x) :
    EvenNumerator xs.sum := by
  induction xs with
  | nil => exact ⟨0, by decide⟩
  | cons x xs ih =>
    obtain ⟨u, hu⟩ := h x (by simp)
    obtain ⟨v, hv⟩ := ih (fun y hy => h y (by simp [hy]))
    refine ⟨u+v, ?_⟩
    simp [hu, hv, List.sum_cons]
    omega

-- Clearing a common odd denominator in the scaled mass equation is impossible.
theorem missing_atom_parity (N k : Int) (xs : List Int)
    (hN : N % 2 = 1) (hx : ∀ x ∈ xs, EvenNumerator x)
    (he : N = xs.sum + 2*k) : False := by
  obtain ⟨u, hu⟩ := even_sum xs hx
  omega

-- The product of two odd denominators stays odd, while multiplying an even
-- numerator by any integer preserves parity.
theorem combine_odd_denominators (a b c d : Int)
    (hb : b % 2 = 1) (hd : d % 2 = 1)
    (ha : a % 2 = 0) (hc : c % 2 = 0) :
    (b*d) % 2 = 1 ∧ (a*d+c*b) % 2 = 0 := by
  simp [Int.mul_emod, Int.add_emod, hb, hd, ha, hc]

#print axioms equal_masses
#print axioms independent_masses
#print axioms compression_squared
#print axioms compression_entries
#print axioms even_sum
#print axioms missing_atom_parity
#print axioms combine_odd_denominators
end TetrahedralCritic
