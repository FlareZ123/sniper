import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace LeafJoinedReview59

-- A finite padded d-ary rooted expression. `base` is a terminal edge.
-- Forests retain child order merely to express a finite product.
mutual
  inductive Expr : Type
    | base : Expr
    | node : Forest → Expr
  inductive Forest : Type
    | nil : Forest
    | cons : Expr → Forest → Forest
end

-- Equal and distinct fixed-terminal-colour counts, evaluated at q.
-- `forestCounts` implements series with an edge followed by parallel product.
mutual
  def counts (q : Rat) : Expr → Rat × Rat
    | .base => (0, 1)
    | .node fs => forestCounts q fs
  def forestCounts (q : Rat) : Forest → Rat × Rat
    | .nil => (1, 1)
    | .cons e fs =>
      let c := counts q e
      let a := forestCounts q fs
      ((q-1)*c.2*a.1, (c.1+(q-2)*c.2)*a.2)
end

def chromatic (q : Rat) (e : Expr) := q*(counts q e).1+q*(q-1)*(counts q e).2
-- Extra root-terminal edge (root of a nonbase padded tree has a free degree).
def withEdge (q : Rat) (e : Expr) := q*(q-1)*(counts q e).2

-- Exact recursively defined domain on which every graph and every
-- root-terminal-edge augmentation in the expression are nonzero.
mutual
  def safe (q : Rat) : Expr → Prop
    | .base => chromatic q .base ≠ 0 ∧ withEdge q .base ≠ 0
    | .node fs => chromatic q (.node fs) ≠ 0 ∧ withEdge q (.node fs) ≠ 0 ∧ forestSafe q fs
  def forestSafe (q : Rat) : Forest → Prop
    | .nil => True
    | .cons e fs => safe q e ∧ forestSafe q fs
end

-- `safe` includes the graph and its edge augmentation at the root.
theorem safe_chromatic (q : Rat) (e : Expr) (h : safe q e) : chromatic q e ≠ 0 := by
  cases e <;> simp [safe] at h <;> exact h.1

theorem safe_edge (q : Rat) (e : Expr) (h : safe q e) : withEdge q e ≠ 0 := by
  cases e with
  | base => exact h.2
  | node _ => exact h.2.1

theorem safe_B (q : Rat) (e : Expr) (h : safe q e) : (counts q e).2 ≠ 0 := by
  intro hb
  have hz : withEdge q e = 0 := by simp [withEdge, hb]
  exact safe_edge q e h hz

-- If the augmented graph and all child augmentations are nonzero,
-- the equal-terminal count at any nonbase expression is nonzero.
theorem forest_A (q : Rat) (hq : q ≠ 1) (fs : Forest) (hs : forestSafe q fs) :
    (forestCounts q fs).1 ≠ 0 := by
  cases fs with
  | nil => simp [forestCounts]
  | cons e fs =>
    have he : safe q e := hs.1
    have hf : forestSafe q fs := hs.2
    have hb := safe_B q e he
    have ha := forest_A q hq fs hf
    simp only [forestCounts]
    grind

theorem nonbase_A (q : Rat) (hq : q ≠ 1) (fs : Forest)
    (h : safe q (.node fs)) : (counts q (.node fs)).1 ≠ 0 := by
  exact forest_A q hq fs h.2.2

-- Cross-multiplied version of R != -1, with no division side condition.
theorem safe_not_minus_one (q : Rat) (e : Expr) (h : safe q e) :
    (counts q e).1 ≠ -(q-1)*(counts q e).2 := by
  intro hz
  have hz' : chromatic q e = 0 := by unfold chromatic; grind
  exact safe_chromatic q e h hz'

-- All three exceptional values are excluded at each nonbase expression.
theorem omission_bridge (q : Rat) (hq : q ≠ 1) (fs : Forest)
    (h : safe q (.node fs)) :
    (counts q (.node fs)).1 ≠ 0 ∧ (counts q (.node fs)).2 ≠ 0 ∧
    (counts q (.node fs)).1 ≠ -(q-1)*(counts q (.node fs)).2 := by
  exact ⟨nonbase_A q hq fs h, safe_B q (.node fs) h, safe_not_minus_one q (.node fs) h⟩

-- Exact forest sizes. A d-ary node uses d child expressions.
def length : Forest → Nat
  | .nil => 0
  | .cons _ fs => length fs + 1

-- Products expressing the rational normalized recursion without division.
def top (q : Rat) (fs : Forest) : Rat := (forestCounts q fs).1
def bottom (q : Rat) (fs : Forest) : Rat := (forestCounts q fs).2

def productB (q : Rat) : Forest → Rat
  | .nil => 1
  | .cons e fs => (counts q e).2 * productB q fs

def productOnePlus (q : Rat) (r : Expr → Rat) : Forest → Rat
  | .nil => 1
  | .cons e fs => (1+r e) * productOnePlus q r fs

theorem top_formula (q : Rat) (fs : Forest) :
    top q fs = (q-1)^(length fs)*productB q fs := by
  cases fs with
  | nil => simp [top, forestCounts, length, productB]
  | cons e fs =>
    have h := top_formula q fs
    simp only [top, forestCounts, length, productB] at h ⊢
    rw [Rat.pow_succ]
    grind

theorem bottom_formula (q : Rat) (r : Expr → Rat) (fs : Forest)
    (hr : ∀ e, (counts q e).1=(q-2)*(counts q e).2*r e) :
    bottom q fs = (q-2)^(length fs)*productB q fs*productOnePlus q r fs := by
  cases fs with
  | nil => simp [bottom, forestCounts, length, productB, productOnePlus]
  | cons e fs =>
    have h := bottom_formula q r fs hr
    have he := hr e
    simp only [bottom, forestCounts, length, productB, productOnePlus] at h ⊢
    rw [Rat.pow_succ]
    grind

-- Pointwise d-ary recursion equation after clearing denominators:
-- r_root * (q-2)^(d+1) * prod(1+r_i) = (q-1)^d,
-- provided the product of child distinct counts is nonzero.
theorem normalized_recursion (q : Rat) (r : Expr → Rat) (fs : Forest)
    (hr : ∀ e, (counts q e).1=(q-2)*(counts q e).2*r e)
    (hb : productB q fs ≠ 0) :
    r (.node fs)*(q-2)^(length fs+1)*productOnePlus q r fs=(q-1)^(length fs) := by
  have htop := top_formula q fs
  have hbot := bottom_formula q r fs hr
  have hroot := hr (.node fs)
  change top q fs=(q-2)*bottom q fs*r (.node fs) at hroot
  rw [htop, hbot] at hroot
  rw [Rat.pow_succ]
  grind

#print axioms safe_chromatic
#print axioms safe_edge
#print axioms safe_B
#print axioms forest_A
#print axioms nonbase_A
#print axioms safe_not_minus_one
#print axioms omission_bridge
#print axioms top_formula
#print axioms bottom_formula
#print axioms normalized_recursion

end LeafJoinedReview59
