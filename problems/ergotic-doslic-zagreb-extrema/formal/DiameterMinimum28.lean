import Std

/-! Arithmetic and finite witnesses for the exact diameter minimum.
    The published regular-graph maximum-diameter and flip-connectivity
    theorems, and the graph interpretations of the counts, are prose premises. -/
namespace DiameterMinimum28

-- Integer overlap for adjacent even degrees. q,r are quotient/remainder
-- when dividing n by 2*m+1. The conclusion is stronger than needed (it
-- bounds n itself rather than floor(n/2)).
theorem even_degree_overlap (m q r : Int)
    (hm : 3 ≤ m) (hq : 2 ≤ q) (_hr : 0 ≤ r) (hrmax : r ≤ 2*m) :
    (2*m+1)*q+r ≤ 2*(m-1)*(3*q-(if r=0 then 3 else if r≤2 then 2 else 1)+1) := by
  have hnon : 0 ≤ 4*m-7 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hq hnon
  split
  · grind
  · split <;> grind

-- The degree-four interval reaches floor(n/2)-1 for n>=15.
theorem quartic_overlap (q r N : Int)
    (hq : 3 ≤ q) (hr : 0 ≤ r) (hrmax : r ≤ 4)
    (hN : 2*N ≤ 5*q+r ∧ 5*q+r < 2*N+2) :
    N ≤ 3*q-(if r=0 then 3 else if r≤2 then 2 else 1)+1 := by
  split
  · omega
  · split <;> omega

-- If the order is small relative to 2m, an intermediate desired diameter
-- above the m-th power diameter is impossible, except none: use N<=2m+1.
theorem small_degree_interval (m N D : Nat)
    (hm : 3≤m) (hN : N≤2*m+1) (hD : 2≤D)
    (hprev : (m-1)*D < N) : N > m*(D-1) := by
  -- If D>=4 then (m-1)*D>=4(m-1)>2m+1.
  have hd : D≤3 := by
    by_cases hn : D≤3
    · exact hn
    · have hd' : 4≤D := by omega
      have h := Nat.mul_le_mul_left (m-1) hd'
      omega
  by_cases hd2 : D=2
  · subst D
    simp at hprev ⊢
    omega
  · have hd3 : D=3 := by omega
    subst D
    have hm3 : m=3 := by omega
    subst m
    omega

-- Discrete intermediate value: a diameter sequence with upward jumps at
-- most one cannot skip a value between its first and final terms.
theorem discrete_intermediate (xs : List Nat) (D a b : Nat)
    (hfirst : xs.head? = some a) (hlast : xs.getLast? = some b)
    (ha : a≤D) (hb : D≤b)
    (hstep : ∀ i : Nat, (hi : i+1 < xs.length) → xs[i+1]'hi ≤ xs[i]'(by omega)+1) :
    D ∈ xs := by
  induction xs generalizing a with
  | nil => simp at hfirst
  | cons x xs ih =>
    simp at hfirst
    subst a
    by_cases h : x=D
    · simp [h]
    cases xs with
    | nil => simp at hlast; omega
    | cons y ys =>
      have hxy := hstep 0 (by simp)
      simp at hxy
      have hy : y≤D := by omega
      have hr : D ∈ y::ys := by
        apply ih y (by simp) (by simpa using hlast) hy
        intro i hi
        have hs := hstep (i+1) (by simp at hi ⊢; omega)
        simpa using hs
      simp [hr]

-- All degrees are positive; for a nonregular graph with a leaf and a
-- vertex of degree at least 3, a path telescopes to the following gap.
-- In the leaf-free case >=2 exceptional edge contributions, each >=B,
-- or a single exceptional edge with even degree gap >=2, give 2B.
theorem convex_lower_gap (A B S : Rat)
    (_hA : 0<A) (hB : A≤B) (h : A+B≤S ∨ 2*B≤S) : A+B≤S := by grind

-- If all degree differences vanish except one, the handshaking parity
-- forces its nonzero magnitude to be at least two.
theorem even_single_gap (d : Nat) (hp : 0<d) (he : d%2=0) : 2≤d := by omega

-- A connected degree-3 block with precisely one outgoing edge has odd
-- order. If it has at least five vertices and n=9, the remaining tail
-- is even and has length at least two; eccentricity of the port >=2.
theorem exceptional_tail (h l e : Nat)
    (hn : h+l=9) (hh : 5≤h) (hl : 1≤l) (hp : (3*h-1)%2=0)
    (he : 2≤e) : 4≤l+e := by omega

-- Order, port eccentricity, and excess for the three infinite prism
-- families. Here m is the order of the cycle in the prism.
theorem prism_horizontal_odd (k : Nat) (hk : 1≤k) :
    let m := 2*k+1
    let b := 2*m+1
    let e := k+2
    b=e+1+3*k ∧ e≤3*k := by dsimp; omega

theorem prism_rung_odd (k : Nat) (hk : 1≤k) :
    let m := 2*k+1
    let b := 2*m+1
    let e := k+1
    b=e+1+(3*k+1) ∧ e≤3*k+1 := by dsimp; omega

theorem prism_rung_even (k : Nat) (hk : 2≤k) :
    let m := 2*k
    let b := 2*m+1
    let e := k+1
    b=e+1+(3*k-1) ∧ e≤3*k-1 := by dsimp; omega

theorem tail_parameters (b e r D : Nat) (hb : b=e+1+r)
    (he : e≤r) (hD : r+2≤D) :
    2≤D-e ∧ b+(D-e)=D+1+r := by omega

-- Exact lower-degree and distance witnesses for the two small exceptional
-- orders. No native evaluation axiom: all checks below are kernel reductions.
abbrev Edges := List (Nat × Nat)

def adjacent (g : Edges) (u v : Nat) : Bool :=
  g.any fun e => (e.1==u && e.2==v) || (e.1==v && e.2==u)

def degree (n : Nat) (g : Edges) (u : Nat) : Nat :=
  ((List.range n).filter (adjacent g u)).length

def reachable (n : Nat) (g : Edges) (s : Nat) : Nat → List Nat
  | 0 => [s]
  | k+1 => let old := reachable n g s k
           (List.range n).filter fun v => old.contains v || old.any (adjacent g v)

def within (n : Nat) (g : Edges) (d : Nat) : Bool :=
  (List.range n).all fun u => (reachable n g u d).length == n

def diamCheck (n : Nat) (g : Edges) (d : Nat) : Bool :=
  within n g d && !(within n g (d-1))

def cutCount (n : Nat) (g : Edges) (j : Nat) : Nat :=
  (g.filter fun (u,v) => (degree n g u < j) != (degree n g v < j)).length

def g9 : Edges := [(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(0,6),(6,7),(7,8),(8,3)]

def g11 : Edges := [(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4),
  (6,8),(6,9),(6,10),(7,8),(7,9),(7,10),(8,9),(8,10),(9,10),(0,5),(1,5),(5,6),(5,7)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem g9_check : (List.range 9).map (degree 9 g9) = [3,3,3,3,3,3,2,2,2] ∧
    diamCheck 9 g9 3 = true ∧ cutCount 9 g9 2 = 0 ∧ cutCount 9 g9 3 = 2 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem g11_check : (List.range 11).map (degree 11 g11) = List.replicate 11 4 ∧
    diamCheck 11 g11 4 = true := by decide

#print axioms even_degree_overlap
#print axioms quartic_overlap
#print axioms small_degree_interval
#print axioms discrete_intermediate
#print axioms convex_lower_gap
#print axioms even_single_gap
#print axioms exceptional_tail
#print axioms prism_horizontal_odd
#print axioms prism_rung_odd
#print axioms prism_rung_even
#print axioms tail_parameters
#print axioms g9_check
#print axioms g11_check
end DiameterMinimum28
