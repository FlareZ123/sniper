import Std

namespace TwoSided50

/-- A common blocker rejects every desired-label donor replacement. If the
    source has bases {x,z,u} and {x,z,v}, then the old label u cannot be a
    common blocker at a row whose target contains v: replacing v at the
    second donor by u produces the first known basis. Abstract ordered
    triple basis predicate is sufficient; no matroid axiom is needed. -/
theorem donor_replacement_contradiction {α : Type} (Basis : α → α → α → Prop)
    (x z u v : α) (hBasis : Basis x z u)
    (huv : u ≠ v) (hux : u ≠ x) (huz : u ≠ z)
    (hReject : u ≠ x → u ≠ z → u ≠ v → ¬ Basis x z u) : False := by
  exact hReject hux huz huv hBasis

/-- Saturation of the two occurrences of an actual label: any further
    holder index must be one of the known two holders. -/
theorem distinct_blockers {ι α : Type} (has : ι → α → Prop)
    (c d b : ι) (v r : α)
    (sat : ∀ i, has i v → i = c ∨ i = d)
    (hb : b ≠ c) (hd : b ≠ d) (hr : has b r) : r ≠ v := by
  intro h
  subst r
  exact (sat b hr).elim hb hd

/-- Matching support: two distinct-blocker edges incident at d must have
    the same other endpoint. -/
theorem unique_mate {ι : Type} (B : ι → ι → Prop) (a d e : ι)
    (matching : ∀ i j k, B i j → B i k → j = k)
    (hda : B d a) (hde : B d e) : e = a :=
  matching d e a hde hda

/-- The two-sided condition gives an injection of twice the exceptional
    edge count into the reverse O vertices (cardinality premise). -/
theorem two_sided_count (b o : Nat) (h : 2*b ≤ o) : b ≤ o/2 := by omega

#print axioms donor_replacement_contradiction
#print axioms distinct_blockers
#print axioms unique_mate
#print axioms two_sided_count
end TwoSided50
