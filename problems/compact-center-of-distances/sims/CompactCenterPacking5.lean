import Std

namespace CompactCenterPacking5

def center (K : Rat -> Prop) (a : Rat) : Prop :=
  0 <= a /\ forall x, K x -> K (x-a) \/ K (x+a)

def leftHole (x l r u : Rat) : Prop := x-r < u /\ u < x-l

def rightHole (x l r u : Rat) : Prop := x+l < u /\ u < x+r

/-- The gap (l,r) is encoded by two symmetric open holes. -/
theorem gap_witness (x l r t : Rat) (h : l < t /\ t < r) :
    leftHole x l r (x-t) /\ rightHole x l r (x+t) := by
  unfold leftHole rightHole
  grind

theorem anchor_not_in_own_holes (x l r : Rat) (hl : 0 <= l) :
    ¬ leftHole x l r x /\ ¬ rightHole x l r x := by
  unfold leftHole rightHole
  grind

theorem opposite_holes_gap (x l r u v : Rat)
    (hu : leftHole x l r u) (hv : rightHole x l r v) :
    l < (v-u)/2 /\ (v-u)/2 < r := by
  unfold leftHole at hu
  unfold rightHole at hv
  grind

/-- Pairwise padded-center avoidance is enough to prevent an exact
    central-distance difference between different open holes. -/
theorem cross_hole_guard (p q r s u v c : Rat)
    (hu : p-r < u /\ u < p+r) (hv : q-s < v /\ v < q+s)
    (hguard : q-p <= 2*c-(r+s) \/ 2*c+(r+s) <= q-p) :
    v-u ≠ 2*c := by grind

/-- The midpoint rule on the complement is exactly the center condition. -/
theorem central_of_hole_rule (K : Rat -> Prop) (a : Rat) (ha : 0 <= a)
    (h : forall u v : Rat, ¬ K u -> ¬ K v -> v-u = 2*a -> ¬ K ((u+v)/2)) :
    center K a := by
  refine ⟨ha, ?_⟩
  intro x hx
  by_cases hL : K (x-a)
  · exact Or.inl hL
  by_cases hR : K (x+a)
  · exact Or.inr hR
  have hd : (x+a)-(x-a) = 2*a := by grind
  have hh := h (x-a) (x+a) hL hR hd
  have he : ((x-a)+(x+a))/2 = x := by grind
  rw [he] at hh
  exact False.elim (hh hx)

theorem hole_rule_of_central (K : Rat -> Prop) (a u v : Rat)
    (hc : center K a) (hu : ¬ K u) (hv : ¬ K v) (hd : v-u = 2*a) :
    ¬ K ((u+v)/2) := by
  intro hx
  have h := hc.2 ((u+v)/2) hx
  have hl : (u+v)/2-a = u := by grind
  have hr : (u+v)/2+a = v := by grind
  rw [hl,hr] at h
  exact h.elim hu hv

/-- Pair-distance bands for blocks of widths at most D. -/
theorem pair_band (p q D u v : Rat) (hpq : p <= q)
    (hu : p <= u /\ u <= p+D) (hv : q <= v /\ v <= q+D) :
    q-p-D <= v-u /\ v-u <= q-p+D := by grind

theorem distinct_bands (p q D t : Rat) (hpq : p+2*D < q)
    (h1 : p-D <= t /\ t <= p+D) (h2 : q-D <= t /\ t <= q+D) : False := by grind

theorem no_three_anchor_incidence (i j : Nat)
    (h1 : i=1 \/ j=1) (h2 : i=2 \/ j=2) (h3 : i=3 \/ j=3) : False := by omega

theorem interval_support (M x c : Rat) (hM : 0 <= M)
    (hx : 0 <= x /\ x <= 2*M) (hc : 0 <= c /\ c <= M) :
    (0 <= x-c /\ x-c <= 2*M) \/ (0 <= x+c /\ x+c <= 2*M) := by grind

/-- If all steps in [lo,hi] preserve midpoint holes, a pair of holes
    centered at x and a nearby hole y force the half-contraction
    (x+y)/2 to be a hole.  Openness and real limits are separate. -/
theorem three_step_contraction (H : Rat -> Prop) (lo hi x t y : Rat)
    (rule : forall u v : Rat, H u -> H v ->
       lo <= (v-u)/2 -> (v-u)/2 <= hi -> H ((u+v)/2))
    (hu : H (x-t)) (hv : H (x+t)) (hy : H y)
    (h1 : lo <= (y-x+t)/2 /\ (y-x+t)/2 <= hi)
    (h2 : lo <= (x+t-y)/2 /\ (x+t-y)/2 <= hi)
    (h3 : lo <= t/2 /\ t/2 <= hi) : H ((x+y)/2) := by
  have hL : H ((x-t+y)/2) := rule (x-t) y hu hy (by grind) (by grind)
  have hR : H ((y+(x+t))/2) := rule y (x+t) hy hv (by grind) (by grind)
  have hm := rule ((x-t+y)/2) ((y+(x+t))/2) hL hR (by grind) (by grind)
  have he : (((x-t+y)/2)+((y+(x+t))/2))/2 = (x+y)/2 := by grind
  rw [he] at hm
  exact hm

/-- A translated far-hole pair gives the original witness after the
    last contraction. -/
theorem translated_final_contraction (H : Rat -> Prop) (lo hi x t y : Rat)
    (rule : forall u v : Rat, H u -> H v ->
       lo <= (v-u)/2 -> (v-u)/2 <= hi -> H ((u+v)/2))
    (hu : H (2*x-y-t)) (hv : H (2*x-y+t)) (hy : H y)
    (h1 : lo <= (y-(2*x-y)+t)/2 /\ (y-(2*x-y)+t)/2 <= hi)
    (h2 : lo <= ((2*x-y)+t-y)/2 /\ ((2*x-y)+t-y)/2 <= hi)
    (h3 : lo <= t/2 /\ t/2 <= hi) : H x := by
  have h := three_step_contraction H lo hi (2*x-y) t y rule hu hv hy h1 h2 h3
  have he : (2*x-y+y)/2 = x := by grind
  rw [he] at h
  exact h

end CompactCenterPacking5

#print axioms CompactCenterPacking5.gap_witness
#print axioms CompactCenterPacking5.anchor_not_in_own_holes
#print axioms CompactCenterPacking5.opposite_holes_gap
#print axioms CompactCenterPacking5.cross_hole_guard
#print axioms CompactCenterPacking5.central_of_hole_rule
#print axioms CompactCenterPacking5.hole_rule_of_central
#print axioms CompactCenterPacking5.pair_band
#print axioms CompactCenterPacking5.distinct_bands
#print axioms CompactCenterPacking5.no_three_anchor_incidence
#print axioms CompactCenterPacking5.interval_support
#print axioms CompactCenterPacking5.three_step_contraction
#print axioms CompactCenterPacking5.translated_final_contraction
