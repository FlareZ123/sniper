import Std

namespace ProductBoundary

/-- A duplicate-free sublist in the set-theoretic sense contains no more holes. -/
theorem countP_subset_nodup {α : Type} (p : α → Bool) {xs ys : List α}
    (hn : xs.Nodup) (hs : xs ⊆ ys) : xs.countP p ≤ ys.countP p := by
  rw [List.countP_eq_length_filter, List.countP_eq_length_filter]
  exact List.Nodup.length_le_of_subset (hn.filter p) (List.filter_subset p hs)

/-- Every rectangle needs at least one of its four corners missing. -/
theorem four_cover {α : Type} (ps : List (α × α)) (hx hy : α → Bool)
    (h : ∀ p ∈ ps, hx p.1 || hx p.2 || hy p.1 || hy p.2) :
    ps.length ≤ ps.countP (fun p => hx p.1) + ps.countP (fun p => hx p.2) +
      ps.countP (fun p => hy p.1) + ps.countP (fun p => hy p.2) := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (List.mem_cons_self ..)
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [List.length_cons, List.countP_cons]
    cases h1 : hx p.1 <;> cases h2 : hx p.2 <;>
      cases h3 : hy p.1 <;> cases h4 : hy p.2 <;>
      simp_all <;> omega

/-- Formal hole bound for any fixed translation: each of the two projections
    is injective, so each hole is charged at most twice. -/
theorem rectangle_overlap {α : Type} (hs : List α) (ps : List (α × α))
    (hx hy : α → Bool)
    (hn1 : (ps.map Prod.fst).Nodup) (hn2 : (ps.map Prod.snd).Nodup)
    (hsub1 : ps.map Prod.fst ⊆ hs) (hsub2 : ps.map Prod.snd ⊆ hs)
    (h : ∀ p ∈ ps, hx p.1 || hx p.2 || hy p.1 || hy p.2) :
    ps.length ≤ 2 * (hs.countP hx + hs.countP hy) := by
  have h0 := four_cover ps hx hy h
  have h1 := countP_subset_nodup hx hn1 hsub1
  have h2 := countP_subset_nodup hx hn2 hsub2
  have h3 := countP_subset_nodup hy hn1 hsub1
  have h4 := countP_subset_nodup hy hn2 hsub2
  simp only [List.countP_map, Function.comp_def] at h1 h2 h3 h4
  omega

/-- Both endpoints of an interval shift lie in a boundary of thickness equal
    to the number of admissible starting positions. -/
theorem depth_of_shift (b i j : Nat) (hi : i < b) (hj : j < b) :
    min (i + 1) (b - i) ≤ b - ((i - j) + (j - i)) ∧
    min (j + 1) (b - j) ≤ b - ((i - j) + (j - i)) := by
  omega

/-- The selected larger hole count controls the overlap. -/
theorem overlap_larger_hole (r mx my : Nat) (h : r ≤ 2 * (mx + my)) :
    r ≤ 4 * max mx my := by omega

/-- Product-depth estimate from coordinatewise bounds, without any condition
    on the ranks or lengths of the box other than nonnegativity. -/
inductive ComponentwiseLe : List Nat → List Nat → Prop
  | nil : ComponentwiseLe [] []
  | cons {x y xs ys} : x ≤ y → ComponentwiseLe xs ys → ComponentwiseLe (x :: xs) (y :: ys)

theorem product_le_of_componentwise {xs ys : List Nat} (h : ComponentwiseLe xs ys) :
    xs.prod ≤ ys.prod := by
  induction h with
  | nil => simp
  | cons hxy hrest ih =>
    simp only [List.prod_cons]
    exact Nat.mul_le_mul hxy ih

#print axioms countP_subset_nodup
#print axioms four_cover
#print axioms rectangle_overlap
#print axioms depth_of_shift
#print axioms overlap_larger_hole
#print axioms product_le_of_componentwise

end ProductBoundary
