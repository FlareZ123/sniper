import Std
namespace SingleFiveDiamond113
set_option maxRecDepth 20000
set_option maxHeartbeats 0
-- x=0, y=1, a=2, b=3; the only missing edge is xy.
def Adj (u v : Fin 4) : Prop := u ≠ v ∧ ¬((u.val=0 ∧ v.val=1) ∨ (u.val=1 ∧ v.val=0))
instance (u v : Fin 4) : Decidable (Adj u v) := by unfold Adj; infer_instance
def good2 (u a v : Fin 4) : Prop := [u,a,v].Nodup ∧ Adj u a ∧ Adj a v
instance (u a v : Fin 4) : Decidable (good2 u a v) := by unfold good2; infer_instance
def good3 (u a b v : Fin 4) : Prop := [u,a,b,v].Nodup ∧ Adj u a ∧ Adj a b ∧ Adj b v
instance (u a b v : Fin 4) : Decidable (good3 u a b v) := by unfold good3; infer_instance
theorem two_paths : ∀ u v : Fin 4, u ≠ v → ∃ a : Fin 4, good2 u a v := by decide
theorem three_paths : ∀ u v : Fin 4, u ≠ v → ¬(u.val>=2 ∧ v.val>=2) → ∃ a b : Fin 4, good3 u a b v := by decide
theorem no_internal_four : ∀ a b c : Fin 4, ¬([0,a,b,c,1] : List (Fin 4)).Nodup := by decide
-- Both unit edges and exterior two-paths exclude xy between consecutive anchor
-- vertices, the latter by the exact-two-common-neighbors hypothesis.
theorem no_three_segment_ab : ∀ i j : Fin 4, ([2,i,j,3] : List (Fin 4)).Nodup → ¬Adj i j := by decide
-- Every multi-colored B has only one A neighbor; high-degree donors pay at
-- most one unit per C edge and need no needy-B payments.
theorem multi_b (b c : Int) (hb : b>=0) (_hc : c>=0) (h : b+c>=2) : 4+3*b+4*c-8-2*c>=0 := by omega
-- For a multi-colored A, at least two anchor edges give surplus >=2-lambda.
theorem multi_a (s r l p : Int) (hs : s>=2) (hl : l<=1) (hp : p<=r) : 3*s-4-l+r-p>=1 := by omega
-- If it touches a leaf support its core degree is >=3; an attached leaf means
-- no transfers, and there is either a third anchor edge or an exterior edge.
theorem multi_a_touches_leaf (s r l p : Int) (hs : s>=2) (_hr : r>=0) (hd : s+r>=3) (hl : l=0 ∨ l=1) (hp : p<=r) (hq : l=1 → p=0) : 3*s-4-l+r-p>=2 := by omega
-- No anchor leaves: one forced multi-A pays the initial deficit.
theorem no_leaves (D Q : Int) (hq : Q>=1) (hd : D>=1+Q) : D>=2 := by omega
-- Any anchor leaf forces two distinct multi-A, one touching that support.
-- If both anchor hubs have leaves, both multi-A touch a support.
theorem with_leaves (D Q1 Q2 l : Int) (hl : l=1 ∨ l=2) (h1 : Q1>=2) (h2 : Q2>=1) (h3 : l=2 → Q2>=2) (hd : D>=1+Q1+Q2-l) : D>=2 := by omega
end SingleFiveDiamond113
#print axioms SingleFiveDiamond113.two_paths
#print axioms SingleFiveDiamond113.three_paths
#print axioms SingleFiveDiamond113.no_internal_four
#print axioms SingleFiveDiamond113.no_three_segment_ab
#print axioms SingleFiveDiamond113.multi_b
#print axioms SingleFiveDiamond113.multi_a
#print axioms SingleFiveDiamond113.multi_a_touches_leaf
#print axioms SingleFiveDiamond113.no_leaves
#print axioms SingleFiveDiamond113.with_leaves
