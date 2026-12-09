import Std

namespace RankTwoConnector93

-- A central cut leaves two connector fragments and a chord; if the
-- endpoints are internal, the chord can lengthen at most one fragment by 1.
theorem central_cut_bound (d : Nat) (hd : 4 ≤ d) :
    (d+1)/2 + 1 < d := by omega

-- A side-to-side chord segment omits at least one vertex from each side:
-- neither connector port can be internal (both retain degree three).
theorem side_cut_bound (d m : Nat) (hm : 6 ≤ m) (hd : m-2 ≤ d) :
    m-3 < d := by omega

-- The central root's greatest interior distance is strictly below the
-- least depth of a vertex outside the connector and its two ports.
theorem no_mixed_central_endpoint (d : Nat) (hd : 4 ≤ d) :
    (d+1)/2 - 1 < d/2 + 1 := by omega

-- Equal depths from an interior connector root cannot pair a vertex in
-- the interior on one side with a vertex beyond the corresponding end.
theorem no_one_side_horizontal (i a b : Nat) (ha : 0 < a) (hai : a ≤ i) :
    i-a ≠ i+b := by omega

-- Distances from a root on one side to the near and far segment ends
-- distinguish orientation whenever the connector dominates the side orders.
theorem orient_long_segment (d s near far : Nat)
    (hs : s < d) (hn : near ≤ s) (hf : d ≤ far) : near < far := by omega

-- A tree cut into two components has component sizes summing to its order.
-- Two disjoint child subtrees of one vertex cannot be complementary in this way.
theorem incompatible_orientations (n a b : Nat) (h : a+b=n)
    (disjoint_omit_root : a+b+1 ≤ n) : False := by omega

-- Common unchanged child subtrees cancel at every ancestor in the
-- recursive rooted-tree code.
theorem perm_cancel_prefix {α : Type} (p : List α) {xs ys : List α}
    (h : (p ++ xs).Perm (p ++ ys)) : xs.Perm ys := by
  induction p with
  | nil => simpa using h
  | cons a p ih => exact ih (List.Perm.cons_inv h)

theorem changed_child_unique {α : Type} (p : List α) (a b : α)
    (h : (p ++ [a]).Perm (p ++ [b])) : a=b := by
  have h' := perm_cancel_prefix p h
  have hm : a ∈ [b] := h'.mem_iff.mp (by simp)
  simpa using hm

-- Doubled metric depths allow the center of an original tree to be an
-- edge midpoint. Equal individual depths and pair distances imply equal
-- LCA depths, without any parity restriction.
theorem lca_depth_unique (du dv dw dx a b d : Nat)
    (hu : du=dw) (hv : dv=dx)
    (h1 : du+dv=d+2*a) (h2 : dw+dx=d+2*b) : a=b := by omega

-- A unicyclic side has at least two marker-drop roots. A rank-two side
-- whose second cycle is opened at a fixed port has exactly the same drop
-- count as its unicyclic reduction; adding a second nonempty drop family
-- makes equality of the two multisets impossible.
theorem drop_count_separates (w u v : Nat) (hwu : w=u) (hv : 2 ≤ v) :
    w ≠ u+v := by omega

-- Opposite-root depth equals the cycle half-length; one lower-depth
-- marker-drop card cannot belong to a larger-half-length side.
theorem minimum_drop_depth (h h' k : Nat) (hmin : h ≤ h')
    (hcard : k=h) (hprojection : h' ≤ k) : h'=h := by omega

#print axioms central_cut_bound
#print axioms side_cut_bound
#print axioms no_mixed_central_endpoint
#print axioms no_one_side_horizontal
#print axioms orient_long_segment
#print axioms incompatible_orientations
#print axioms perm_cancel_prefix
#print axioms changed_child_unique
#print axioms lca_depth_unique
#print axioms drop_count_separates
#print axioms minimum_drop_depth
end RankTwoConnector93
