import Std

set_option warningAsError true
set_option maxHeartbeats 1500000

namespace CardioidReview59

-- Actual nonempty rooted tree and its finite child forest.
mutual
  inductive Tree : Type
    | node : Forest → Tree
  inductive Forest : Type
    | nil : Forest
    | cons : Tree → Forest → Forest
end

-- Partition-function values by root inclusion/exclusion, with no division.
-- For a forest the pair is (product of child excluded counts,
-- product of child total counts).
mutual
  def part (lam : Rat) : Tree → Rat × Rat
    | .node fs => (lam*(products lam fs).1, (products lam fs).2)
  def products (lam : Rat) : Forest → Rat × Rat
    | .nil => (1, 1)
    | .cons t fs =>
      let p := part lam t
      let a := products lam fs
      (p.2*a.1, (p.1+p.2)*a.2)
end

def total (lam : Rat) (t : Tree) : Rat := (part lam t).1+(part lam t).2

-- Every subtree polynomial is nonzero.
mutual
  def safe (lam : Rat) : Tree → Prop
    | .node fs => total lam (.node fs) ≠ 0 ∧ forestSafe lam fs
  def forestSafe (lam : Rat) : Forest → Prop
    | .nil => True
    | .cons t fs => safe lam t ∧ forestSafe lam fs
end

theorem safe_total (lam : Rat) (t : Tree) (h : safe lam t) : total lam t ≠ 0 := by
  cases t with
  | node _ => exact h.1

theorem safe_excluded (lam : Rat) (t : Tree) (h : safe lam t) : (part lam t).2 ≠ 0 := by
  cases t with
  | node fs =>
    exact safe_prod_total lam fs h.2
where
  safe_prod_total (lam : Rat) (fs : Forest) (h : forestSafe lam fs) :
      (products lam fs).2 ≠ 0 := by
    cases fs with
    | nil => simp [products]
    | cons t fs =>
      have ht := safe_total lam t h.1
      have hf := safe_prod_total lam fs h.2
      change (part lam t).1+(part lam t).2 ≠ 0 at ht
      simp only [products]
      grind

theorem safe_product_excluded (lam : Rat) (fs : Forest) (h : forestSafe lam fs) :
    (products lam fs).1 ≠ 0 := by
  cases fs with
  | nil => simp [products]
  | cons t fs =>
    have ht := safe_excluded lam t h.1
    have hf := safe_product_excluded lam fs h.2
    simp only [products]
    grind

theorem safe_included (lam : Rat) (hl : lam ≠ 0) (t : Tree) (h : safe lam t) :
    (part lam t).1 ≠ 0 := by
  cases t with
  | node fs =>
    have hp := safe_product_excluded lam fs h.2
    simp only [part]
    grind

theorem safe_not_minus_one (lam : Rat) (t : Tree) (h : safe lam t) :
    (part lam t).1 ≠ -(part lam t).2 := by
  intro hz
  have ht := safe_total lam t h
  unfold total at ht
  grind

theorem omission_bridge (lam : Rat) (hl : lam ≠ 0) (t : Tree) (h : safe lam t) :
    (part lam t).1 ≠ 0 ∧ (part lam t).2 ≠ 0 ∧
    (part lam t).1 ≠ -(part lam t).2 := by
  exact ⟨safe_included lam hl t h, safe_excluded lam t h, safe_not_minus_one lam t h⟩

def prodOnePlus (r : Tree → Rat) : Forest → Rat
  | .nil => 1
  | .cons t fs => (1+r t)*prodOnePlus r fs

theorem product_identity (lam : Rat) (r : Tree → Rat) (fs : Forest)
    (hr : ∀ t, (part lam t).1=(part lam t).2*r t) :
    (products lam fs).2=(products lam fs).1*prodOnePlus r fs := by
  cases fs with
  | nil => simp [products, prodOnePlus]
  | cons t fs =>
    have ht := hr t
    have hf := product_identity lam r fs hr
    simp only [products, prodOnePlus]
    grind

theorem occupation_recursion (lam : Rat) (r : Tree → Rat) (fs : Forest)
    (hr : ∀ t, (part lam t).1=(part lam t).2*r t)
    (h : forestSafe lam fs) : r (.node fs)*prodOnePlus r fs=lam := by
  have he := safe_product_excluded lam fs h
  have hp := product_identity lam r fs hr
  have hn := hr (.node fs)
  simp only [part] at hn
  grind

-- Exact inward-disc inequality using squared norm of eta=x+iy.
-- This is the scalar comparison used after the uniform analytic scaling.
theorem inward_disk (s x y : Rat) (hs : 0 < s) (h : s*(x*x+y*y) < -2*x) :
    (1+s*x)*(1+s*x)+(s*y)*(s*y)<1 := by
  have h1 : s*(s*(x*x+y*y)) < s*(-2*x) := by
    exact Rat.mul_lt_mul_of_pos_left h hs
  grind

-- If the resonant multiplicity k is a positive multiple of ell, and
-- there is only one possible attracting cycle of period ell, k=ell.
-- The analytic splitting and critical-point theorem establish the bound.
theorem exact_resonance (ell k n : Nat) (_he : 0 < ell) (hn : 0 < n)
    (hk : k=ell*n) (hcap : k ≤ ell) : k=ell := by
  have hle : ell ≤ ell*n := Nat.le_mul_of_pos_right ell hn
  omega

#print axioms safe_total
#print axioms safe_excluded
#print axioms safe_product_excluded
#print axioms safe_included
#print axioms safe_not_minus_one
#print axioms omission_bridge
#print axioms product_identity
#print axioms occupation_recursion
#print axioms inward_disk
#print axioms exact_resonance

end CardioidReview59
