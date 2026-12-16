import Lean
set_option linter.unusedVariables false

namespace Frontier17

def left (L i : Int) : Int := min i (L-i+1)
def right (L i : Int) : Int := min (i+1) (L-i)
def mid (m i : Int) : Int := max (m-i) (i-m)

theorem frontier_cover (L m i k : Int)
    (hL : 2 ≤ L) (hm : L ≤ 2*m) (hm' : 2*m ≤ L+1)
    (hi : 0 ≤ i) (hi' : i ≤ L) (hk : 0 ≤ k) (hk' : k < L) :
    mid m i ≤ min (mid m k) (mid m (k+1)) ∨
    left L i ≤ min (left L k) (left L (k+1)) ∨
    right L i ≤ min (right L k) (right L (k+1)) := by
  unfold mid left right
  omega

theorem frontier_opposite (L m k : Int)
    (hL : 2 ≤ L) (hm : L ≤ 2*m) (hm' : 2*m ≤ L+1)
    (hk : 0 ≤ k) (hk' : k < L) :
    ((left L k < left L (k+1)) ∧ (mid m (k+1) < mid m k)) ∨
    ((mid m k < mid m (k+1)) ∧ (right L (k+1) < right L k)) := by
  unfold mid left right
  omega

theorem ordered_cross_impossible (bj an ak bn : Int)
    (h1 : bj < an) (h2 : an ≤ ak) (h3 : ak < bn) (h4 : bn ≤ bj) : False := by omega

theorem opposite_tails_distinguished (au av bu bv d e : Int)
    (h1 : au < av) (h2 : bv < bu) :
    ¬ ((au+d=av+e) ∧ (bu+d=bv+e)) := by omega

theorem edge_below_vertex (L m i k : Int)
    (hL : 2 ≤ L) (hm : L ≤ 2*m) (hm' : 2*m ≤ L+1)
    (hi : 0 ≤ i) (hi' : i < L) (hk : 0 ≤ k) (hk' : k ≤ L) :
    min (mid m i) (mid m (i+1)) < mid m k ∨
    min (left L i) (left L (i+1)) < left L k ∨
    min (right L i) (right L (i+1)) < right L k := by
  unfold mid left right
  omega

#print axioms edge_below_vertex
#print axioms frontier_cover
#print axioms frontier_opposite
#print axioms ordered_cross_impossible
#print axioms opposite_tails_distinguished
end Frontier17
