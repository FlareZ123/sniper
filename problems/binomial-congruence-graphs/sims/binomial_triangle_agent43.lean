import Std

namespace BinomialGraph
abbrev R := Fin 4

def sq (x : R) : R := x*x

abbrev valid (a b c d e f : R) : Prop :=
  sq a = sq a*a ∧ sq b = sq b*b ∧ sq c = sq c*c ∧
  sq d = sq d*d ∧ sq e = sq e*e ∧ sq f = sq f*f ∧
  a*b*c*d*e*f = 2

def first (a b _c _d e f : R) : R := sq a * sq b * e * f

def second (_a b c d e _f : R) : R := sq c * sq e * b * d

abbrev triangle (u v : R) : Prop := u.val < 3 ∧ v.val < 3 ∧ u ≠ v

def edge (u v : R) : Prop :=
  ∃ a b c d e f : R, valid a b c d e f ∧
    u = first a b c d e f ∧ v = second a b c d e f

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_other_edges : ∀ a b c d e f : R,
    valid a b c d e f → triangle (first a b c d e f) (second a b c d e f) := by
  decide

-- Individual witnesses; the names encode the selected ordered pair.
theorem e01 : edge 0 1 := ⟨2,1,1,1,1,1, by decide, by decide, by decide⟩
theorem e02 : edge 0 2 := ⟨1,2,1,1,1,1, by decide, by decide, by decide⟩
theorem e10 : edge 1 0 := ⟨1,1,2,1,1,1, by decide, by decide, by decide⟩
theorem e12 : edge 1 2 := ⟨1,1,1,2,1,1, by decide, by decide, by decide⟩
theorem e20 : edge 2 0 := ⟨1,1,1,1,2,1, by decide, by decide, by decide⟩
theorem e21 : edge 2 1 := ⟨1,1,1,1,1,2, by decide, by decide, by decide⟩

theorem edge_sound (u v : R) (h : edge u v) : triangle u v := by
  obtain ⟨a,b,c,d,e,f,hv,rfl,rfl⟩ := h
  exact no_other_edges a b c d e f hv

#print axioms no_other_edges
#print axioms edge_sound
#print axioms e01
#print axioms e02
#print axioms e10
#print axioms e12
#print axioms e20
#print axioms e21
end BinomialGraph
