import Std

namespace PathTriangle84

def triangleCounts (x y z t w s : Bool) : Nat × Nat × Nat :=
  (x.toNat + y.toNat + z.toNat,
   y.toNat + w.toNat + t.toNat,
   z.toNat + s.toNat + t.toNat)

def triangleFeasible (a b c : Fin 4) : Prop :=
  ∃ x y z t w s : Bool,
    triangleCounts x y z t w s = (a.val,b.val,c.val)

/-- The three edges of a triangle and one independent boundary bit per
vertex meet arbitrary residue requests, up to a common high phase. -/
theorem triangle_common_phase (a b c : Fin 4) :
    triangleFeasible a b c ∨ triangleFeasible (a+2) (b+2) (c+2) := by
  unfold triangleFeasible
  revert a b c
  decide

/-- With one selected incident bit fixed to the desired count parity,
two equal free bits preserve the low residue and toggle its high bit. -/
theorem equal_pair_toggle (p : Fin 2) :
    ((p.val + 2) / 2) % 2 ≠ (p.val / 2) % 2 := by
  revert p
  decide

end PathTriangle84

#print axioms PathTriangle84.triangle_common_phase
#print axioms PathTriangle84.equal_pair_toggle
