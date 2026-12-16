import Std

set_option synthInstance.maxSize 512
set_option maxRecDepth 4096
set_option maxHeartbeats 0
/- Fin 3 encodes binding colors 0,1 and unrestricted color 2.
   These are the finite guard and accounting obligations in the analytic
   two-binding-quota cycle proof; graph extraction and literal routing are
   proved in the manuscript, not asserted as kernel-checked here. -/
namespace TwoBindingQuota28
abbrev Col := Fin 3

def tight (t0 t1 : Bool) (c : Col) : Bool :=
  if c = 0 then t0 else if c = 1 then t1 else false

def legal (t0 t1 : Bool) (a z : Col) : Bool :=
  (a == z) || !(tight t0 t1 z)

def chord (t0 t1 present : Bool) (a z q : Col) : Bool :=
  if present then legal t0 t1 q z else legal t0 t1 a q

def protectedLegal (t0 t1 last : Bool) (a z : Col) : Bool :=
  legal t0 t1 a z && (!last || (a != 2) || (z == 2))

-- Free labels can always enter, and same-color replacements are legal.
theorem free_incoming : ∀ (t0 t1 : Bool) (a : Col), legal t0 t1 a 2 = true := by decide

theorem same_color : ∀ (t0 t1 : Bool) (a : Col), legal t0 t1 a a = true := by decide

-- A blocked forward adjacent chord at a color change forces a third,
-- binding color; in particular a present chord cannot be blocked there.
theorem blocked_has_third : ∀ (t0 t1 present : Bool) (a z q : Col),
    a ≠ z → legal t0 t1 a z = true → chord t0 t1 present a z q = false →
    present = false ∧ q ≠ 2 ∧ q ≠ a ∧ q ≠ z := by decide

-- At most two binding colors: three consecutive blocked color-change
-- pivots are impossible. The local implication propagates a change to
-- the next slot, so a nonmonochromatic cyclic word has a legal chord.
theorem three_blocked_impossible (z a b c d : Col)
    (h1 : a ≠ z) (h2 : b ≠ 2 ∧ b ≠ a ∧ b ≠ z)
    (h3 : c ≠ 2 ∧ c ≠ b ∧ c ≠ a)
    (h4 : d ≠ 2 ∧ d ≠ c ∧ d ≠ b) : False := by
  have hn : ∀ (z a b c d : Col), a ≠ z →
      (b ≠ 2 ∧ b ≠ a ∧ b ≠ z) →
      (c ≠ 2 ∧ c ≠ b ∧ c ≠ a) →
      (d ≠ 2 ∧ d ≠ c ∧ d ≠ b) → False := by decide
  exact hn z a b c d h1 h2 h3 h4

-- Both crossed legal-graph transitions can fail only for the two
-- distinct monochromatic moves in a double-tight physical row.
theorem double_cross : ∀ (t0 t1 : Bool) (a b x y : Col),
    legal t0 t1 a x = true → legal t0 t1 b y = true →
    legal t0 t1 a y = false → legal t0 t1 b x = false →
    t0 = true ∧ t1 = true ∧ a = x ∧ b = y ∧ a ≠ b ∧ a ≠ 2 ∧ b ≠ 2 := by decide

-- At a positive-free pivot at most one binding color is tight. Even
-- with the extra endpoint rule forbidding last-free-label depletion,
-- two crossed transitions cannot both be forbidden.
theorem protected_cross : ∀ (t0 t1 last : Bool) (a b x y : Col),
    (t0 && t1) = false →
    protectedLegal t0 t1 last a x = true → protectedLegal t0 t1 last b y = true →
    protectedLegal t0 t1 last a y = true ∨ protectedLegal t0 t1 last b x = true := by decide

-- Exact color count: a positive unrestricted count excludes double
-- tightness when the caps sum to at least the row size.
theorem positive_not_double (n u v a b f : Nat)
    (hsize : a + b + f = n) (hcap : n ≤ u + v) (hf : 0 < f) :
    ¬ (a = u ∧ b = v) := by omega

theorem strict_not_double (n u v a b f : Nat)
    (hsize : a + b + f = n) (hcap : n < u + v) :
    ¬ (a = u ∧ b = v) := by omega

-- A protected pivot with one free label and a target having at least
-- one free label has enough missing free labels to pair every wrong
-- free label with its own color. Analogous tight-color pairing uses
-- the reversed inequality.
theorem protect_pair_count (common wrong missing target : Nat)
    (hx : common + wrong = 1) (hy : common + missing = target)
    (ht : 1 ≤ target) : wrong ≤ missing := by omega

theorem tight_pair_count (common wrong missing cap target : Nat)
    (hx : common + wrong = cap) (hy : common + missing = target)
    (ht : target ≤ cap) : missing ≤ wrong := by omega

-- Every forward adjacent chord divides into 2 and s-1 slots.
theorem adjacent_budget (s : Nat) (hs : 3 ≤ s) :
    (2-1) + ((s-1)-1) = s-1 := by omega

-- Exact cycle endpoints correct s memberships; at a protected row
-- there is at most one visit. Preactivation and activation therefore
-- cannot overspend the outside-pivot discrepancy budget.
theorem pivot_budget (w d s v : Nat) (_hw : s ≤ w) (hd : d ≤ w)
    (hv : v ≤ 1) (hvs : v ≤ s) (hvd : v ≤ d) (hout : s-v ≤ w-d) :
    (s-1) + ((w-s)-(d-v)) ≤ w-d := by omega

theorem sharp_budget (r k w d C : Nat) (_hk : 1 ≤ k)
    (hd : d ≤ w) (hc : d ≤ C) (hw : w-d ≤ r*(k-1)) :
    w-C ≤ r*(k-1) := by omega

#print axioms free_incoming
#print axioms same_color
#print axioms blocked_has_third
#print axioms three_blocked_impossible
#print axioms double_cross
#print axioms protected_cross
#print axioms positive_not_double
#print axioms strict_not_double
#print axioms protect_pair_count
#print axioms tight_pair_count
#print axioms adjacent_budget
#print axioms pivot_budget
#print axioms sharp_budget
end TwoBindingQuota28
