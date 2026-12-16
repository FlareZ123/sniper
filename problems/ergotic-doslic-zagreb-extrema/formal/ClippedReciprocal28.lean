import Std

/-! Core rational inequalities for clipped reciprocal Zagreb scores.
    Edge reciprocals are supplied by the graph-degree interpretation in the manuscript.
    The external diameter bound is an explicit hypothesis, not a Lean axiom. -/
namespace ClippedReciprocal28

def lo (x y : Rat) : Rat := if x ≤ y then x else y
def hi (x y : Rat) : Rat := if x ≤ y then y else x
def diff (x y : Rat) : Rat := if x ≤ y then y-x else x-y

def cl (c x y : Rat) : Rat := diff (hi x c) (hi y c)
def tl (c x y : Rat) : Rat := diff (lo x c) (lo y c)

theorem edge_decompose (c x y : Rat) :
    cl c x y + tl c x y + 2 * lo x y = x+y := by
  unfold cl tl diff hi lo
  repeat' split <;> grind

theorem edge_cover (c x y : Rat) (h : c ≤ x ∨ c ≤ y) :
    lo x y + tl c x y ≥ c := by
  unfold tl diff lo
  repeat' split <;> grind

structure E where
  x : Rat
  y : Rat

def total (es : List E) : Rat := (es.map (fun e => e.x+e.y)).sum
def rnd (es : List E) : Rat := (es.map (fun e => lo e.x e.y)).sum
def clipped (c : Rat) (es : List E) : Rat := (es.map (fun e => cl c e.x e.y)).sum
def tail (c : Rat) (es : List E) : Rat := (es.map (fun e => tl c e.x e.y)).sum

theorem sum_decompose (c : Rat) (es : List E) :
    clipped c es + tail c es + 2 * rnd es = total es := by
  induction es with
  | nil => simp [clipped, tail, rnd, total]; grind
  | cons e es ih =>
    simp [clipped, tail, rnd, total, List.sum_cons] at ih ⊢
    have he := edge_decompose c e.x e.y
    grind

theorem sum_cover (c : Rat) (es : List E)
    (h : ∀ e ∈ es, c ≤ e.x ∨ c ≤ e.y) :
    (es.length : Rat) * c ≤ rnd es + tail c es := by
  induction es with
  | nil => simp [rnd, tail]; grind
  | cons e es ih =>
    have he := edge_cover c e.x e.y (h e (by simp))
    have hs := ih (fun z hz => h z (by simp [hz]))
    simp [rnd, tail, List.sum_cons, Rat.natCast_add] at hs ⊢
    grind

-- The hypotheses are normalization by actual degree reciprocals, connectivity,
-- the published modified Randic bound, and absence of edges with both endpoints
-- strictly below the reciprocal threshold.
theorem independent_high_bound (c n D : Rat) (es : List E)
    (hc : 0 ≤ c) (hn : total es = n)
    (hm : n-1 ≤ (es.length : Rat)) (hD : D ≤ 2 * rnd es)
    (hh : ∀ e ∈ es, c ≤ e.x ∨ c ≤ e.y) :
    D/2-c ≤ n*(1-c)-clipped c es := by
  have h1 := sum_decompose c es
  have h2 := sum_cover c es hh
  have h3 := Rat.mul_le_mul_of_nonneg_right hm hc
  grind

-- A path crossing k high-high bridges gains two pendant steps per removed
-- bridge, replacing one original step.  This verifies the parity arithmetic.
theorem split_path_bound (c D S J : Rat) (k : Nat)
    (hc : c ≤ 1/2) (hS : D+(k : Rat) ≤ S)
    (hJ : S/2 - ((k : Rat)+1)*c ≤ J) :
    D/2-c ≤ J := by
  have hk : 0 ≤ (k : Rat) := by grind
  have h := Rat.mul_nonneg hk (show 0 ≤ 1/2-c by grind)
  grind

theorem split_path_odd_gain (c D S J : Rat) (k : Nat)
    (hc : c ≤ 1/2) (hk : 1 ≤ k)
    (hS : D+(k : Rat) ≤ S)
    (hJ : S/2 - ((k : Rat)+1)*c ≤ J) :
    (D+1)/2-2*c ≤ J := by
  have hk' : (1 : Rat) ≤ (k : Rat) := by
    exact Rat.natCast_le_natCast.mpr hk
  have h := Rat.mul_nonneg (show 0 ≤ (k : Rat)-1 by grind) (show 0 ≤ 1/2-c by grind)
  grind

#print axioms edge_decompose
#print axioms edge_cover
#print axioms sum_decompose
#print axioms sum_cover
#print axioms independent_high_bound
#print axioms split_path_bound
#print axioms split_path_odd_gain
end ClippedReciprocal28
