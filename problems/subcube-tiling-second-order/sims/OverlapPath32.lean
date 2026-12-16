import Lean

/-! Supporting finite logic and arithmetic for the overlap-sensitive
motif disagreement path. These are not a formalization of the probability
or analytic estimates. -/
namespace OverlapPath32

theorem causal_private {V : Type} (freeA freeB : Nat -> V -> Prop)
    (edge : V -> Prop) (w : V) (q t : Nat)
    (monoA : forall v i j, i <= j -> freeA j v -> freeA i v)
    (monoB : forall v i j, i <= j -> freeB j v -> freeB i v)
    (ht : q <= t) (ha : Not (freeA q w)) (hb : Not (freeB q w))
    (accepted : (forall v, edge v -> freeA t v) \/
                (forall v, edge v -> freeB t v)) : Not (edge w) := by
  intro hw
  rcases accepted with a | b
  · exact ha (monoA w q t ht (a w hw))
  · exact hb (monoB w q t ht (b w hw))

def assigned {V : Type} (edge : Nat -> V -> Prop) (last : Nat)
    (root : V) (i : Nat) (v : V) : Prop :=
  edge i v /\ (if i < last then Not (edge (i+1) v) else Not (v = root))

theorem assigned_disjoint {V : Type} (edge : Nat -> V -> Prop)
    (last i j : Nat) (root v : V) (hij : i < j) (hj : j <= last)
    (chordless : forall p q x, p+1 < q -> edge p x -> edge q x -> False)
    (hi : assigned edge last root i v) (hjv : assigned edge last root j v) : False := by
  have hil : i < last := by omega
  unfold assigned at hi hjv
  simp [hil] at hi
  by_cases hn : j = i+1
  · exact hi.2 (hn ▸ hjv.1)
  · exact chordless i j v (by omega) hi.1 hjv.1

theorem first_power (k r : Nat) (hr : r < k) :
    (k-r-1)+1 = k-r := by omega

theorem overlap_count (k r B : Nat) (hr : r <= k-1) :
    r*B <= (k-1)*B := Nat.mul_le_mul_right B hr

#print axioms causal_private
#print axioms assigned_disjoint
#print axioms first_power
#print axioms overlap_count
end OverlapPath32
