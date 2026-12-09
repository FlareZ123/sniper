import Std

/- Independent finite and rational certificates for the two connected-gap
   constructions, arXiv:2612.08785v1 Questions 6.1 and 6.2.
   The real matrix rank and geometric arguments are in the review manuscripts. -/
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace ConnectedFort56

def Fort {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  (∃ v, s v) ∧ ∀ v w, ¬s v → s w → adj v w → ∃ u, u ≠ w ∧ s u ∧ adj v u

def load {V J : Type} (f : J → List V) (js : List J) [DecidableEq V] (v : V) : Nat :=
  (js.filter (fun j => (f j).contains v)).length

def nD (v : Fin 18) : List (Fin 18) :=
  match v.val with
  | 0 => [1,4,5,8,17]
  | 1 => [0,2,3,5]
  | 2 => [1]
  | 3 => [1,4]
  | 4 => [0,3]
  | 5 => [0,1,6,7]
  | 6 => [5]
  | 7 => [5,8]
  | 8 => [0,7]
  | 9 => [17,10,11,13]
  | 10 => [9]
  | 11 => [9,12]
  | 12 => [17,11]
  | 13 => [17,9,14,15]
  | 14 => [13]
  | 15 => [13,16]
  | 16 => [17,15]
  | _ => [0,9,12,13,16]
def dAdj (v w : Fin 18) : Prop := w ∈ nD v
instance (v w : Fin 18) : Decidable (dAdj v w) := inferInstanceAs (Decidable (w ∈ nD v))
def Dfort (j : Fin 10) : List (Fin 18) := match j.val with
  | 0 => [1,2,4,6]
  | 1 => [5,6,8,2]
  | 2 => [3,4,5,6,8]
  | 3 => [7,8,1,2,4]
  | 4 => [9,10,12,14]
  | 5 => [13,14,16,10]
  | 6 => [11,12,13,14,16]
  | 7 => [15,16,9,10,12]
  | _ => [0,17,3,7,11,15]

theorem Dsimple : (∀ v, ¬dAdj v v) ∧ (∀ v w, dAdj v w ↔ dAdj w v) := by decide
theorem Dforts : ∀ j, Fort dAdj (fun v => v ∈ Dfort j) := by unfold Fort; decide
theorem Dload : ∀ v, load Dfort (List.finRange 10) v ≤ 3 := by decide
theorem Dports : load Dfort (List.finRange 10) 2 = 3 ∧ load Dfort (List.finRange 10) 10 = 3 := by decide
theorem Ddegrees : ∀ v, (nD v).length ≤ 5 := by decide

-- The rational bound is exactly the sum of ten fort constraints.
theorem Dcover (w : Fin 18 → Rat) (hn : ∀ v, 0 ≤ w v)
    (hc : ∀ j, 1 ≤ ((Dfort j).map w).sum) :
    10 ≤ 3 * ((List.finRange 18).map w).sum := by
  have h0 := hc 0; have h1 := hc 1; have h2 := hc 2; have h3 := hc 3
  have h4 := hc 4; have h5 := hc 5; have h6 := hc 6; have h7 := hc 7
  have h8 := hc 8; have h9 := hc 9
  have n0 := hn 0; have n1 := hn 1; have n5 := hn 5
  have n9 := hn 9; have n13 := hn 13; have n17 := hn 17
  simp [Dfort, List.finRange] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 ⊢
  grind

-- E: a=0,b=1,c=2,x=3,y=4,u1,u2,u3=5,6,7,v1,v2,v3=8,9,10.
def nE (v : Fin 11) : List (Fin 11) := match v.val with
  | 0 => [1,2,3,5]
  | 1 => [0,2,4,8]
  | 2 => [0,1,7,10]
  | 3 => [0]
  | 4 => [1]
  | 5 => [0,6]
  | 6 => [5,7]
  | 7 => [6,2]
  | 8 => [1,9]
  | 9 => [8,10]
  | _ => [9,2]
def eAdj (v w : Fin 11) : Prop := w ∈ nE v
instance (v w : Fin 11) : Decidable (eAdj v w) := inferInstanceAs (Decidable (w ∈ nE v))
def Efort (j : Fin 4) : List (Fin 11) := match j.val with
  | 0 => [2,5,7,8,9]
  | 1 => [2,5,6,8,10]
  | 2 => [0,6,7,3,4]
  | _ => [1,9,10,3,4]

theorem Esimple : (∀ v, ¬eAdj v v) ∧ (∀ v w, eAdj v w ↔ eAdj w v) := by decide
theorem Eforts : ∀ j, Fort eAdj (fun v => v ∈ Efort j) := by unfold Fort; decide
theorem Eload : ∀ v, load Efort (List.finRange 4) v ≤ 2 := by decide
theorem Eport : ∀ j, (3 : Fin 11) ∈ Efort j ↔ (4 : Fin 11) ∈ Efort j := by decide

def maskMem (b : Nat) (v : Fin 11) : Bool := b.testBit v.val
def isFort (b : Nat) : Bool := b ≠ 0 && (List.finRange 11).all (fun v => maskMem b v ||
  ((nE v).filter (maskMem b)).length != 1)
def fortsE : List Nat := (List.range (2^11)).filter isFort

theorem EfortCount : fortsE.length = 164 := by decide
theorem Eintersect : fortsE.all (fun a => fortsE.all (fun b => a &&& b != 0)) = true := by decide

def forceTrace : List (Fin 11 × Fin 11) := [(3,0),(5,6),(6,7),(7,2),(0,1),(2,10),(10,9),(9,8),(1,4)]
def checkTrace (blue : List (Fin 11)) : List (Fin 11 × Fin 11) → Bool
  | [] => (List.finRange 11).all blue.contains
  | (u,v)::rest => blue.contains u && (nE u).filter (fun w => !blue.contains w) == [v] && checkTrace (v::blue) rest

theorem Eforcing : checkTrace [3,5] forceTrace = true := by decide

theorem Ecover (w : Fin 11 → Rat) (hn : ∀ v, 0 ≤ w v)
    (hc : ∀ j, 1 ≤ ((Efort j).map w).sum) :
    2 ≤ ((List.finRange 11).map w).sum := by
  have h0 := hc 0; have h1 := hc 1; have h2 := hc 2; have h3 := hc 3
  have n0 := hn 0; have n1 := hn 1
  simp [Efort, List.finRange] at h0 h1 h2 h3 ⊢
  grind

-- Arithmetic reductions for all k and hub counts, in scaled rational form.
theorem chainGap (k : Nat) (z m : Rat)
    (hz : 3*z ≥ 7*(k : Rat)+3) (hm : m ≤ 2*(k : Rat)+1) :
    3*(z-m) ≥ k := by grind

theorem hubGap (k r : Nat) (z m : Rat)
    (hz : 3*z ≥ 10*(k : Rat)) (hm : m ≤ 3*(k : Rat)+r) :
    3*(z-m) ≥ (k : Rat)-3*r := by grind

theorem exactEqualityGap (k : Nat) (z f : Nat) (hz : z = 2*k+1) (hf : f = k+1) : z-f = k := by omega

#print axioms Dsimple
#print axioms Dforts
#print axioms Dload
#print axioms Dports
#print axioms Ddegrees
#print axioms Dcover
#print axioms Esimple
#print axioms Eforts
#print axioms Eload
#print axioms Eport
#print axioms EfortCount
#print axioms Eintersect
#print axioms Eforcing
#print axioms Ecover
#print axioms chainGap
#print axioms hubGap
#print axioms exactEqualityGap
end ConnectedFort56
