import Std

namespace StraightGates66
variable {V : Type} (adj : V → V → Prop) (d : V → Nat)

def Pred (w p : V) : Prop := adj w p ∧ d p + 1 = d w
def UniquePred (w p : V) : Prop :=
  Pred adj d w p ∧ ∀ q, Pred adj d w q → q = p

def Straight (u v w : V) : Prop :=
  adj u v ∧ adj v w ∧ u ≠ w ∧ ¬ adj u w ∧
  ∀ z, adj u z → adj z w → z = v

def Deterministic : Prop :=
  ∀ u v w z, Straight adj u v w → Straight adj u v z → w = z

theorem straight_reverse (sym : ∀ u v, adj u v → adj v u)
    {u v w : V} (h : Straight adj u v w) : Straight adj w v u := by
  obtain ⟨huv, hvw, huw, hno, huniq⟩ := h
  refine ⟨sym _ _ hvw, sym _ _ huv, Ne.symm huw, ?_, ?_⟩
  · intro hwu
    exact hno (sym _ _ hwu)
  · intro z hwz hzu
    exact huniq z (sym _ _ hzu) (sym _ _ hwz)

theorem pred_straight (sym : ∀ u v, adj u v → adj v u)
    (lip : ∀ u v, adj u v → d u ≤ d v + 1 ∧ d v ≤ d u + 1)
    {w p q : V} (hwp : UniquePred adj d w p) (hpq : Pred adj d p q) :
    Straight adj w p q := by
  obtain ⟨⟨hwp, hdp⟩, huniq⟩ := hwp
  obtain ⟨hpq, hdq⟩ := hpq
  refine ⟨hwp, hpq, ?_, ?_, ?_⟩
  · intro heq
    have := congrArg d heq
    omega
  · intro hwq
    have := (lip w q hwq).1
    omega
  · intro z hwz hzq
    apply huniq z
    have hz1 := (lip w z hwz).1
    have hz2 := (lip z q hzq).1
    exact ⟨hwz, by omega⟩

theorem propagate (sym : ∀ u v, adj u v → adj v u)
    (lip : ∀ u v, adj u v → d u ≤ d v + 1 ∧ d v ≤ d u + 1)
    (det : Deterministic adj) {w p q : V}
    (hwp : UniquePred adj d w p) (hpq : Pred adj d p q) :
    UniquePred adj d p q := by
  refine ⟨hpq, ?_⟩
  intro r hpr
  exact det w p r q (pred_straight adj d sym lip hwp hpr)
    (pred_straight adj d sym lip hwp hpq)

theorem different_gates_different_parents
    (sym : ∀ u v, adj u v → adj v u)
    (lip : ∀ u v, adj u v → d u ≤ d v + 1 ∧ d v ≤ d u + 1)
    (det : Deterministic adj) {w z p q : V}
    (hwp : UniquePred adj d w p) (hzp : UniquePred adj d z p)
    (hpq : Pred adj d p q) : w = z := by
  exact det q p w z
    (straight_reverse adj sym (pred_straight adj d sym lip hwp hpq))
    (straight_reverse adj sym (pred_straight adj d sym lip hzp hpq))

-- If a three-vertex simple graph has no isolated vertex, some vertex
-- is incident to both other vertices (the predecessor-triangle argument).
theorem three_vertex_degree (xy xz yz : Prop)
    (hx : xy ∨ xz) (hy : xy ∨ yz) (hz : xz ∨ yz) :
    (xy ∧ xz) ∨ (xy ∧ yz) ∨ (xz ∧ yz) := by
  rcases hx with hxy | hxz
  · rcases hz with hxz | hyz
    · exact Or.inl ⟨hxy,hxz⟩
    · exact Or.inr (Or.inl ⟨hxy,hyz⟩)
  · rcases hy with hxy | hyz
    · exact Or.inl ⟨hxy,hxz⟩
    · exact Or.inr (Or.inr ⟨hxz,hyz⟩)

-- A pair of adjacent vertices on an odd straight cycle have consecutive
-- opposite edges. Index the pair as 0,1. The opposite edges are
-- (h,h+1) and (h+1,h+2), with h+2 strictly within the cycle.
theorem opposite_indices (h L : Nat) (hh : h ≥ 2) (hL : L = 2*h+1) :
    h < h+1 ∧ h+1 < h+2 ∧ h+2 < L ∧ 2*h = L-1 := by omega
theorem opposite_unique (i L : Nat) (hi : i ≥ 1) (hlen : 2*i < L)
    (hadj : L - 2*i = 1) : L = 2*i+1 := by omega

theorem two_doubled_overcap (m n a : Nat) (hm : m ≥ 2) (hn : n ≥ 2)
    (ha : a ≤ 3) : ¬ m+n ≤ a := by omega

#print axioms straight_reverse
#print axioms pred_straight
#print axioms propagate
#print axioms different_gates_different_parents
#print axioms three_vertex_degree
#print axioms opposite_indices
#print axioms opposite_unique
#print axioms two_doubled_overcap
end StraightGates66
