import Std

/-! Independent finite certificate for the exact integer period-three witness.
Only core/Std. The mean is verified by cross multiplication of integer sums.
The external mathematical review identifies these equalities with the real HK model. -/
namespace HKAlternativeAgent55
abbrev Agent := Fin 5
abbrev Time := Fin 3
abbrev V := Int × Int × Int

def agents : List Agent := [0,1,2,3,4]
def height (t : Time) : Int := if t.val = 0 then 12 else if t.val = 1 then 22 else 24
def pos (t : Time) (i : Agent) : V :=
  if i.val = 0 then (0,0,0)
  else if i.val = 1 then (110,-6,-6)
  else if i.val = 2 then (-6,110,-6)
  else if i.val = 3 then (-6,-6,110)
  else (height t,height t,height t)
def rad (i : Agent) : Nat := if i.val = 4 then 145 else 1
def dist (x y : V) : Nat :=
  (x.1-y.1).natAbs + (x.2.1-y.2.1).natAbs + (x.2.2-y.2.2).natAbs
def neighbors (t : Time) (i : Agent) : List Agent :=
  agents.filter (fun j => dist (pos t i) (pos t j) <= rad i)
def next (t : Time) : Time := ⟨(t.val + 1) % 3, Nat.mod_lt _ (by decide)⟩
def add (x y : V) : V := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)
def scale (k : Int) (x : V) : V := (k*x.1,k*x.2.1,k*x.2.2)
def sumPos (t : Time) (ns : List Agent) : V :=
  ns.foldl (fun z j => add z (pos t j)) (0,0,0)
def stepOK (t : Time) (i : Agent) : Prop :=
  let ns := neighbors t i
  ns.length > 0 ∧ scale (Int.ofNat ns.length) (pos (next t) i) = sumPos t ns
instance (t : Time) (i : Agent) : Decidable (stepOK t i) := by
  unfold stepOK
  infer_instance
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

theorem exactSteps : ∀ (t : Time) (i : Agent), stepOK t i := by decide

theorem strictComparisons : ∀ (t : Time) (i j : Agent),
    dist (pos t i) (pos t j) ≠ rad i := by decide

theorem fourStationary : ∀ (t : Time) (i : Agent), i.val < 4 →
    pos (next t) i = pos t i := by decide

theorem threeDistinct : ∀ (t u : Time), t ≠ u → pos t 4 ≠ pos u 4 := by decide

theorem differentCardinalities : (neighbors 0 4).length = 5 ∧
    (neighbors 1 4).length = 5 ∧ (neighbors 2 4).length = 2 := by decide

theorem returnAfterThree : ∀ (t : Time), next (next (next t)) = t := by decide

#print axioms exactSteps
#print axioms strictComparisons
#print axioms fourStationary
#print axioms threeDistinct
#print axioms differentCardinalities
#print axioms returnAfterThree
end HKAlternativeAgent55
