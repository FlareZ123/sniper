import Std

namespace GirthSixCoverage38

variable {V : Type} (adj : V → V → Prop)

def Covered (D : V → Prop) (u : V) : Prop := D u ∨ ∃ d, D d ∧ adj d u

def Independent (D : V → Prop) : Prop := ∀ a b, D a → D b → ¬ adj a b

def Isolating (D : V → Prop) : Prop := ∀ a b, adj a b → Covered adj D a ∨ Covered adj D b

-- The removed centers, other than the distinguished replaced center, are uncovered.
theorem removed_uncovered {D X T : V → Prop} {v h : V}
    (hD : Independent adj D)
    (hXfree : ∀ x d, X x → D d → d ≠ v → ¬ adj x d)
    (hTsub : ∀ d, T d → D d ∨ X d)
    (hhD : D h) (hhv : h ≠ v) (hhT : ¬ T h) : ¬ Covered adj T h := by
  intro hc
  rcases hc with hT | ⟨d,hd,ha⟩
  · exact hhT hT
  · rcases hTsub d hd with hdD | hdX
    · exact hD d h hdD hhD ha
    · exact hXfree d h hdX hhD hhv ha

-- No shared-neighborhood or girth assumption: isolation itself covers every
-- neighbor of every uncovered removed center.
theorem removed_neighbor_covered {D X T : V → Prop} {v h u : V}
    (hD : Independent adj D)
    (hXfree : ∀ x d, X x → D d → d ≠ v → ¬ adj x d)
    (hTsub : ∀ d, T d → D d ∨ X d)
    (hIso : Isolating adj T)
    (hhD : D h) (hhv : h ≠ v) (hhT : ¬ T h) (hhu : adj h u) : Covered adj T u := by
  have hn := removed_uncovered adj hD hXfree hTsub hhD hhv hhT
  rcases hIso h u hhu with hc | hc
  · exact False.elim (hn hc)
  · exact hc

-- If the replaced center and its private neighbors are covered, no old covered
-- vertex can be lost except one of the removed centers themselves.
theorem coverage_loss_only_removed {D X T : V → Prop} {v u : V}
    (hD : Independent adj D)
    (hXfree : ∀ x d, X x → D d → d ≠ v → ¬ adj x d)
    (hTsub : ∀ d, T d → D d ∨ X d)
    (hIso : Isolating adj T)
    (hv : Covered adj T v)
    (hpriv : ∀ w, adj v w → (∀ d, D d → adj d w → d = v) → Covered adj T w)
    (hold : Covered adj D u) (hnew : ¬ Covered adj T u) : D u ∧ u ≠ v ∧ ¬ T u := by
  classical
  rcases hold with huD | ⟨d,hdD,hdu⟩
  · refine ⟨huD, ?_, ?_⟩
    · intro huv
      subst u
      exact hnew hv
    · intro huT
      exact hnew (Or.inl huT)
  · have no_other : ∀ w, D w → adj w u → w = v := by
      intro w hwD hwu
      by_cases hwv : w = v
      · exact hwv
      · apply False.elim
        by_cases hwT : T w
        · exact hnew (Or.inr ⟨w,hwT,hwu⟩)
        · exact hnew (removed_neighbor_covered adj hD hXfree hTsub hIso hwD hwv hwT hwu)
    have hdv := no_other d hdD hdu
    subst d
    exact False.elim (hnew (hpriv u hdu no_other))

-- Boundary positions of a C7: at girth >= 6, positions touched by neighbors
-- of one outside center form an independent set on the 7-cycle.
def pos : List Nat := List.range 7

def cycleDist (a b : Nat) : Nat := min ((a+7-b)%7) ((b+7-a)%7)

def maskPos (m : Nat) : List Nat := pos.filter (fun i => (m / 2^i) % 2 == 1)

def separated (s : List Nat) : Bool := s.all (fun a => s.all (fun b => a == b || cycleDist a b >= 2))

def rotCover (s : List Nat) : Bool := pos.any (fun h => s.all (fun i => i == h || i == (h+2)%7 || i == (h+5)%7))

theorem boundary_geometry : (List.range 128).all (fun m => let s := maskPos m; !separated s || (s.length <= 3 && rotCover s)) = true := by decide

#print axioms removed_uncovered
#print axioms removed_neighbor_covered
#print axioms coverage_loss_only_removed
#print axioms boundary_geometry

end GirthSixCoverage38
