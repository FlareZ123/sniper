import Std

/-! Four-vertex edge support, encoded by six edge bits:
0=ab, 1=ac, 2=ad, 3=bc, 4=bd, 5=cd.
The first sheet has mandatory matching ab+cd and optional bc,bd.
The second has mandatory matching ac+bd and three optional bits. The
last optional bit is cd in Type I and ab in Type II.
-/

def G0 (x y : Bool) (e : Nat) : Bool :=
  if e = 0 then true else if e = 5 then true else if e = 3 then x else if e = 4 then y else false

def G1 (typ x y z : Bool) (e : Nat) : Bool :=
  if e = 1 then true else if e = 4 then true else if e = 2 then x else if e = 3 then y
  else if typ then (if e = 5 then z else false) else (if e = 0 then z else false)

def eligibleQ (a b : Bool) : Bool := a && b

def eligiblePair (x y : Bool) (typ u v w : Bool) : Bool :=
  (eligibleQ (G0 x y 4) (G1 typ u v w 4) && G1 typ u v w 1 && !(G0 x y 1)) ||
  (eligibleQ (G0 x y 5) (G1 typ u v w 5) && (G0 x y 0) && !(G1 typ u v w 0)) ||
  (eligibleQ (G0 x y 0) (G1 typ u v w 0) && (G0 x y 5) && !(G1 typ u v w 5)) ||
  (eligibleQ (G0 x y 3) (G1 typ u v w 3) && G1 typ u v w 2 && !(G0 x y 2))

abbrev SparseResidual (x y u v w : Bool) : Prop :=
  y = false ∧ w = false ∧ (x = false ∨ u = false ∨ v = false)

/-- Exact exhaustive characterization of the support pairs with no eligible
shared edge whose complementary edge is exclusive to one sheet. -/
theorem exact_no_eligible_characterization :
    ∀ typ x y u v w,
      eligiblePair x y typ u v w = false ↔ SparseResidual x y u v w := by
  intro typ x y u v w
  cases typ <;> cases x <;> cases y <;> cases u <;> cases v <;> cases w <;> decide

/-- In the sparse residual, the only possible common pair edge is bc. -/
theorem common_edges_reduce_to_bc :
    ∀ typ x y u v w,
      eligiblePair x y typ u v w = false →
      (G0 x y 0 && G1 typ u v w 0) = false ∧
      (G0 x y 1 && G1 typ u v w 1) = false ∧
      (G0 x y 2 && G1 typ u v w 2) = false ∧
      (G0 x y 4 && G1 typ u v w 4) = false ∧
      (G0 x y 5 && G1 typ u v w 5) = false := by
  intro typ x y u v w h
  have hr := (exact_no_eligible_characterization typ x y u v w).mp h
  rcases hr with ⟨hy, hw, hopt⟩
  cases typ <;> cases x <;> cases y <;> cases u <;> cases v <;> cases w <;>
    simp_all [G0, G1]

/-- If bc is shared, its complementary edge ad is absent from sheet 1. -/
theorem shared_bc_forces_missing_complement :
    ∀ typ x y u v w,
      eligiblePair x y typ u v w = false →
      (G0 x y 3 && G1 typ u v w 3) = true →
      G1 typ u v w 2 = false := by
  intro typ x y u v w h hs
  have hr := (exact_no_eligible_characterization typ x y u v w).mp h
  rcases hr with ⟨hy, hw, hopt⟩
  cases typ <;> cases x <;> cases y <;> cases u <;> cases v <;> cases w <;>
    simp_all [G0, G1]

/-- The first graph has only its mandatory matching. The second can have
one additional matching only when x=0 and both optional edges are present. -/
theorem perfect_matching_classification :
    ∀ typ x y u v w,
      eligiblePair x y typ u v w = false →
      (G0 x y 1 && G0 x y 4) = false ∧
      (G0 x y 2 && G0 x y 3) = false ∧
      (G1 typ u v w 0 && G1 typ u v w 5) = false ∧
      ((G1 typ u v w 2 && G1 typ u v w 3) = true → x = false) := by
  intro typ x y u v w h
  have hr := (exact_no_eligible_characterization typ x y u v w).mp h
  rcases hr with ⟨hy, hw, hopt⟩
  cases typ <;> cases x <;> cases y <;> cases u <;> cases v <;> cases w <;>
    simp_all [G0, G1, SparseResidual]

#print axioms exact_no_eligible_characterization
#print axioms common_edges_reduce_to_bc
#print axioms shared_bc_forces_missing_complement
#print axioms perfect_matching_classification
