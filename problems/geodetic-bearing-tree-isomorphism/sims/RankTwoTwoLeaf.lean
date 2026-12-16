import Std.Tactic.Omega

/-- Rooted attachment trees of maximum degree three, represented by at most
    two children at each vertex. -/
inductive BinTree where
  | leaf : BinTree
  | unary : BinTree -> BinTree
  | binary : BinTree -> BinTree -> BinTree
  deriving DecidableEq, Repr

open BinTree

def leafCount : BinTree -> Nat
  | leaf => 1
  | unary t => leafCount t
  | binary l r => leafCount l + leafCount r

def IsPath : BinTree -> Prop
  | leaf => True
  | unary t => IsPath t
  | binary _ _ => False

def IsY : BinTree -> Prop
  | leaf => False
  | unary t => IsY t
  | binary l r => IsPath l ∧ IsPath r

theorem leafCount_pos (t : BinTree) : 0 < leafCount t := by
  induction t with
  | leaf => simp [leafCount]
  | unary t ih => simpa [leafCount] using ih
  | binary l r ihl ihr => simp [leafCount]; omega

theorem one_leaf_tree_is_path (t : BinTree) (h : leafCount t = 1) : IsPath t := by
  induction t with
  | leaf => simp [IsPath]
  | unary t ih => simpa [IsPath] using ih (by simpa [leafCount] using h)
  | binary l r ihl ihr =>
      have hl := leafCount_pos l
      have hr := leafCount_pos r
      simp [leafCount] at h
      omega

theorem two_leaf_tree_is_y (t : BinTree) (h : leafCount t = 2) : IsY t := by
  induction t with
  | leaf => simp [leafCount] at h
  | unary t ih => simpa [IsY] using ih (by simpa [leafCount] using h)
  | binary l r ihl ihr =>
      have hsum : leafCount l + leafCount r = 2 := by simpa [leafCount] using h
      have hlpos := leafCount_pos l
      have hrpos := leafCount_pos r
      have hl : leafCount l = 1 := by omega
      have hr : leafCount r = 1 := by omega
      exact ⟨ihl hl, ihr hr⟩

def leafSum : List BinTree -> Nat
  | [] => 0
  | t :: ts => leafCount t + leafSum ts

theorem two_leaf_attachment_forest_shape
    (ts : List BinTree) (h : leafSum ts = 2) :
    (∃ t, ts = [t] ∧ IsY t) ∨
    (∃ t u, ts = [t, u] ∧ IsPath t ∧ IsPath u) := by
  cases ts with
  | nil => simp [leafSum] at h
  | cons t rest =>
    cases rest with
    | nil =>
        left
        refine ⟨t, rfl, ?_⟩
        exact two_leaf_tree_is_y t (by simpa [leafSum] using h)
    | cons u rest2 =>
      cases rest2 with
      | nil =>
          have hsum : leafCount t + leafCount u = 2 := by
            simpa [leafSum] using h
          have htpos := leafCount_pos t
          have hupos := leafCount_pos u
          have ht : leafCount t = 1 := by omega
          have hu : leafCount u = 1 := by omega
          exact Or.inr ⟨t, u, rfl, one_leaf_tree_is_path t ht,
            one_leaf_tree_is_path u hu⟩
      | cons v tail =>
          have htpos := leafCount_pos t
          have hupos := leafCount_pos u
          have hvpos := leafCount_pos v
          simp [leafSum] at h
          omega

/-- Degree counts for a connected subcubic graph of cycle rank beta. -/
theorem rank_two_subcubic_degree_identity
    (n n1 n2 n3 edges beta : Nat)
    (hvertices : n = n1 + n2 + n3)
    (hhandshake : n1 + 2*n2 + 3*n3 = 2*edges)
    (hcycle : edges + 1 = n + beta) :
    n3 + 2 = n1 + 2*beta := by
  omega

theorem rank_two_two_leaf_degree_counts
    (n2 n3 edges : Nat)
    (hhandshake : 2 + 2*n2 + 3*n3 = 2*edges)
    (hcycle : edges + 1 = 2 + n2 + n3 + 2) :
    n3 = 4 := by
  have h := rank_two_subcubic_degree_identity
    (n := 2+n2+n3) (n1 := 2) (n2 := n2) (n3 := n3)
    (edges := edges) (beta := 2) rfl hhandshake hcycle
  omega

theorem rank_two_two_leaf_degree_two_count
    (n n2 : Nat) (h : n = 2 + n2 + 4) : n2 + 6 = n := by
  omega

/-- Two odd cycles (one of length at least five), a connector, and two
    off-core vertices give the first possible two-leaf nonblock cactus. -/
theorem rank_two_nonblock_two_leaf_min_order
    (p q d extra n : Nat)
    (hp : 3 <= p) (hq : 3 <= q)
    (hlong : 5 <= p ∨ 5 <= q)
    (hd : 1 <= d) (hextra : 2 <= extra)
    (horder : n + 1 = p + q + d + extra) :
    10 <= n := by
  omega
