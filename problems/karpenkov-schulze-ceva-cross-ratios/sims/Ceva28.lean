import Std
open Lean.Grind

section
variable {K : Type} [Field K]

-- Ordered cross-ratio of two points with coordinates (a,b),(c,d)
-- relative to the endpoint basis; division by the latter slope.
def cr (a b c d : K) : K := (b * c) / (a * d)

theorem cross_ratio_midpoint (x y : K) :
    cr y (-x) 1 1 = -x / y := by
  unfold cr
  grind

-- Original covector weights x,y and new lifts normalized by a,b.
theorem change_lift (a b x y : K) (ha : a ≠ 0) (hb : b ≠ 0) (hy : y ≠ 0) :
    (-(x/a))/(y/b) * (a/b) = -x/y := by
  grind

-- Product is invariant under permutation of the factors.
theorem prod_perm {l m : List K} (h : l.Perm m) : l.prod = m.prod := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [List.prod_cons, ih]
  | swap a b l =>
    simp only [List.prod_cons]
    grind
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

structure Term (K : Type) where
  a : K
  b : K
  x : K
  y : K

def original (t : Term K) : K := -t.x / t.y
def normalized (t : Term K) : K := -(t.x/t.a) / (t.y/t.b)

theorem prod_nonzero (l : List K) (h : ∀ a ∈ l, a ≠ 0) : l.prod ≠ 0 := by
  induction l with
  | nil => simp [List.prod]; grind
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (by intro a' h'; exact h a' (by simp [h']))
    simp only [List.prod_cons]
    grind

theorem list_scale (ts : List (Term K))
    (h : ∀ t ∈ ts, t.a ≠ 0 ∧ t.b ≠ 0 ∧ t.y ≠ 0) :
    (ts.map normalized).prod * (ts.map Term.a).prod =
      (ts.map original).prod * (ts.map Term.b).prod := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨ha,hb,hy⟩ := h t (by simp)
    have ht := ih (by intro t' ht'; exact h t' (by simp [ht']))
    have he : normalized t * t.a = original t * t.b := by
      unfold normalized original
      grind
    simp only [List.map_cons, List.prod_cons]
    grind

-- Whenever the old normalization scalars are the same multiset in the
-- numerators and denominators (as on a cyclic list of vertices), the
-- product of the actual cross-ratios equals the original Ceva coefficient.
theorem cycle_invariant (ts : List (Term K))
    (h : ∀ t ∈ ts, t.a ≠ 0 ∧ t.b ≠ 0 ∧ t.y ≠ 0)
    (hp : (ts.map Term.a).Perm (ts.map Term.b)) :
    (ts.map normalized).prod = (ts.map original).prod := by
  have he := list_scale ts h
  have hm := prod_perm hp
  have hn : (ts.map Term.b).prod ≠ 0 := prod_nonzero _ (by
    intro b hb
    obtain ⟨t,ht,hb'⟩ := List.mem_map.mp hb
    subst b
    exact (h t ht).2.1)
  grind

end
#print axioms cross_ratio_midpoint
#print axioms change_lift
#print axioms prod_perm
#print axioms prod_nonzero
#print axioms list_scale
#print axioms cycle_invariant
