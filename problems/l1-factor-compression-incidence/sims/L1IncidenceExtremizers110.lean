import Lean
open Lean.Grind
namespace L1IncidenceExtremizers110
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]

def absR (x : R) : R := if 0 <= x then x else -x

theorem abs_nonneg (x : R) : 0 <= absR x := by
  unfold absR; split <;> grind

theorem le_abs (x : R) : x <= absR x := by
  unfold absR; split <;> grind

theorem abs_zero (x : R) : absR x = 0 <-> x = 0 := by
  unfold absR; split <;> grind

theorem abs_of_nonneg (x : R) (h : 0 <= x) : absR x = x := by
  simp [absR, h]

theorem abs_of_nonpos (x : R) (h : x <= 0) : absR x = -x := by
  unfold absR; split <;> grind

theorem abs_pos (x : R) (h : x ≠ 0) : 0 < absR x := by
  have hn := abs_nonneg x
  have hz := abs_zero x
  grind

theorem abs_mul (x y : R) : absR (x*y) = absR x * absR y := by
  by_cases hx : 0 <= x <;> by_cases hy : 0 <= y
  . rw [abs_of_nonneg x hx, abs_of_nonneg y hy,
      abs_of_nonneg (x*y) (OrderedRing.mul_nonneg hx hy)]
  . have hy' : y <= 0 := by grind
    rw [abs_of_nonneg x hx, abs_of_nonpos y hy',
      abs_of_nonpos (x*y) (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx hy')]
    grind
  . have hx' : x <= 0 := by grind
    rw [abs_of_nonpos x hx', abs_of_nonneg y hy,
      abs_of_nonpos (x*y) (OrderedRing.mul_nonpos_of_nonpos_of_nonneg hx' hy)]
    grind
  . have hx' : x <= 0 := by grind
    have hy' : y <= 0 := by grind
    rw [abs_of_nonpos x hx', abs_of_nonpos y hy',
      abs_of_nonneg (x*y) (OrderedRing.mul_nonneg_of_nonpos_of_nonpos hx' hy')]
    grind

-- The distance contribution of a single endpoint to a list.
def edgeSum (a : R) : List R -> R
  | [] => 0
  | b :: bs => absR (a-b) + edgeSum a bs

-- Each unordered pair is counted exactly once, by removing the first entry.
def pairSum : List R -> R
  | [] => 0
  | a :: as => edgeSum a as + pairSum as

theorem edge_nonneg (a : R) (xs : List R) : 0 <= edgeSum a xs := by
  induction xs with
  | nil => simp [edgeSum]
  | cons b bs ih =>
    have h := abs_nonneg (a-b)
    simp [edgeSum]; grind

theorem pairs_nonneg (xs : List R) : 0 <= pairSum xs := by
  induction xs with
  | nil => simp [pairSum]
  | cons a as ih =>
    have h := edge_nonneg a as
    simp [pairSum]; grind

theorem edge_zero_iff (a : R) (xs : List R) :
    edgeSum a xs = 0 <-> (forall b, b ∈ xs -> b = a) := by
  induction xs with
  | nil => simp [edgeSum]
  | cons b bs ih =>
    have h1 := abs_nonneg (a-b)
    have h2 := edge_nonneg a bs
    constructor
    . intro he c hc
      have h3 : absR (a-b) = 0 := by
        simp [edgeSum] at he; grind
      have h4 : edgeSum a bs = 0 := by
        simp [edgeSum] at he; grind
      have hab := (abs_zero (a-b)).mp h3
      simp at hc
      rcases hc with h | h
      . grind
      . exact ih.mp h4 c h
    . intro h
      have hb : b = a := h b (by simp)
      have ht : forall c, c ∈ bs -> c = a := by
        intro c hc; exact h c (by simp [hc])
      have hz := ih.mpr ht
      have hz' : absR (a-b) = 0 := (abs_zero (a-b)).mpr (by grind)
      simp [edgeSum, hz, hz']; grind

theorem pairs_zero_iff (xs : List R) :
    pairSum xs = 0 <-> (forall a b, a ∈ xs -> b ∈ xs -> a = b) := by
  induction xs with
  | nil => simp [pairSum]
  | cons a as ih =>
    have h1 := edge_nonneg a as
    have h2 := pairs_nonneg as
    constructor
    . intro h b c hb hc
      have he : edgeSum a as = 0 := by simp [pairSum] at h; grind
      have hp : pairSum as = 0 := by simp [pairSum] at h; grind
      have hAll := (edge_zero_iff a as).mp he
      simp at hb hc
      rcases hb with rfl | hb <;> rcases hc with rfl | hc
      . rfl
      . exact (hAll c hc).symm
      . exact hAll b hb
      . exact ih.mp hp b c hb hc
    . intro h
      have he : edgeSum a as = 0 := (edge_zero_iff a as).mpr (by
        intro b hb; exact h b a (by simp [hb]) (by simp))
      have hp : pairSum as = 0 := ih.mpr (by
        intro b c hb hc; exact h b c (by simp [hb]) (by simp [hc]))
      simp [pairSum,he,hp]; grind

-- Ring-valued list length (repeated addition of one).
def countR : List R -> R
  | [] => 0
  | _ :: xs => countR xs + 1

-- Endpoint contributions are exactly length times the diameter, without a
-- restriction on how many interior points coincide.
theorem endpoint_edges (lo hi : R) (xs : List R)
    (h : forall x, x ∈ xs -> lo <= x ∧ x <= hi) :
    edgeSum lo xs + edgeSum hi xs = countR xs * (hi-lo) := by
  induction xs with
  | nil => simp [edgeSum,countR]; grind
  | cons a as ih =>
    obtain ⟨hl,hh⟩ := h a (by simp)
    have ht : forall x, x ∈ as -> lo <= x ∧ x <= hi := by
      intro x hx; exact h x (by simp [hx])
    have eq1 := abs_of_nonpos (lo-a) (by grind)
    have eq2 := abs_of_nonneg (hi-a) (by grind)
    have eq3 := ih ht
    simp [edgeSum,eq1,eq2,countR]
    grind

-- This is the exact equality characterization behind the real incidence
-- lower bound: remove one minimum and one maximum; all remaining values
-- must be identical, including the case when they equal an endpoint.
theorem range_equality (lo hi : R) (xs : List R) (hlo : lo <= hi)
    (h : forall x, x ∈ xs -> lo <= x ∧ x <= hi) :
    pairSum (lo :: hi :: xs) = (countR xs+1)*(hi-lo) <->
    (forall x y, x ∈ xs -> y ∈ xs -> x=y) := by
  have ee := endpoint_edges lo hi xs h
  have eh := abs_of_nonpos (lo-hi) (by grind)
  have split : pairSum (lo :: hi :: xs) = (countR xs+1)*(hi-lo)+pairSum xs := by
    simp [pairSum, edgeSum, eh]; grind
  rw [split]
  constructor
  . intro eq
    exact (pairs_zero_iff xs).mp (by grind)
  . intro all
    have hz := (pairs_zero_iff xs).mpr all
    grind

-- A nonzero coordinate strictly inside the two extremes has strict slack
-- in the centered pairing bound.  This forces the support of a minimizing
-- primal vector onto the extreme coordinates.
theorem interior_strict (lo hi v x : R) (hl : lo < v) (hh : v < hi)
    (hx : x ≠ 0) : x*(2*v-hi-lo) < absR x*(hi-lo) := by
  have hab : absR (2*v-hi-lo) < hi-lo := by
    unfold absR; split <;> grind
  have hxpos := abs_pos x hx
  have hs := OrderedRing.mul_lt_mul_of_pos_left hab hxpos
  have h := le_abs (x*(2*v-hi-lo))
  rw [abs_mul] at h
  exact Std.lt_of_le_of_lt h hs

-- Pair type: one genuine positive and one genuine negative exceptional
-- dual value.  Orthogonality to its primal edge forces every other dual
-- row to take equal values on its endpoints.  Equal values with opposite
-- weak signs must both vanish.
theorem opposite_equal_zero (x y : R) (hx : 0 <= x) (hy : y <= 0)
    (he : x=y) : x=0 ∧ y=0 := by grind

-- Unique barycentric split for a singleton primal vector using the two
-- hubs; algebraic, no square roots, division or rank axioms.
theorem hub_split (a b x y z : R) (hs : x+y+z=0) (ho : a*x-b*y=0) :
    (a+b)*x = -b*z ∧ (a+b)*y = -a*z := by grind

#print axioms edge_zero_iff
#print axioms pairs_zero_iff
#print axioms endpoint_edges
#print axioms range_equality
#print axioms interior_strict
#print axioms opposite_equal_zero
#print axioms hub_split
end L1IncidenceExtremizers110
