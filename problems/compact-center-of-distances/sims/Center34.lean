import Std

namespace Center34

/-- The center predicate uses the exact two possible neighbors on a line. -/
def center (K : Rat -> Prop) (a : Rat) : Prop :=
  0 <= a /\ forall x, K x -> K (x-a) \/ K (x+a)

/-- If every distance in [0,c] is central, two holes at separation at
    most 2c have a hole at their midpoint. This is the contrapositive
    of the original center quantifier, not a density approximation. -/
theorem hole_midpoint (K : Rat -> Prop) (c u v : Rat)
    (hc : forall a, 0 <= a -> a <= c -> center K a)
    (huv : u <= v) (hd : v-u <= 2*c)
    (hu : ¬ K u) (hv : ¬ K v) : ¬ K ((u+v)/2) := by
  intro hx
  have ha : 0 <= (v-u)/2 := by grind
  have hb : (v-u)/2 <= c := by grind
  have h := (hc ((v-u)/2) ha hb).2 ((u+v)/2) hx
  have hleft : (u+v)/2-(v-u)/2 = u := by grind
  have hright : (u+v)/2+(v-u)/2 = v := by grind
  rw [hleft, hright] at h
  exact h.elim hu hv

/-- Every closed interval of length at least 2c supplies a neighbor at
    each distance a in [0,c], even for its endpoints. -/
theorem interval_neighbor (l r x a c : Rat) (hL : 2*c <= r-l)
    (ha : 0 <= a) (hac : a <= c) (hx : l <= x /\ x <= r) :
    (l <= x-a /\ x-a <= r) \/ (l <= x+a /\ x+a <= r) := by grind

/-- Projection of the witness region for one closed K interval and two
    bounded open holes: all six strict endpoint inequalities are
    necessary and sufficient. The same linear argument allows infinite
    hole endpoints by dropping the corresponding inequalities. -/
theorem finite_hole_projection (l r u v w z a : Rat)
    (hlr : l <= r) (huv : u < v) (hwz : w < z) :
    (exists x : Rat, l <= x /\ x <= r /\ u < x-a /\ x-a < v /\
      w < x+a /\ x+a < z) <->
    l-v < a /\ a < z-l /\ a < r-u /\ w-r < a /\
    2*a < z-u /\ w-v < 2*a := by
  constructor
  · rintro ⟨x, hl, hr, hu, hv, hw, hz⟩
    grind
  · rintro ⟨h1,h2,h3,h4,h5,h6⟩
    let L := max (u+a) (w-a)
    let U := min (v+a) (z-a)
    have hL1 : u+a <= L := by simp [L,Rat.max_def]; split <;> grind
    have hL2 : w-a <= L := by simp [L,Rat.max_def]; split <;> grind
    have hU1 : U <= v+a := by simp [U,Rat.min_def]; split <;> grind
    have hU2 : U <= z-a := by simp [U,Rat.min_def]; split <;> grind
    have hLU : L < U := by
      simp only [L,U,Rat.max_def,Rat.min_def]
      split <;> split <;> grind
    have hlU : l < U := by simp only [U,Rat.min_def]; split <;> grind
    have hLr : L < r := by simp only [L,Rat.max_def]; split <;> grind
    by_cases h : L < l
    · exact ⟨l, by grind⟩
    · by_cases h' : r < U
      · exact ⟨r, by grind⟩
      · exact ⟨(L+U)/2, by grind⟩

/-- The fixed-component excluded-distance predicate is convex: no
    unexpected non-interval projection can arise from one pair of holes. -/
theorem witness_projection_midpoint (l r u v w z a b : Rat)
    (ha : exists x : Rat, l <= x /\ x <= r /\ u < x-a /\ x-a < v /\
      w < x+a /\ x+a < z)
    (hb : exists y : Rat, l <= y /\ y <= r /\ u < y-b /\ y-b < v /\
      w < y+b /\ y+b < z) :
    exists q : Rat, l <= q /\ q <= r /\
      u < q-(a+b)/2 /\ q-(a+b)/2 < v /\
      w < q+(a+b)/2 /\ q+(a+b)/2 < z := by
  obtain ⟨x, hx1,hx2,hx3,hx4,hx5,hx6⟩ := ha
  obtain ⟨y, hy1,hy2,hy3,hy4,hy5,hy6⟩ := hb
  exact ⟨(x+y)/2, by grind⟩

end Center34

#print axioms Center34.hole_midpoint
#print axioms Center34.interval_neighbor
#print axioms Center34.finite_hole_projection
#print axioms Center34.witness_projection_midpoint
