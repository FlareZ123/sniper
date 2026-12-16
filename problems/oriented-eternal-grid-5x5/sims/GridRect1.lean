import GridCycleCert1
namespace EternalGridRect1
open EternalGridCycleCert1
open EternalGrid88 (Wins Indep independent_wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def adjacent (cols : Nat) {N : Nat} (u v : Fin N) : Bool :=
  (u.val / cols == v.val / cols && (u.val + 1 == v.val || v.val + 1 == u.val)) ||
  (u.val + cols == v.val || v.val + cols == u.val)

def Orientation (cols : Nat) {N : Nat} (a : Fin N → Fin N → Bool) : Prop :=
  ∀ u v, (a u v || a v u) = adjacent cols u v ∧ (a u v && a v u) = false

theorem arc_adj {cols N : Nat} {a : Fin N → Fin N → Bool} (ha : Orientation cols a) {u v} (h : a u v = true) : adjacent cols u v = true := by
  have hh := (ha u v).1
  simpa [h] using hh.symm

theorem arc_reverse {cols N : Nat} {a : Fin N → Fin N → Bool} (ha : Orientation cols a) {u v} (h : a u v = true) : a v u = false := by
  have hh := (ha u v).2
  simpa [h] using hh

def near {N : Nat} (cols : Nat) (v : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun u => adjacent cols u v)

theorem near_complete {N cols : Nat} (a : Fin N → Fin N → Bool) (ha : Orientation cols a) (u v : Fin N) (h : a u v = true) : u ∈ near cols v := by
  simp [near,arc_adj ha h]

def cycleArcs {U : Type} (c : List U) : Pattern U := c.zip (c.tail ++ c.take 1)
def mkGroup {N : Nat} (D : List (Fin N)) (cs : List (List (Fin N))) : Group (Fin N) :=
  ((List.finRange N).filter (fun u => ! D.contains u), cs.flatMap (fun c => [cycleArcs c, (cycleArcs c).map Prod.swap]))

theorem bound {N cols m : Nat} (groups : List (Group (Fin N)))
    (hcard : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = m)
    (hcover : ∀ g ∈ groups, groupCheck (near cols) g.1 g.2 = true)
    (hunsat : refute (groups.map Prod.snd) [] = true)
    (a : Fin N → Fin N → Bool) (ha : Orientation cols a) (k : Nat) (hw : Wins a k) : k + m ≤ N :=
  certificate_bound a (near cols) (near_complete a ha) (fun u v h => arc_reverse ha h) groups m hcard hcover hunsat k hw

end EternalGridRect1
