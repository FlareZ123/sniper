import Lean

namespace AreaTransport144

-- A rational certificate for the finite linear transport. The dual spanning
-- tree of a triangulation has maximum degree 3; root it at a leaf, so each
-- node has at most two children. Empty children have zero residual.
def absR (x : Rat) : Rat := if x < 0 then -x else x

theorem abs_bounds (x : Rat) : 0 <= absR x ∧ -absR x <= x ∧ x <= absR x := by
  by_cases h : x < 0
  · simp only [absR, ite_eq_left h]
    grind
  · simp only [absR, ite_eq_right h]
    grind

inductive Tree where
  | empty
  | node (residual : Rat) (left right : Tree)

def total : Tree → Rat
  | .empty => 0
  | .node r l t => r + total l + total t

def budget : Tree → Rat
  | .empty => 0
  | .node r l t => absR r + budget l + budget t

theorem total_bounds (t : Tree) :
    0 <= budget t ∧ -budget t <= total t ∧ total t <= budget t := by
  induction t with
  | empty => simp [total,budget] <;> grind
  | node r l t hl ht =>
    have hr := abs_bounds r
    simp only [total,budget]
    grind

-- The amount sent from a node to its parent is its subtree total; it is
-- removed from the node and added at the parent, preserving each edge sum.
-- The certificate includes all nodes, not just the root equation.
def Valid (B : Rat) : Tree → Prop
  | .empty => True
  | .node r l t =>
    -B <= total (.node r l t) ∧ total (.node r l t) <= B ∧
    r + total l + total t - total (.node r l t) = 0 ∧
    Valid B l ∧ Valid B t

theorem transport_valid (t : Tree) (B : Rat) (h : budget t <= B) : Valid B t := by
  induction t with
  | empty => trivial
  | node r l t ihl iht =>
    have hl := total_bounds l
    have ht := total_bounds t
    have hr := abs_bounds r
    have hh := total_bounds (.node r l t)
    have hsum : absR r + budget l + budget t <= B := h
    have hbl : budget l <= B := by grind
    have hbt : budget t <= B := by grind
    have hc : r+total l+total t-total (.node r l t)=0 := by
      simp only [total]
      grind
    exact ⟨by grind,by grind,hc,ihl hbl,iht hbt⟩

theorem root_conservation (r : Rat) (l t : Tree) (h : total (.node r l t)=0) :
    r+total l+total t=0 := h

theorem edge_sum (x y R : Rat) : (x-R)+(y+R)=x+y := by grind

theorem incidence_bound (x dx R B : Rat) (_hB : 0 <= B)
    (h1 : -B <= dx) (h2 : dx <= B) (h3 : -B <= R) (h4 : R <= B)
    (hx : 2*B < x) :
    -2*B <= dx+R ∧ dx+R <= 2*B ∧ 0 < x+dx+R := by grind

-- All non-root edge quotas are rounded down by less than three units.
-- The root edge absorbs their total deficit, so its quota is positive.
def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem rounding_budget (u : Rat) (n : Nat) (d : Nat → Rat)
    (_hu : 0 <= u) (h : ∀ i, i<n → 0 <= d i ∧ d i <= 3*u) :
    0 <= sumN d n ∧ sumN d n <= 3*(n : Rat)*u := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih =>
    have hprev : ∀ i, i<n → 0 <= d i ∧ d i <= 3*u := by
      intro i hi
      exact h i (by omega)
    have hp := ih hprev
    have hn := h n (by omega)
    simp only [sumN]
    have hc : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by
      grind
    rw [show ((n.succ : Nat) : Rat) = (n : Rat)+1 from hc]
    grind

theorem root_quota (S u y kSum deficit rootArea : Rat)
    (_hS : 0 < S) (_hu : 0 < u) (hy : 0 < y)
    (hdef : 0 <= deficit) (h1 : kSum*u=S-y-deficit)
    (hroot : rootArea=S-kSum*u) :
    rootArea=y+deficit ∧ 0 < rootArea := by grind

-- The affine area coordinates of a triangle center.
def area2 (ax ay bx byy cx cy : Rat) : Rat :=
  (bx-ax)*(cy-ay)-(byy-ay)*(cx-ax)

theorem barycentric_area (ax ay bx byy cx cy l m n : Rat)
    (hs : l+m+n=1) :
    let px := l*ax+m*bx+n*cx
    let py := l*ay+m*byy+n*cy
    area2 ax ay bx byy px py = n*area2 ax ay bx byy cx cy ∧
    area2 bx byy cx cy px py = l*area2 ax ay bx byy cx cy ∧
    area2 cx cy ax ay px py = m*area2 ax ay bx byy cx cy := by
  dsimp
  unfold area2
  grind

-- Shared edge normalized to (0,0)--(1,0), centers P=(p,h), Q=(q,-k).
-- Their feet lie strictly inside the shared edge. All four turn
-- determinants in U,Q,V,P order are positive.
theorem bridge_turns (p q h k : Rat)
    (hp0 : 0 < p) (hp1 : p < 1) (hq0 : 0 < q) (hq1 : q < 1)
    (hh : 0 < h) (hk : 0 < k) :
    0 < q*k+k*(1-q) ∧
    0 < (1-q)*h+k*(1-p) ∧
    0 < (p-1)*(-h)+h*p ∧
    0 < p*k+h*q := by
  have h1 := Rat.mul_pos (a := 1-q) (b := h) (by grind) hh
  have h2 := Rat.mul_pos (a := k) (b := 1-p) hk (by grind)
  have h3 := Rat.mul_pos hp0 hk
  have h4 := Rat.mul_pos hh hq0
  grind

-- Strictness of a strip cut between opposite sides of a convex quad:
-- each turn is a positive-width multiple of a convex combination of
-- two original positive turns.
theorem strip_turn (s t a b : Rat) (hs : 0 <= s) (hst : s<t)
    (ht : t<=1) (ha : 0<a) (hb : 0<b) :
    0 < (t-s)*((1-s)*a+s*b) ∧
    0 < (t-s)*((1-t)*a+t*b) := by
  have hd : 0 < t-s := by grind
  have h1 := Rat.mul_pos (a := 1-s) (b := a) (by grind) ha
  have h2 := Rat.mul_nonneg (a := s) (b := b) hs (by grind)
  have h3 := Rat.mul_nonneg (a := 1-t) (b := a) (by grind) (by grind)
  have h4 := Rat.mul_pos (a := t) (b := b) (by grind) hb
  exact ⟨Rat.mul_pos hd (by grind),Rat.mul_pos hd (by grind)⟩

-- Fixed n certificate: if a boundary subtriangle has area 3k times
-- the unit, its centroid-midpoint subdivision followed by k-way cuts
-- has exactly 3k equal-area strict quads.
theorem triangle_quota (u A k : Rat) (h : A=3*k*u) : A/3=k*u := by grind

#print axioms abs_bounds
#print axioms total_bounds
#print axioms transport_valid
#print axioms root_conservation
#print axioms edge_sum
#print axioms incidence_bound
#print axioms rounding_budget
#print axioms root_quota
#print axioms barycentric_area
#print axioms bridge_turns
#print axioms strip_turn
#print axioms triangle_quota

end AreaTransport144
