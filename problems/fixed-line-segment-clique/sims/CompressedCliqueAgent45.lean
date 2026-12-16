import Std

/-! Exact ordered-sign lemmas used in the fixed-line segment-clique DP.
    Indices are in increasing coordinate order; integer evaluations suffice
    for order/sign statements (rational evaluations can be positively scaled).
    The geometry and the state counting are proved in the accompanying note. -/
namespace CompressedCliqueAgent45

abbrev Eval := Nat → Int

def Inc (f : Eval) : Prop := ∀ a b, a < b → f a < f b
def Dec (f : Eval) : Prop := ∀ a b, a < b → f b < f a
def WeakInc (f : Eval) : Prop := ∀ a b, a ≤ b → f a ≤ f b
def WeakDec (f : Eval) : Prop := ∀ a b, a ≤ b → f b ≤ f a

def Low (fs : List Eval) (x : Nat) : Prop := ∀ f ∈ fs, f x ≤ 0
def High (fs : List Eval) (x : Nat) : Prop := ∀ f ∈ fs, 0 ≤ f x

-- Opposite strict monotonicities imply that any Low and High points coincide.
theorem mixed_eq (fs : List Eval) (f g : Eval)
    (hf : f ∈ fs) (hg : g ∈ fs) (hi : Inc f) (hd : Dec g)
    (x y : Nat) (hx : Low fs x) (hy : High fs y) : x = y := by
  have hfx := hx f hf
  have hfy := hy f hf
  have hgx := hx g hg
  have hgy := hy g hg
  by_cases h : x < y
  · have := hd x y h
    omega
  · by_cases h2 : y < x
    · have := hi y x h2
      omega
    · omega

-- When both sign sets are nonempty, each is exactly the same singleton.
theorem mixed_singletons (fs : List Eval) (f g : Eval)
    (hf : f ∈ fs) (hg : g ∈ fs) (hi : Inc f) (hd : Dec g)
    (p q : Nat) (hp : Low fs p) (hq : High fs q) :
    ∀ x, (Low fs x ↔ x = p) ∧ (High fs x ↔ x = p) := by
  have hpq := mixed_eq fs f g hf hg hi hd p q hp hq
  subst q
  intro x
  constructor
  · constructor
    · intro hx
      exact mixed_eq fs f g hf hg hi hd x p hx hq
    · intro hx
      simpa [hx] using hp
  · constructor
    · intro hx
      exact (mixed_eq fs f g hf hg hi hd p x hp hx).symm
    · intro hx
      simpa [hx] using hq

-- On each line each affine evaluation is weakly monotone in some direction.
theorem low_interval (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakInc f ∨ WeakDec f)
    (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (ha : Low fs a) (hc : Low fs c) : Low fs b := by
  intro f hf
  rcases hm f hf with h | h
  · have h1 := h b c hbc
    have h2 := hc f hf
    omega
  · have h1 := h a b hab
    have h2 := ha f hf
    omega

theorem high_interval (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakInc f ∨ WeakDec f)
    (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (ha : High fs a) (hc : High fs c) : High fs b := by
  intro f hf
  rcases hm f hf with h | h
  · have h1 := h a b hab
    have h2 := ha f hf
    omega
  · have h1 := h b c hbc
    have h2 := hc f hf
    omega

-- With a common monotonicity direction the two sets are opposite rays.
theorem increasing_low_prefix (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakInc f) (a b : Nat) (h : a ≤ b)
    (hb : Low fs b) : Low fs a := by
  intro f hf
  have := hm f hf a b h
  have := hb f hf
  omega

theorem increasing_high_suffix (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakInc f) (a b : Nat) (h : a ≤ b)
    (ha : High fs a) : High fs b := by
  intro f hf
  have := hm f hf a b h
  have := ha f hf
  omega

theorem decreasing_low_suffix (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakDec f) (a b : Nat) (h : a ≤ b)
    (ha : Low fs a) : Low fs b := by
  intro f hf
  have := hm f hf a b h
  have := ha f hf
  omega

theorem decreasing_high_prefix (fs : List Eval)
    (hm : ∀ f ∈ fs, WeakDec f) (a b : Nat) (h : a ≤ b)
    (hb : High fs b) : High fs a := by
  intro f hf
  have := hm f hf a b h
  have := hb f hf
  omega

-- After passing a cover-line slope, only these two endpoint extrema matter.
theorem decreasing_lower_test (f : Eval) (hd : WeakDec f)
    (xs : List Nat) (m : Nat) (hm : m ∈ xs)
    (hmax : ∀ x ∈ xs, x ≤ m) :
    (∀ x ∈ xs, 0 ≤ f x) ↔ 0 ≤ f m := by
  constructor
  · intro h
    exact h m hm
  · intro h x hx
    have := hd x m (hmax x hx)
    omega

theorem decreasing_upper_test (f : Eval) (hd : WeakDec f)
    (xs : List Nat) (m : Nat) (hm : m ∈ xs)
    (hmin : ∀ x ∈ xs, m ≤ x) :
    (∀ x ∈ xs, f x ≤ 0) ↔ f m ≤ 0 := by
  constructor
  · intro h
    exact h m hm
  · intro h x hx
    have := hd m x (hmin x hx)
    omega

-- Same-cover support: other-support endpoints are already covered by the
-- crossing tests, so adding them to the interval test cannot change it.
theorem absorb_other_support {α : Type} (old : List α) (same : α → Prop)
    (good : α → Prop)
    (hother : ∀ s ∈ old, ¬ same s → good s) :
    (∀ s ∈ old, same s → good s) ↔ (∀ s ∈ old, good s) := by
  classical
  constructor
  · intro h s hs
    by_cases hsame : same s
    · exact h s hs hsame
    · exact hother s hs hsame
  · intro h s hs _
    exact h s hs

-- In the parallel-cover two-role case, any lower endpoint and upper
-- endpoint at the stabbing line must match. This forces a single point.
theorem opposite_roles_single_point (low high : List Nat) (p q : Nat)
    (hp : p ∈ low) (hq : q ∈ high)
    (hcross : ∀ x ∈ low, ∀ y ∈ high, x = y) :
    (∀ x ∈ low, x = p) ∧ (∀ y ∈ high, y = p) := by
  have hpq := hcross p hp q hq
  constructor
  · intro x hx
    exact (hcross x hx q hq).trans hpq.symm
  · intro y hy
    exact (hcross p hp y hy).symm

-- Generic suffix-independence of a deterministic signature transition.
def run {α σ : Type} (step : σ → α → Option σ) (s : σ) : List α → Option σ
  | [] => some s
  | a :: as => match step s a with
    | none => none
    | some t => run step t as

theorem signature_suffix {α σ : Type} (step : σ → α → Option σ)
    (sig : List α → σ) (good : List α → Prop)
    (hprefix : ∀ c a as, good (c ++ a :: as) → good (c ++ [a]))
    (take : ∀ c a, good c → good (c ++ [a]) →
      step (sig c) a = some (sig (c ++ [a])))
    (reject : ∀ c a, good c → ¬ good (c ++ [a]) →
      step (sig c) a = none)
    (c as : List α) (hc : good c) :
    run step (sig c) as = some (sig (c ++ as)) ↔ good (c ++ as) := by
  classical
  induction as generalizing c with
  | nil => simp [run, hc]
  | cons a as ih =>
    by_cases h : good (c ++ [a])
    · have hstep := take c a hc h
      simp only [run, hstep]
      have eq : (c ++ [a]) ++ as = c ++ a :: as := by simp
      rw [← eq]
      exact ih (c ++ [a]) h
    · have hstep := reject c a hc h
      simp only [run, hstep]
      constructor
      · intro hh
        cases hh
      · intro g
        exact False.elim (h (hprefix c a as g))

#print axioms mixed_eq
#print axioms mixed_singletons
#print axioms low_interval
#print axioms high_interval
#print axioms increasing_low_prefix
#print axioms increasing_high_suffix
#print axioms decreasing_low_suffix
#print axioms decreasing_high_prefix
#print axioms decreasing_lower_test
#print axioms decreasing_upper_test
#print axioms absorb_other_support
#print axioms opposite_roles_single_point
#print axioms signature_suffix
end CompressedCliqueAgent45
