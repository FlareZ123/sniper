import Lean

/-! Discrete cores of the height-two obstruction. The manuscript proves
    the topological bridge (Mayer--Vietoris, chordal graphs, Hochster). -/
namespace HeightTwo108

-- Three vertices: a graph with e edges has max(1,3-e) components.
def redH0 (e : Nat) : Nat := 2 - e
-- Each edge is either present in both graphs (0), missing only in X (1),
-- or missing only in Y (2). Here ab is missing in X, bc in Y.
def presentX (c : Fin 3) : Nat := if c = 1 then 0 else 1
def presentY (c : Fin 3) : Nat := if c = 2 then 0 else 1
def presentZ (c : Fin 3) : Nat := if c = 0 then 1 else 0

/-- The diagonal map of reduced H0 cannot be injective on the three vertices
    of two differently colored incident missing edges. -/
theorem incidentMissingRank (ac : Fin 3) :
  redH0 (presentZ 1 + presentZ 2 + presentZ ac) >
    redH0 (presentX 1 + presentX 2 + presentX ac) +
    redH0 (presentY 1 + presentY 2 + presentY ac) := by
  decide +revert

variable {V : Type}

/-- Two nonempty missing-edge graphs with disjoint vertex supports force
    the four endpoints to be distinct, with all four cross-edges present
    in the intersection of the complement graphs. -/
theorem separatedMissingCycle (Q R : V → V → Prop)
    (qirr : ∀ a, ¬Q a a) (rirr : ∀ a, ¬R a a)
    (qsym : ∀ a b, Q a b → Q b a) (rsym : ∀ a b, R a b → R b a)
    (sep : ∀ a b c, Q a b → R a c → False)
    (a b c d : V) (hab : Q a b) (hcd : R c d) :
    a ≠ b ∧ c ≠ d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧
    (¬Q a c ∧ ¬R a c) ∧ (¬Q a d ∧ ¬R a d) ∧
    (¬Q b c ∧ ¬R b c) ∧ (¬Q b d ∧ ¬R b d) := by
  have hac : a ≠ c := by intro h; subst c; exact sep a b d hab hcd
  have had : a ≠ d := by intro h; subst d; exact sep a b c hab (rsym c a hcd)
  have hbc : b ≠ c := by intro h; subst c; exact sep b a d (qsym a b hab) hcd
  have hbd : b ≠ d := by intro h; subst d; exact sep b a c (qsym a b hab) (rsym c b hcd)
  refine ⟨?_, ?_, hac, had, hbc, hbd, ?_, ?_, ?_, ?_⟩
  · intro h; subst b; exact qirr a hab
  · intro h; subst d; exact rirr c hcd
  · exact ⟨fun h => sep c a d (qsym a c h) hcd, fun h => sep a b c hab h⟩
  · exact ⟨fun h => sep d a c (qsym a d h) (rsym c d hcd), fun h => sep a b d hab h⟩
  · exact ⟨fun h => sep c b d (qsym b c h) hcd, fun h => sep b a c (qsym a b hab) h⟩
  · exact ⟨fun h => sep d b c (qsym b d h) (rsym c d hcd), fun h => sep b a d (qsym a b hab) h⟩

/-- The complement of a simplicial vertex's closed neighborhood hits every
    missing edge. The hypothesis uses a reflexive adjacency relation. -/
theorem simplicialNonneighborsCover (X : V → V → Prop) (u : V)
    (simplicial : ∀ x y, X u x → X u y → X x y)
    (x y : V) (missing : ¬X x y) : ¬X u x ∨ ¬X u y := by
  classical
  by_cases hx : X u x
  · exact Or.inr (fun hy => missing (simplicial x y hx hy))
  · exact Or.inl hx

#print axioms incidentMissingRank
#print axioms separatedMissingCycle
#print axioms simplicialNonneighborsCover
end HeightTwo108
