import Std
namespace StateWalk19

def bx (a b : Bool) : Bool := Bool.xor a b
def mul (a b : Bool) : Bool := a && b

-- p,q,r are values of an arbitrary scalar function at the three
-- abstract states P,Q,P+Q; no assumption r=p xor q is used.
theorem a_pullback : ∀ p q r u : Bool,
    bx (if u then r else q) (bx (mul u (bx q r)) (bx p r)) =
      bx (bx p q) r := by decide

theorem b_pullback : ∀ p q r v : Bool,
    bx (if v then q else p)
      (bx (bx q r) (mul v (bx (bx q r) (bx p r)))) =
      bx (bx p q) r := by decide

theorem c_pullback : ∀ p q r w : Bool,
    bx (if w then p else r)
      (bx (bx p r) (bx (bx q r) (mul w (bx p r)))) =
      bx (bx p q) r := by decide

theorem middle_increment : ∀ p q r : Bool,
    bx (bx q r) (bx p r) = bx p q := by decide

theorem cancel_increment : ∀ a b c d : Bool,
    a = c → bx a b = bx c d → b = d := by decide

-- The first coordinate value determines all other values along a walk
-- once the edge increments are fixed.
def sameIncrements {α : Type} (f g : α → Bool) (x : α) : List α → Prop
  | [] => True
  | y :: ys => bx (f x) (f y) = bx (g x) (g y) ∧ sameIncrements f g y ys

theorem path_injection {α : Type} (f g : α → Bool) (x : α) (ys : List α)
    (h₀ : f x = g x) (h : sameIncrements f g x ys) :
    ∀ z ∈ x :: ys, f z = g z := by
  induction ys generalizing x with
  | nil =>
    intro z hz
    simp at hz
    subst z
    exact h₀
  | cons y ys ih =>
    have hh : bx (f x) (f y) = bx (g x) (g y) ∧ sameIncrements f g y ys := h
    have hy := cancel_increment (f x) (f y) (g x) (g y) h₀ hh.1
    intro z hz
    simp only [List.mem_cons] at hz
    rcases hz with hzx | hz
    · subst z
      exact h₀
    · exact ih y hy hh.2 z (List.mem_cons.mpr hz)

-- Degenerate state multisets give zero external pairing for every F.
theorem repeated_zero : ∀ a : Bool, bx (bx false a) a = false := by decide
theorem repeated_zero_mid : ∀ a : Bool, bx (bx a false) a = false := by decide
theorem repeated_zero_last : ∀ a : Bool, bx (bx a a) false = false := by decide

-- Conversely, if three states are nonzero and pairwise distinct, the
-- indicator of the first gives external pairing one.
theorem separate_triangle {α : Type} [DecidableEq α] (zero p q r : α)
    (hp : p ≠ zero) (hpq : p ≠ q) (hpr : p ≠ r) :
    let f := fun x : α => decide (x = p)
    f zero = false ∧ bx (bx (f p) (f q)) (f r) = true := by
  dsimp
  have hz : zero ≠ p := Ne.symm hp
  have hq : q ≠ p := Ne.symm hpq
  have hr : r ≠ p := Ne.symm hpr
  simp [hz, hq, hr, bx]

-- Arithmetic of the three possible rank decompositions for k <= n+1.
theorem low_excess_cases (n d s k : Nat) (hn : n ≤ d)
    (h : d + s ≤ k) (hk : k ≤ n + 1) :
    (d = n ∧ s = 0) ∨ (d = n ∧ s = 1 ∧ k = n+1) ∨
      (d = n+1 ∧ s = 0 ∧ k = n+1) := by omega

theorem state_budget (n delta s t states : Nat)
    (h₂ : n-delta+t ≤ states)
    (h₃ : states ≤ n-delta+s) : t ≤ s := by omega

#print axioms a_pullback
#print axioms b_pullback
#print axioms c_pullback
#print axioms middle_increment
#print axioms cancel_increment
#print axioms path_injection
#print axioms repeated_zero
#print axioms repeated_zero_mid
#print axioms repeated_zero_last
#print axioms separate_triangle
#print axioms low_excess_cases
#print axioms state_budget
end StateWalk19
