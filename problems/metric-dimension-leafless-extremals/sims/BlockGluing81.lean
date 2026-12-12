import Std

/- Scalar consequences of the vertex/edge distance triangle inequality.
    Graph and block-tree semantics are established in the companion proof. -/
namespace BlockGluing81

theorem invisibleFirstStep (sa sb sz az bz : Nat)
    (invisible : sz = sa + az) (step : az = bz + 1)
    (triangle : sz ≤ sb + bz) : sa + 1 ≤ sb := by omega

theorem invisibleEdge (sa sb : Nat) (h : sa ≤ sb) : min sa sb = sa := by
  exact Nat.min_eq_left h

theorem strictWitness (sa sb sz az : Nat)
    (descent : sb + 1 ≤ sa) (positive : 0 < az)
    (triangle : sz ≤ sb + (az - 1)) : sz < sa + az := by omega

theorem weakDescentVertex (sa sb sz az : Nat)
    (descent : sb ≤ sa) (positive : 0 < az)
    (triangle : sz ≤ sb + (az - 1)) : sz < sa + az := by omega

theorem bridgeSeparator (ta tz tz' sa sz sz' az az' : Nat)
    (outside : tz = ta + az) (triangle : tz' ≤ ta + az')
    (tie : tz = tz') (witness : sz < sa + az)
    (inside : sz' = sa + az') : sz < sz' := by omega

theorem strictFromDeeper (sa sp ap pz az sz : Nat)
    (positive : 0 < ap) (path1 : sa = sp + ap)
    (path2 : az = ap + pz) (triangle : sz ≤ sp + pz) : sz < sa + az := by omega

theorem distinctWeakAnchors (D a b sa sb za zb za' zb' : Nat)
    (pos : 0 < D) (ownA : za ≤ sa + a) (ownB : zb' ≤ sb + b)
    (crossA : za' = sa + D + b) (crossB : zb = sb + D + a)
    : ¬ (za = za' ∧ zb = zb') := by omega

theorem invisibleDistinctEdges {S : Type} (e1 e2 : S → Nat)
    (a : S → Nat) (h1 : ∀ s, e1 s = a s) (h2 : ∀ s, e2 s = a s) :
    ∀ s, e1 s = e2 s := by intro s; rw [h1 s, h2 s]

theorem strictCount (c c' n : Nat) (h : c = c' + 1)
    (hc : 2 ≤ c') (bound : n ≤ 2*c' - 1) : n+1 ≤ 2*c-2 := by omega

theorem twoSavings (r s savings : Nat) (h : 2 ≤ savings) (le : r ≤ 2*s)
    (bound : r + savings ≤ 2*s) : r ≤ 2*s-2 := by omega

end BlockGluing81
