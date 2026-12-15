import Std

namespace LISInsertion57

/-- Tag old vertices by none, new vertices by their inserted antichain index.
    Any increasing chain can meet at most one vertex of each antichain. -/
theorem group_counts {α : Type} {R : α → α → Prop} {m : Nat}
    (tag : α → Option (Fin m)) (p : List α) (hp : p.Pairwise R)
    (hgroup : ∀ a b i, R a b → tag a = some i → tag b = some i → False) :
    (p.filterMap tag).length ≤ m ∧
      (p.filter (fun a => !(tag a).isSome)).length + (p.filterMap tag).length = p.length := by
  have hn : (p.filterMap tag).Nodup := by
    rw [List.nodup_iff_pairwise_ne]
    apply hp.filterMap tag
    intro a b hab i hi j hj he
    subst j
    exact hgroup a b i hab hi hj
  have hm := hn.length_le_of_subset (l₂ := List.finRange m) (fun {a} _ => List.mem_finRange a)
  rw [List.length_finRange] at hm
  refine ⟨hm, ?_⟩
  rw [List.length_filterMap_eq_countP, ← List.countP_eq_length_filter]
  have hlen := List.length_eq_countP_add_countP (fun a => (tag a).isSome) (l := p)
  simp only [Bool.not_eq_true, Bool.decide_eq_false] at hlen
  omega

theorem chain_upper {α : Type} {R : α → α → Prop} {m L : Nat}
    (tag : α → Option (Fin m)) (p : List α) (hp : p.Pairwise R)
    (hgroup : ∀ a b i, R a b → tag a = some i → tag b = some i → False)
    (hold : (p.filter (fun a => !(tag a).isSome)).length ≤ L) :
    p.length ≤ L+m := by
  obtain ⟨hm, he⟩ := group_counts tag p hp hgroup
  omega

theorem optimum_forces_full_use {α : Type} {R : α → α → Prop} {m L : Nat}
    (tag : α → Option (Fin m)) (p : List α) (hp : p.Pairwise R)
    (hgroup : ∀ a b i, R a b → tag a = some i → tag b = some i → False)
    (hold : (p.filter (fun a => !(tag a).isSome)).length ≤ L)
    (heq : p.length = L+m) :
    (p.filter (fun a => !(tag a).isSome)).length = L ∧ (p.filterMap tag).length = m := by
  obtain ⟨hm, he⟩ := group_counts tag p hp hgroup
  omega

/-- Finite coordinate ranks within grid cells reproduce the strict product order. -/
def Coord := Nat × Nat

def CoordLT (x y : Coord) : Prop := x.1 < y.1 ∨ (x.1 = y.1 ∧ x.2 < y.2)

def Point (d : Nat) := Fin d → Coord

def SW {d : Nat} (x y : Point d) : Prop := ∀ j, CoordLT (x j) (y j)

def SameCell {d : Nat} (x y : Point d) : Prop := ∀ j, (x j).1 = (y j).1

def CellBefore {d : Nat} (x y : Point d) : Prop := ∀ j, (x j).1 < (y j).1

theorem strict_cell_order {d : Nat} {x y x' y' : Point d}
    (hx : SameCell x x') (hy : SameCell y y') (h : CellBefore x y) : SW x' y' := by
  intro j
  apply Or.inl
  have h1 := hx j
  have h2 := hy j
  have h3 := h j
  omega

theorem flip_adjacent {d : Nat} {x y x' y' : Point d}
    (hx : SameCell x x') (hy : SameCell y y') (h : SW x y)
    (hf : x ≠ x' ∨ y ≠ y' → CellBefore x y) : SW x' y' := by
  classical
  by_cases a : x = x'
  · by_cases b : y = y'
    · simpa only [← a, ← b] using h
    · exact strict_cell_order hx hy (hf (Or.inr b))
  · exact strict_cell_order hx hy (hf (Or.inl a))

-- Exact scalar constants in the empty-gap annealed estimate.
theorem denominator_bound : (19/20 : Rat) / ((3/2)^2 * (11/5)^2) > 1/12 := by grind

theorem laplace_bound : (1/12 : Rat) / (1 + 4*(1/12)) = 1/16 := by grind

theorem gamma_rate : (1/2 : Rat) - (1/2 - 1/8 + 1/24) = 1/12 := by grind

theorem central_improvement : (2-1/1000 : Rat)/16 - 2/1000 > 3/25 := by grind

theorem large_improvement : (1/5 : Rat)*(2/3) > 3/25 := by grind

#print axioms group_counts
#print axioms chain_upper
#print axioms optimum_forces_full_use
#print axioms strict_cell_order
#print axioms flip_adjacent
#print axioms denominator_bound
#print axioms laplace_bound
#print axioms gamma_rate
#print axioms central_improvement
#print axioms large_improvement

end LISInsertion57
