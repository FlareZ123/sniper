import Std

namespace TerminalRectangle3

-- Counting predicates on a finite ambient enumeration. No cardinality
-- assumptions are hidden: the enumeration is to be chosen without repeats.
def cnt {α : Type} (xs : List α) (p : α → Bool) : Nat :=
  match xs with
  | [] => 0
  | x :: tail => (if p x then 1 else 0) + cnt tail p

theorem union_inter {α : Type} (xs : List α) (p q : α → Bool) :
    cnt xs p + cnt xs q = cnt xs (fun x => p x || q x) + cnt xs (fun x => p x && q x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [cnt, hp, hq] <;> omega

theorem cnt_mono {α : Type} (xs : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = true) : cnt xs p ≤ cnt xs q := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [cnt, hp, hq]
    · exact ih
    · omega
    · exact False.elim (Bool.noConfusion (hq.symm.trans (h x hp)))
    · omega

-- Actual finite intersection inequality, not an assumed inclusion-exclusion axiom.
theorem common_support {α : Type} (xs : List α) (f g z : α → Bool)
    (hf : ∀ x, f x = true → z x = true)
    (hg : ∀ x, g x = true → z x = true) :
    cnt xs f + cnt xs g ≤ cnt xs z + cnt xs (fun x => f x && g x) := by
  have hu : ∀ x, (f x || g x) = true → z x = true := by
    intro x h
    cases hfx : f x <;> cases hgx : g x <;> simp [hfx, hgx] at h
    · exact hg x hgx
    · exact hf x hfx
    · exact hf x hfx
  have hm := cnt_mono xs (fun x => f x || g x) z hu
  have hi := union_inter xs f g
  omega

-- Two translated good rows, each losing at most g elements of P.
theorem two_rows {α : Type} (xs : List α) (f₁ f₂ z : α → Bool)
    (p g : Nat) (hf₁ : ∀ x, f₁ x = true → z x = true)
    (hf₂ : ∀ x, f₂ x = true → z x = true)
    (hr₁ : p ≤ cnt xs f₁ + g) (hr₂ : p ≤ cnt xs f₂ + g) :
    2*p ≤ cnt xs z + cnt xs (fun x => f₁ x && f₂ x) + 2*g := by
  have hh := common_support xs f₁ f₂ z hf₁ hf₂
  omega

-- Two translated good columns, each having at least t points of Y.
theorem two_columns {α : Type} (xs : List α) (f₁ f₂ z : α → Bool)
    (t : Nat) (hf₁ : ∀ x, f₁ x = true → z x = true)
    (hf₂ : ∀ x, f₂ x = true → z x = true)
    (hc₁ : t ≤ cnt xs f₁) (hc₂ : t ≤ cnt xs f₂) :
    2*t ≤ cnt xs z + cnt xs (fun x => f₁ x && f₂ x) := by
  have hh := common_support xs f₁ f₂ z hf₁ hf₂
  omega

-- Exact cancellation: the row radius is independent of the number l
-- of B-to-B steps, since p+l+w=b and z+l+b+c<=s+lambda.
theorem row_radius (b c s ell p l w z lam g r : Nat)
    (hs : s + 1 = 2*b + c + ell)
    (hp : p+l+w=b) (hz : z+l+b+c≤s+lam)
    (hr : 2*p≤z+r+2*g) :
    p+1≤r+ell+w+lam+2*g := by omega

theorem column_radius (t y z h l lam j r : Nat)
    (hy : y≤t+j) (hz : z+l≤t+h+lam) (hr : 2*t≤z+r) :
    y+l≤r+j+h+lam := by omega

-- If an iterated row near-period has correlation greater than the global
-- mixed-direction B-correlation cap, it cannot be a mixed direction.
theorem row_avoid (p radius cap rP rB : Nat)
    (hnear : p≤rP+radius) (hsub : rP≤rB)
    (hlarge : p>radius+cap) : rB>cap := by omega

theorem column_avoid (y radius g rY rC : Nat)
    (hnear : y≤rY+radius) (hsub : rY≤rC)
    (hlarge : y>radius+g) : rC>g := by omega

end TerminalRectangle3

#print axioms TerminalRectangle3.union_inter
#print axioms TerminalRectangle3.cnt_mono
#print axioms TerminalRectangle3.common_support
#print axioms TerminalRectangle3.two_rows
#print axioms TerminalRectangle3.two_columns
#print axioms TerminalRectangle3.row_radius
#print axioms TerminalRectangle3.column_radius
#print axioms TerminalRectangle3.row_avoid
#print axioms TerminalRectangle3.column_avoid
