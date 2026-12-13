import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuotientRing7

def edges : List (Nat × Nat) := [(0,2),(0,5),(1,2),(1,3),(1,5),(2,4),(4,5)]
def ports : List Nat := [3,4,0,3]
def chosen {α : Type} (xs : List α) (m : Nat) : List α :=
  (xs.zipIdx.filter (fun x => m.testBit x.2)).map Prod.fst

def internal (f : Fin 128) := chosen edges f.val
def active (s : Fin 16) := chosen ports s.val
def deg (f : Fin 128) (v : Nat) : Nat :=
  ((internal f).filter (fun e => e.1 == v || e.2 == v)).length
def stubs (s : Fin 16) (v : Nat) : Nat := ((active s).filter (· == v)).length
def mismatch (f : Fin 128) (s : Fin 16) : Nat :=
  ((List.range 6).filter (fun v => (deg f v + stubs s v) % 2 != (if v == 2 then 1 else 0))).length
def connectedNecessary (f : Fin 128) : Bool :=
  (internal f).length ≥ 5 && (List.range 6).all (fun v => deg f v > 0)

-- Exact literal certificate for the connected-internal-cell case.
theorem oneComponent : ∀ (f : Fin 128) (s : Fin 16),
    connectedNecessary f = true → mismatch f s + 2 ≥ (active s).length + 1 := by
  decide

-- A second component already suffices without ANY connectivity hypotheses.
theorem twoComponents : ∀ (f : Fin 128) (s : Fin 16),
    mismatch f s + 4 ≥ (active s).length + 1 := by
  decide

theorem localComponentBound (f : Fin 128) (s : Fin 16) (c : Nat)
    (hc : 1 ≤ c) (h : c = 1 → connectedNecessary f = true) :
    (active s).length + 1 ≤ mismatch f s + 2*c := by
  by_cases h1 : c = 1
  · have hh := oneComponent f s (h h1)
    omega
  · have hh := twoComponents f s
    omega

-- No ordering, seam, or connectivity-state assumption is used in this sum.
def sumQ (xs : List (Nat × Nat × Nat)) : Nat := (xs.map (fun x => x.1)).sum
def sumC (xs : List (Nat × Nat × Nat)) : Nat := (xs.map (fun x => x.2.1)).sum
def sumD (xs : List (Nat × Nat × Nat)) : Nat := (xs.map (fun x => x.2.2)).sum

theorem sumLocal (xs : List (Nat × Nat × Nat))
    (h : ∀ x ∈ xs, x.2.2 + 1 ≤ x.1 + 2*x.2.1) :
    sumD xs + xs.length ≤ sumQ xs + 2*sumC xs := by
  induction xs with
  | nil => simp [sumD, sumQ, sumC]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumD, sumQ, sumC] at ht ⊢
    omega

theorem globalComponentBound (xs : List (Nat × Nat × Nat)) (m : Nat)
    (h : ∀ x ∈ xs, x.2.2 + 1 ≤ x.1 + 2*x.2.1)
    (doubleCount : sumD xs = 2*m) (quotientConnected : sumC xs ≤ m + 1) :
    xs.length ≤ sumQ xs + 2 := by
  have hs := sumLocal xs h
  omega

theorem oddLift (k q odd : Nat) (hq : k ≤ q+2) (hlift : k+q ≤ odd) :
    2*k ≤ odd+2 := by omega

theorem matchingBound (k odd matching : Nat) (hodd : 2*k ≤ odd+2)
    (hcount : odd+2*matching = 14*k) : matching ≤ 6*k+1 := by omega

theorem treeBound (k odd leaves : Nat) (hodd : 2*k ≤ odd+2)
    (hcount : odd+2 = 2*leaves) : k ≤ leaves := by omega

theorem numericalCounterexample :
    6*12+1 < (7*(14*12)+8)/16 ∧
    ((14*12)+8+15)/16 < 12 := by decide

#print axioms oneComponent
#print axioms twoComponents
#print axioms localComponentBound
#print axioms sumLocal
#print axioms globalComponentBound
#print axioms oddLift
#print axioms matchingBound
#print axioms treeBound
#print axioms numericalCounterexample
end QuotientRing7
