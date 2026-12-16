import Std

namespace DefectClosure109

-- A predecessor of a singleton root and the predecessor of an incident
-- edge root agree when both are unique.  The other endpoint's chosen
-- child is NOT required to contain x.
theorem pair_gate {V : Type} (du dv : V -> Nat) (adj : V -> V -> Prop)
    (x p q : V)
    (rootNear : forall z, du z <= dv z + 1 /\ dv z <= du z + 1)
    (lip : forall z, adj x z ->
       du x <= du z + 1 /\ du z <= du x + 1 /\
       dv x <= dv z + 1 /\ dv z <= dv x + 1)
    (hpAdj : adj x p) (hqAdj : adj x q)
    (hp : du p + 1 = du x)
    (hq : min (du q) (dv q) + 1 = min (du x) (dv x))
    (uniqU : forall z, adj x z -> du z + 1 = du x -> z = p)
    (uniqE : forall z, adj x z ->
       min (du z) (dv z) + 1 = min (du x) (dv x) -> z = q) : p = q := by
  by_cases hx : du x <= dv x
  · apply uniqE p hpAdj
    have hl := lip p hpAdj
    rw [Nat.min_eq_left hx, Nat.min_eq_left (by omega : du p <= dv p)]
    exact hp
  · have hn := rootNear x
    have hqL := lip q hqAdj
    have hx' : dv x <= du x := by omega
    rw [Nat.min_eq_right hx'] at hq
    have hq' : dv q <= du q := by
      by_cases hh : dv q <= du q
      · exact hh
      · have hh2 : du q <= dv q := by omega
        rw [Nat.min_eq_left hh2] at hq
        omega
    rw [Nat.min_eq_right hq'] at hq
    have hqr := rootNear q
    have he : du q + 1 = du x := by omega
    exact (uniqU q hqAdj he).symm

-- Equality of omitted gates forces closure of the intersection relative
-- to either of the two induced children.
theorem closed_pair {V : Type} (adj : V -> V -> Prop) (A B : V -> Prop)
    (x p q : V) (hpq : p = q)
    (hA : forall z, adj x z -> (Not (A z) <-> z = p))
    (hB : forall z, adj x z -> (Not (B z) <-> z = q)) :
    forall z, adj x z -> A z -> B z := by
  intro z hz ha
  classical
  by_cases hb : B z
  · exact hb
  · have he := (hB z hz).mp hb
    have hn := (hA z hz).mpr (he.trans hpq.symm)
    exact False.elim (hn ha)

-- Abstract connectedness propagation on finite walks inside A.
inductive WalkWithin {V : Type} (adj : V -> V -> Prop) (A : V -> Prop) : V -> V -> Prop
  | nil {x} : A x -> WalkWithin adj A x x
  | cons {x y z} : A x -> adj x y -> WalkWithin adj A y z -> WalkWithin adj A x z

theorem walk_closed {V : Type} (adj : V -> V -> Prop) (A B : V -> Prop)
    (h : forall x y, A x -> B x -> A y -> adj x y -> B y)
    {x y : V} (w : WalkWithin adj A x y) (hx : B x) : B y := by
  induction w with
  | nil _ => exact hx
  | cons ha hadj rest ih =>
    apply ih
    apply h _ _ ha hx _ hadj
    cases rest with
    | nil h => exact h
    | cons h _ _ => exact h

theorem connected_closed {V : Type} (adj : V -> V -> Prop) (A B : V -> Prop)
    (conn : forall x y, A x -> A y -> WalkWithin adj A x y)
    (h : forall x y, A x -> B x -> A y -> adj x y -> B y)
    (x : V) (ha : A x) (hb : B x) : forall y, A y -> B y := by
  intro y hy
  exact walk_closed adj A B h (conn x y ha hy) hb

-- An intersecting pair of one-loss children must be the same set once
-- the connectedness and equal-gate local closure are established.
theorem equal_of_closed_intersection {V : Type} (adj : V -> V -> Prop)
    (A B : V -> Prop)
    (connA : forall x y, A x -> A y -> WalkWithin adj A x y)
    (connB : forall x y, B x -> B y -> WalkWithin adj B x y)
    (hab : forall x y, A x -> B x -> A y -> adj x y -> B y)
    (hba : forall x y, B x -> A x -> B y -> adj x y -> A y)
    (x : V) (ha : A x) (hb : B x) : forall y, A y <-> B y := by
  intro y
  exact ⟨connected_closed adj A B connA hab x ha hb y,
         connected_closed adj B A connB hba x hb ha y⟩

-- If one side contains strictly more than half of total measure, two
-- such sets cannot be disjoint; this is the arithmetic form used.
theorem half_overlap (M a b inter : Nat) (hu : a+b <= M+inter)
    (ha : M < 2*a) (hb : M < 2*b) : 0 < inter := by omega

-- Root exclusion: removing d defects and the initial root costs d+1
-- ranks, so q such blocks are possible while a-q*(d+1)>=3.
theorem rank_budget (a d q r : Nat) (hr : 3 <= r)
    (h : r+q*(d+1) <= a) : q*(d+1)+3 <= a := by omega

#print axioms pair_gate
#print axioms closed_pair
#print axioms walk_closed
#print axioms connected_closed
#print axioms equal_of_closed_intersection
#print axioms half_overlap
#print axioms rank_budget
end DefectClosure109
