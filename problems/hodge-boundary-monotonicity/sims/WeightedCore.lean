import Std

/- Exact rational scalar certificates for the weighted Hodge arguments.
   These do not formalize exterior powers, spectral theory, or the real-valued theorem. -/
namespace WeightedHodgeCore

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem cauchy_two (a b x y : Rat) :
    (a*a+b*b)*(x*x+y*y) - (a*x+b*y)*(a*x+b*y) = (a*y-b*x)*(a*y-b*x) := by
  grind

theorem cauchy_two_le (a b x y : Rat) :
    (a*x+b*y)*(a*x+b*y) ≤ (a*a+b*b)*(x*x+y*y) := by
  have h := sq_nonneg (a*y-b*x)
  have he := cauchy_two a b x y
  grind

theorem book_gap (r : Rat) (hr : 1 < r) : 9*r < (2*r+1)*(2*r+1) := by
  have h1 : 0 < r-1 := by grind
  have h2 : 0 < 4*r-1 := by grind
  have hh := Rat.mul_pos h1 h2
  grind

theorem book_growth (r : Rat) (hr : 0 ≤ r) : 4*r*r ≤ (2*r+1)*(2*r+1) := by
  grind

-- A finite-sum cutoff lemma. It formalizes the scalar optimization used
-- after diagonalizing the operator and bounding every occupation by one.
def occ (xs : List (Rat × Rat)) : Rat := (xs.map Prod.snd).sum
def energy (xs : List (Rat × Rat)) : Rat := (xs.map (fun x => x.1*x.2)).sum
def eigsum (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum

theorem topCutoff (xs : List (Rat × Rat)) (t : Rat)
    (h : ∀ a ∈ xs, t ≤ a.1 ∧ a.2 ≤ 1) :
    energy xs - t * occ xs ≤ eigsum xs - t * (xs.length : Rat) := by
  induction xs with
  | nil => simp [energy, occ, eigsum]
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have htail : ∀ a ∈ xs, t ≤ a.1 ∧ a.2 ≤ 1 := by
      intro b hb
      exact h b (List.mem_cons_of_mem _ hb)
    have hh := ih htail
    have hdiff : 0 ≤ a.1-t := by grind
    have hdiff2 : 0 ≤ 1-a.2 := by grind
    have hp := Rat.mul_nonneg hdiff hdiff2
    simp only [energy, occ, eigsum, List.map_cons, List.sum_cons, List.length_cons]
    change (a.1 * a.2 + energy xs) - t * (a.2 + occ xs) ≤
      a.1 + eigsum xs - t * ((xs.length + 1 : Nat) : Rat)
    grind

theorem bottomCutoff (xs : List (Rat × Rat)) (t : Rat)
    (h : ∀ a ∈ xs, a.1 ≤ t ∧ 0 ≤ a.2) :
    energy xs - t * occ xs ≤ 0 := by
  induction xs with
  | nil => simp [energy, occ]; grind
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have htail : ∀ a ∈ xs, a.1 ≤ t ∧ 0 ≤ a.2 := by
      intro b hb
      exact h b (List.mem_cons_of_mem _ hb)
    have hh := ih htail
    have hdiff : 0 ≤ t-a.1 := by grind
    have hp := Rat.mul_nonneg hdiff ha.2
    simp only [energy, occ, List.map_cons, List.sum_cons]
    change (a.1 * a.2 + energy xs) - t * (a.2 + occ xs) ≤ 0
    grind

theorem occupationBound (top bottom : List (Rat × Rat)) (t : Rat)
    (ht : ∀ a ∈ top, t ≤ a.1 ∧ a.2 ≤ 1)
    (hb : ∀ a ∈ bottom, a.1 ≤ t ∧ 0 ≤ a.2)
    (hmass : occ top + occ bottom = (top.length : Rat)) :
    energy top + energy bottom ≤ eigsum top := by
  have a := topCutoff top t ht
  have b := bottomCutoff bottom t hb
  rw [← hmass] at a
  grind

end WeightedHodgeCore
#print axioms WeightedHodgeCore.occupationBound
#print axioms WeightedHodgeCore.cauchy_two_le
#print axioms WeightedHodgeCore.book_gap
