import Std

namespace EarMetric17

-- All coordinates below are nonnegative integral distances. The graph-theoretic
-- bridge is the exact two-endpoint distance formula proved in the manuscript.
def vertexCode (A B L i : Nat) : Nat := min (A+i) (B+L-i)
def edgeCode (A B L i : Nat) : Nat := min (A+i) (B+L-i-1)
def absDiff (a b : Nat) : Nat := max (a-b) (b-a)

theorem midpoint_geodesic (L d m i : Nat)
    (hd : 1 <= d) (hi : i <= L) (hm : 2*m = L ∨ 2*m = L+1) :
    absDiff m i <= L + d - absDiff m i := by
  unfold absDiff
  omega

theorem vertex_mirror_separated (A B L m i j : Nat)
    (hab : B < A) (hm : L <= 2*m) (hi : i < j) (hj : j <= L)
    (hs : i+j=2*m) : vertexCode A B L j < vertexCode A B L i := by
  unfold vertexCode
  omega

theorem edge_mirror_separated (A B L m i j : Nat)
    (hab : B < A) (hm : L <= 2*m) (hi : i < j) (hj : j < L)
    (hs : i+j+1=2*m) : edgeCode A B L j < edgeCode A B L i := by
  unfold edgeCode
  omega

theorem vertex_cross_odd (A B L : Nat) (hab : B < A) (hL : 3 <= L) :
    B < vertexCode A B L 1 := by
  unfold vertexCode
  omega

theorem edge_cross_odd (A B L : Nat) (hab : B < A) (hL : 3 <= L) :
    B < edgeCode A B L 0 := by
  unfold edgeCode
  omega

theorem internal_midpoint_bound (L m i : Nat)
    (hi : 0 < i) (hj : i < L) (hm : 2*m=L ∨ 2*m=L+1) :
    absDiff m i < min m (L-m) ∨ (2*m=L+1 ∧ i=1 ∧ absDiff m i=L-m) := by
  unfold absDiff
  omega

theorem edge_midpoint_bound (L m i : Nat)
    (hi : i < L) (hm : 2*m=L ∨ 2*m=L+1) :
    min (absDiff m i) (absDiff m (i+1)) < min m (L-m) ∨
    (2*m=L+1 ∧ i=0 ∧ min (absDiff m i) (absDiff m (i+1))=L-m) := by
  unfold absDiff
  omega

-- An outside vertex or edge attaining the minimum possible distance to
-- the odd midpoint must be incident to the nearer endpoint.
theorem outside_odd (L m a b : Nat) (hm : 2*m=L+1)
    (hd : min (m+a) (L-m+b) = L-m) : b=0 := by omega

-- Balanced theta: markers are the first interior vertices of two longest paths.
-- At a common interior-vertex level, a marker on one of the two paths is strictly nearer.
theorem theta_vertex_cross (q l k i : Nat)
    (_hq : 1 <= q) (hl : q <= l) (hk : q <= k)
    (hl' : l <= q+1) (hk' : k <= q+1)
    (hi : 1 <= i) (hil : i < l) (hik : i < k)
    (hmark : 2 <= l) :
    i-1 < min (i+1) (l-1+k-i) := by omega

theorem theta_edge_cross (q l k i : Nat)
    (_hq : 1 <= q) (hl : q <= l) (hk : q <= k)
    (hl' : l <= q+1) (hk' : k <= q+1)
    (hil : i < l) (hik : i < k) (hmark : 2 <= l) :
    i-1 < min (i+1) (l-1+k-i-1) := by omega

theorem theta_y_separated (q : Nat) (hq : 1 <= q) : q-1 < q := by omega

-- Two-cycle cactus: if a landmark outside the first cycle cannot distinguish
-- x on it from y outside, the outside distance to its attachment is >= x's.
-- The first/last cycle neighbors provide a landmark strictly closer to x.
theorem cactus_cross (dx dy dz sx : Nat)
    (heq : dx+dz <= dy+dz) (hnear : sx <= dx) : sx < dy+1 := by omega

-- Alternating marking of chronological forcing chains: equal adjacency
-- signatures for two unmarked vertices imply mutually contradictory times.
theorem chronological_separation {V : Type} (time : V → Nat)
    (adj : V → V → Prop) (pred : V → V) (marked : V → Prop)
    (forceRule : ∀ x y, ¬ marked x → y ≠ x → adj (pred x) y → time y < time x)
    (markPred : ∀ x, ¬ marked x → marked (pred x))
    (adjPred : ∀ x, ¬ marked x → adj (pred x) x)
    (x y : V) (hx : ¬ marked x) (hy : ¬ marked y) (hne : x ≠ y) :
    ¬ (∀ z, marked z → (adj z x ↔ adj z y)) := by
  intro h
  have hyx := (h (pred x) (markPred x hx)).mp (adjPred x hx)
  have hxy := (h (pred y) (markPred y hy)).mpr (adjPred y hy)
  have h1 := forceRule x y hx (Ne.symm hne) hyx
  have h2 := forceRule y x hy hne hxy
  omega

def marks (lengths : List Nat) : Nat := (lengths.map (fun k => (k+1)/2)).sum

theorem alternating_count (lengths : List Nat) :
    2 * marks lengths <= lengths.sum + lengths.length := by
  induction lengths with
  | nil => simp [marks]
  | cons n rest ih =>
    simp [marks] at *
    omega

theorem conjecture_density (n z c m : Nat) (h : 2*m <= n+z)
    (hd : n <= 2*c+z+1) : m <= c+z := by omega

#print axioms midpoint_geodesic
#print axioms vertex_mirror_separated
#print axioms edge_mirror_separated
#print axioms vertex_cross_odd
#print axioms edge_cross_odd
#print axioms internal_midpoint_bound
#print axioms edge_midpoint_bound
#print axioms outside_odd
#print axioms theta_vertex_cross
#print axioms theta_edge_cross
#print axioms theta_y_separated
#print axioms cactus_cross
#print axioms chronological_separation
#print axioms alternating_count
#print axioms conjecture_density

end EarMetric17
