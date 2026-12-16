import Std

namespace CenterConverse98

/-- The distance-center predicate, literally over rationals. -/
def center (K : Rat -> Prop) (a : Rat) : Prop :=
  0 <= a /\ forall x, K x -> K (x-a) \/ K (x+a)

def interval (l r x : Rat) : Prop := l <= x /\ x <= r

/-- The two flank intervals have length 2*M; the middle may be a point. -/
def gapBlock (M u v x : Rat) : Prop :=
  interval (-v-2*M) (-v) x \/ interval (-u) u x \/ interval v (v+2*M) x

theorem interval_neighbor (l r x a M : Rat) (hL : 2*M <= r-l)
    (ha : 0 <= a) (haM : a <= M) (hx : interval l r x) :
    interval l r (x-a) \/ interval l r (x+a) := by
  unfold interval at *
  grind

theorem gap_center (M u v a : Rat) (hu : 0 <= u) (huv : u < v)
    (hvM : v <= M) (ha : 0 <= a) (haM : a <= M) :
    center (gapBlock M u v) a <-> a <= u \/ v <= a := by
  constructor
  next =>
    intro h
    have hz : gapBlock M u v 0 := Or.inr (Or.inl (by unfold interval; grind))
    have hn := h.2 0 hz
    unfold gapBlock interval at hn
    grind
  next =>
    intro h
    refine And.intro ha ?_
    intro x hx
    unfold gapBlock interval at *
    grind

theorem gap_block_bound (M u v x : Rat) (hu : 0 <= u) (huv : u < v)
    (hvM : v <= M) (hx : gapBlock M u v x) : interval (-(3*M)) (3*M) x := by
  unfold gapBlock interval at *
  grind

theorem gap_block_zero (M u v : Rat) (hu : 0 <= u) : gapBlock M u v 0 := by
  unfold gapBlock interval
  grind

/-- Shifted union: only these bounds and local center predicates are required. -/
def shiftedUnion {n : Nat} (K : Fin n -> Rat -> Prop) (t : Fin n -> Rat) (x : Rat) : Prop :=
  exists i, K i (x-t i)

theorem union_center_iff {n : Nat} (K : Fin n -> Rat -> Prop) (t : Fin n -> Rat)
    (W a : Rat) (ha : 0 <= a)
    (hb : forall i x, K i x -> interval (-W) W x)
    (hsep : forall i j, Not (i = j) -> t i + 2*W+a < t j \/ t j + 2*W+a < t i) :
    center (shiftedUnion K t) a <-> forall i, center (K i) a := by
  constructor
  next =>
    intro h i
    refine And.intro ha ?_
    intro x hx
    have hm : shiftedUnion K t (x+t i) := by
      refine Exists.intro i ?_
      have he : x+t i-t i = x := by grind
      rw [he]
      exact hx
    have hn := h.2 (x+t i) hm
    rcases hn with hn | hn
    next =>
      obtain ⟨j, hj⟩ := hn
      have b1 := hb i x hx
      have b2 := hb j (x+t i-a-t j) hj
      have he : j = i := by
        by_cases hji : j = i
        next => exact hji
        next =>
          have hs := hsep j i hji
          unfold interval at b1 b2
          grind
      subst j
      have he : x+t i-a-t i = x-a := by grind
      rw [he] at hj
      exact Or.inl hj
    next =>
      obtain ⟨j, hj⟩ := hn
      have b1 := hb i x hx
      have b2 := hb j (x+t i+a-t j) hj
      have he : j = i := by
        by_cases hji : j = i
        next => exact hji
        next =>
          have hs := hsep j i hji
          unfold interval at b1 b2
          grind
      subst j
      have he : x+t i+a-t i = x+a := by grind
      rw [he] at hj
      exact Or.inr hj
  next =>
    intro h
    refine And.intro ha ?_
    intro x hx
    obtain ⟨i, hi⟩ := hx
    have hn := (h i).2 (x-t i) hi
    rcases hn with hn | hn
    next =>
      apply Or.inl
      refine Exists.intro i ?_
      have he : x-a-t i = x-t i-a := by grind
      rw [he]
      exact hn
    next =>
      apply Or.inr
      refine Exists.intro i ?_
      have he : x+a-t i = x-t i+a := by grind
      rw [he]
      exact hn

/-- A bounded cluster plus two remote anchor intervals. -/
def withAnchors (K : Rat -> Prop) (M P x : Rat) : Prop :=
  K x \/ interval (P-M) (P+M) x \/ interval (3*P-M) (3*P+M) x

/-- Below M, anchors neither rescue a missing cluster neighbor nor cause one. -/
theorem anchors_small (K : Rat -> Prop) (M B P a : Rat)
    (ha : 0 <= a) (haM : a <= M) (hP : B+2*M < P)
    (hB : 0 <= B) (hb : forall x, K x -> interval 0 B x) :
    center (withAnchors K M P) a <-> center K a := by
  constructor
  next =>
    intro h
    refine And.intro ha ?_
    intro x hx
    have hn := h.2 x (Or.inl hx)
    have hbx := hb x hx
    unfold withAnchors interval at hn hbx
    grind
  next =>
    intro h
    refine And.intro ha ?_
    intro x hx
    rcases hx with hx | hx | hx
    next =>
      have hn := h.2 x hx
      rcases hn with hn | hn
      next => exact Or.inl (Or.inl hn)
      next => exact Or.inr (Or.inl hn)
    next =>
      have hn := interval_neighbor (P-M) (P+M) x a M (by grind) ha haM hx
      rcases hn with hn | hn
      next => exact Or.inl (Or.inr (Or.inl hn))
      next => exact Or.inr (Or.inr (Or.inl hn))
    next =>
      have hn := interval_neighbor (3*P-M) (3*P+M) x a M (by grind) ha haM hx
      rcases hn with hn | hn
      next => exact Or.inl (Or.inr (Or.inr hn))
      next => exact Or.inr (Or.inr (Or.inr hn))

/-- Above M, testing both anchor midpoints forces the mutual anchor-distance
    band, but then no point in the nonempty cluster has a neighbor. -/
theorem anchors_large (K : Rat -> Prop) (M B P a : Rat)
    (hM : 0 < M) (hB : 0 <= B) (hP : B+2*M < P) (ha : M < a)
    (hb : forall x, K x -> interval 0 B x) (hne : exists x, K x) :
    Not (center (withAnchors K M P) a) := by
  intro h
  have hp : withAnchors K M P P := Or.inr (Or.inl (by unfold interval; grind))
  have h3p : withAnchors K M P (3*P) := Or.inr (Or.inr (by unfold interval; grind))
  have h1 := h.2 P hp
  have h3 := h.2 (3*P) h3p
  have band1 : interval (P-B) P a \/ interval (2*P-M) (2*P+M) a := by
    unfold withAnchors interval at h1
    unfold interval
    rcases h1 with h1 | h1
    next =>
      rcases h1 with h1 | h1 | h1
      next => have h1b := hb _ h1; unfold interval at h1b; grind
      next => grind
      next => grind
    next =>
      rcases h1 with h1 | h1 | h1
      next => have h1b := hb _ h1; unfold interval at h1b; grind
      next => grind
      next => grind
  have band3 : interval (3*P-B) (3*P) a \/ interval (2*P-M) (2*P+M) a := by
    unfold withAnchors interval at h3
    unfold interval
    rcases h3 with h3 | h3
    next =>
      rcases h3 with h3 | h3 | h3
      next => have h3b := hb _ h3; unfold interval at h3b; grind
      next => grind
      next => grind
    next =>
      rcases h3 with h3 | h3 | h3
      next => have h3b := hb _ h3; unfold interval at h3b; grind
      next => grind
      next => grind
  have band : interval (2*P-M) (2*P+M) a := by
    unfold interval at band1 band3
    unfold interval
    grind
  obtain ⟨x, hx⟩ := hne
  have hbx := hb x hx
  have hn := h.2 x (Or.inl hx)
  unfold withAnchors interval at hn hbx band
  rcases hn with hn | hn
  next =>
    rcases hn with hn | hn | hn
    next => have hnb := hb _ hn; unfold interval at hnb; grind
    next => grind
    next => grind
  next =>
    rcases hn with hn | hn | hn
    next => have hnb := hb _ hn; unfold interval at hnb; grind
    next => grind
    next => grind


/-- The arithmetic placement has linear span in the number of gaps. -/
def position {n : Nat} (M : Rat) (i : Fin n) : Rat :=
  3*M + (i.val : Rat)*(8*M)

def cluster {n : Nat} (M : Rat) (u v : Fin n -> Rat) : Rat -> Prop :=
  shiftedUnion (fun i => gapBlock M (u i) (v i)) (position M)

def realizer {n : Nat} (M : Rat) (u v : Fin n -> Rat) : Rat -> Prop :=
  withAnchors (cluster M u v) M ((n : Rat)*(8*M)+3*M)

theorem position_bounds {n : Nat} (M : Rat) (hM : 0 < M) (i : Fin n) :
    3*M <= position M i /\ position M i + 3*M <= (n : Rat)*(8*M) := by
  have hi : i.val+1 <= n := by omega
  have hc : ((i.val : Rat)+1) <= (n : Rat) := by
    have h := Rat.natCast_le_natCast.mpr hi
    simpa [Rat.natCast_add] using h
  have h0 := Rat.natCast_nonneg (a := i.val)
  have h1 := Rat.mul_le_mul_of_nonneg_right h0 (show 0 <= 8*M by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hc (show 0 <= 8*M by grind)
  rw [Rat.add_mul] at h2
  simp at h1 h2
  unfold position
  grind

theorem position_step {n : Nat} (M : Rat) (hM : 0 < M) (i j : Fin n)
    (hij : i.val+1 <= j.val) : position M i + 7*M < position M j := by
  have hc : ((i.val : Rat)+1) <= (j.val : Rat) := by
    have h := Rat.natCast_le_natCast.mpr hij
    simpa [Rat.natCast_add] using h
  have h := Rat.mul_le_mul_of_nonneg_right hc (show 0 <= 8*M by grind)
  rw [Rat.add_mul] at h
  simp at h
  unfold position
  grind

theorem position_separation {n : Nat} (M a : Rat) (hM : 0 < M) (ha : a <= M)
    (i j : Fin n) (hij : Not (i=j)) :
    position M i+2*(3*M)+a < position M j \/
    position M j+2*(3*M)+a < position M i := by
  have hne : Not (i.val=j.val) := fun h => hij (Fin.ext h)
  have h : i.val+1 <= j.val \/ j.val+1 <= i.val := by omega
  rcases h with h | h
  next => have hs := position_step M hM i j h; grind
  next => have hs := position_step M hM j i h; grind

theorem cluster_bound {n : Nat} (M : Rat) (u v : Fin n -> Rat)
    (hM : 0 < M) (hu : forall i, 0 <= u i) (huv : forall i, u i < v i)
    (hv : forall i, v i <= M) (x : Rat) (hx : cluster M u v x) :
    interval 0 ((n : Rat)*(8*M)) x := by
  obtain ⟨i,hi⟩ := hx
  have hp := position_bounds M hM i
  have hb := gap_block_bound M (u i) (v i) (x-position M i) (hu i) (huv i) (hv i) hi
  unfold interval at *
  grind

theorem cluster_nonempty {n : Nat} (hn : 0 < n) (M : Rat) (u v : Fin n -> Rat)
    (hu : forall i, 0 <= u i) : exists x, cluster M u v x := by
  let i : Fin n := ⟨0, hn⟩
  refine ⟨position M i, i, ?_⟩
  have h : position M i-position M i = 0 := by grind
  rw [h]
  exact gap_block_zero M (u i) (v i) (hu i)

/-- The complete finite-gap realization theorem over rationals, with no
    arbitrary real compactness assumption in this formal statement. -/
theorem finite_gap_realization {n : Nat} (hn : 0 < n) (M : Rat)
    (u v : Fin n -> Rat) (hM : 0 < M)
    (hu : forall i, 0 <= u i) (huv : forall i, u i < v i) (hv : forall i, v i <= M)
    (a : Rat) : center (realizer M u v) a <->
    0 <= a /\ a <= M /\ forall i, a <= u i \/ v i <= a := by
  let B : Rat := (n : Rat)*(8*M)
  let P : Rat := B+3*M
  have hB : 0 <= B := by
    have h := Rat.mul_le_mul_of_nonneg_right (Rat.natCast_nonneg (a := n)) (show 0 <= 8*M by grind)
    simpa [B] using h
  have hP : B+2*M < P := by unfold P; grind
  have hb : forall x, cluster M u v x -> interval 0 B x := by
    intro x hx
    exact cluster_bound M u v hM hu huv hv x hx
  have hne := cluster_nonempty hn M u v hu
  change center (withAnchors (cluster M u v) M P) a <-> _
  by_cases ha : 0 <= a
  next =>
    by_cases haM : a <= M
    next =>
      rw [anchors_small (cluster M u v) M B P a ha haM hP hB hb]
      change center (shiftedUnion (fun i => gapBlock M (u i) (v i)) (position M)) a <-> _
      rw [union_center_iff _ _ (3*M) a ha]
      next =>
        constructor
        next =>
          intro h
          refine ⟨ha,haM,?_⟩
          intro i
          exact (gap_center M (u i) (v i) a (hu i) (huv i) (hv i) ha haM).mp (h i)
        next =>
          intro h i
          exact (gap_center M (u i) (v i) a (hu i) (huv i) (hv i) ha haM).mpr (h.2.2 i)
      next =>
        intro i x hx
        exact gap_block_bound M (u i) (v i) x (hu i) (huv i) (hv i) hx
      next =>
        exact position_separation M a hM haM
    next =>
      have hn := anchors_large (cluster M u v) M B P a hM hB hP (by grind) hb hne
      grind
  next => unfold center; grind

/-- Empty gap list: one interval realizes [0,M], including M=0. -/
theorem no_gap_realization (M a : Rat) (hM : 0 <= M) :
    center (interval (-M) M) a <-> 0 <= a /\ a <= M := by
  constructor
  next =>
    intro h
    have h0 : interval (-M) M 0 := by unfold interval; grind
    have hh := h.2 0 h0
    have ha := h.1
    unfold interval at hh
    grind
  next =>
    intro h
    refine ⟨h.1, ?_⟩
    intro x hx
    exact interval_neighbor (-M) M x a M (by grind) h.1 h.2 hx

end CenterConverse98

#print axioms CenterConverse98.gap_center
#print axioms CenterConverse98.gap_block_bound
#print axioms CenterConverse98.gap_block_zero
#print axioms CenterConverse98.union_center_iff
#print axioms CenterConverse98.anchors_small
#print axioms CenterConverse98.anchors_large

#print axioms CenterConverse98.position_bounds
#print axioms CenterConverse98.position_separation
#print axioms CenterConverse98.cluster_bound
#print axioms CenterConverse98.cluster_nonempty
#print axioms CenterConverse98.finite_gap_realization
#print axioms CenterConverse98.no_gap_realization
