import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace MittagLeffler114

-- The (n+1)-fold fractional convolution has C(n,k) terms of total index k.
def comp : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | n+1, k+1 => comp n (k+1) + comp (n+1) k
termination_by n k => n+k

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def cumsum (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k+1 => cumsum f k + f (k+1)

theorem comp_zero (n : Nat) : comp n 0 = 1 := by
  cases n <;> rw [comp]

theorem comp_convolution (n k : Nat) :
    cumsum (comp n) k = comp (n+1) k := by
  induction k with
  | zero => rw [cumsum, comp_zero, comp_zero]
  | succ k ih => rw [cumsum, ih, comp]; ac_rfl

-- Cleared factorial identity, avoiding any division or rounding.
theorem comp_factorial (n k : Nat) :
    comp n k * fact n * fact k = fact (n+k) := by
  induction n generalizing k with
  | zero => simp [comp, fact]
  | succ n ih =>
    induction k with
    | zero => simp [comp_zero, fact]
    | succ k jk =>
      rw [comp]
      have h1 := ih (k+1)
      have h2 := jk
      -- Both previous coefficients have the same total index n+k+1.
      have e : n+1+k = n+(k+1) := by omega
      rw [e] at h2
      have hA :
          comp n (k+1) * fact (n+1) * fact (k+1) =
            (n+1) * fact (n+(k+1)) := by
        change comp n (k+1) * ((n+1)*fact n) * fact (k+1) = _
        rw [← h1]
        ac_rfl
      have hB :
          comp (n+1) k * fact (n+1) * fact (k+1) =
            (k+1) * fact (n+(k+1)) := by
        change comp (n+1) k * fact (n+1) * ((k+1)*fact k) = _
        rw [← h2]
        ac_rfl
      rw [Nat.add_mul, Nat.add_mul, hA, hB]
      rw [← Nat.add_mul]
      have e2 : n+1+(k+1) = n+(k+1)+1 := by omega
      rw [e2, fact]

-- Abstract pole-cut jet identities.  J = G''+w^2 G.
variable {K : Type} [Field K]

theorem triple_forces_crossing (g0 g1 g2 g3 j0 j1 w : K)
    (hj0 : j0 = g2+w*w*g0) (hj1 : j1 = g3+w*w*g1)
    (h0 : g0 = 0) (h1 : g1 = 0) (h2 : g2 = 0) :
    j0 = 0 ∧ g3 = j1 := by
  grind

theorem fourth_forces_stationary (g0 g1 g2 g3 j0 j1 w : K)
    (hj0 : j0 = g2+w*w*g0) (hj1 : j1 = g3+w*w*g1)
    (h0 : g0 = 0) (h1 : g1 = 0) (h2 : g2 = 0) (h3 : g3 = 0) :
    j0 = 0 ∧ j1 = 0 := by
  grind

-- Applying D+(u0+c) to the cut multiplies its integrand by u0-u.
theorem signed_cut_multiplier (u u0 c density : K) :
    (-(u+c))*density + (u0+c)*density = (u0-u)*density := by grind

theorem signed_cut_jet (J Jprime u0 c value : K)
    (h : Jprime+(u0+c)*J = value) (hz : J = 0) :
    Jprime = value := by grind

#print axioms comp_convolution
#print axioms comp_factorial
#print axioms triple_forces_crossing
#print axioms fourth_forces_stationary
#print axioms signed_cut_multiplier
#print axioms signed_cut_jet
end MittagLeffler114
