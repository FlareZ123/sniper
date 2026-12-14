import Std

namespace TwoApexExposure20

/- The exact incidence transfer from a forward eligibility chain to the
   reverse endpoint chain. The component-joining lemma is the earlier
   ChainSplice25 theorem; this file does not restate its proof. -/
def Covers (H : Nat → Nat → Prop) (c : Nat) (e : Nat × Nat) : Prop :=
  H c e.1 ∧ H c e.2

def Link (H : Nat → Nat → Prop) (c : Nat) (e f : Nat × Nat) : Prop :=
  Covers H c e ∧ Covers H c f

theorem reverse_link_legal (H : Nat → Nat → Prop) (c : Nat → Nat)
    (e : Nat → Nat × Nat) (i : Nat)
    (own : ∀ j, Covers H (c (j+1)) (e j))
    (forward : ∀ j, Covers H (c j) (e j)) :
    Link H (c (i+1)) (e (i+1)) (e i) :=
  ⟨forward (i+1), own i⟩

theorem first_reverse_link (H : Nat → Nat → Prop) (c R : Nat)
    (e : Nat × Nat) (hc : Covers H c e) (hR : R = e.1 ∨ R = e.2) :
    H c R ∧ Covers H c e := by
  refine ⟨?_, hc⟩
  rcases hR with h | h <;> subst R
  · exact hc.1
  · exact hc.2

theorem apex_terminal (H : Nat → Nat → Prop) (a p v : Nat) (e : Nat × Nat)
    (hp : H a p) (he : Covers H a e) (hv : v = e.1 ∨ v = e.2) :
    H a v ∧ H a p := by
  refine ⟨?_, hp⟩
  rcases hv with h | h <;> subst v
  · exact he.1
  · exact he.2

theorem confined_count (f u usedU usedP p h : Nat)
    (_hu : u = f+1) (hp : p = h+1)
    (hcap : usedU ≤ f) (hspare : usedP < p)
    (htotal : usedU + usedP = f+h) : usedU = f ∧ usedP = h := by
  omega

theorem outside_DHP_contradiction (s r untouched available : Nat)
    (_hJ : r ≤ s) (hU : untouched+r=s)
    (hA : available+r=s+2) (dhp : untouched+3 ≤ available) : False := by
  omega

theorem full_J_contradiction (available : Nat) (h : available ≤ 1)
    (dhp : 3 ≤ available) : False := by omega

theorem empty_W_count (p common : Nat) (hp : p=2)
    (hc : common ≤ p) (hdhp : 2 ≤ common) : common=p := by omega

def points : List (Int × Int) := [(0,0),(12,0),(0,12),(3,3),(6,2)]
def halfplanes : List (Int × Int × Int) :=
  [(-1,-1,-8),(-1,-1,0),(-1,-1,1),(-1,-1,2),(-20,-11,-142)]
def support (h : Int × Int × Int) : Nat :=
  (points.zipIdx).foldl (fun acc (p,i) =>
    if h.1*p.1+h.2.1*p.2 ≤ h.2.2 then acc+2^i else acc) 0

def C : List Nat := halfplanes.map support

def pop (x : Nat) : Nat := (List.range 5).countP (fun i => x.testBit i)
def eligible (c x : Nat) : Bool := pop (c &&& x) ≥ 2

def dhp : Bool := (List.range 32).all fun x =>
  pop x < 2 || C.countP (fun c => eligible c x) ≥ pop x

def hullSlots : List Nat := [3,6,5]

def neighbors (mask : Nat) : Nat :=
  C.countP fun c => (hullSlots.zipIdx).any fun (e,i) =>
    mask.testBit i && eligible c e

def popSlots (mask : Nat) : Nat := (List.range 3).countP fun i => mask.testBit i

def strictMargin : Bool := (List.range 8).all fun x =>
  x=0 || neighbors x ≥ popSlots x+1

def fullMargin : Bool := (List.range 8).all fun x =>
  x=0 || neighbors x ≥ popSlots x+2

theorem exact_supports : C=[22,31,31,31,18] := by decide
theorem exact_dhp : dhp=true := by decide
theorem exact_strict : strictMargin=true := by decide
theorem not_full_surplus : fullMargin=false := by decide

def cycle : List (Nat × Nat) := [(3,3),(18,4),(20,0),(12,1),(9,2)]
def validCycle : Bool := cycle.all fun (e,c) => eligible C[c]! e

theorem exact_cycle : validCycle=true := by decide

#print axioms reverse_link_legal
#print axioms first_reverse_link
#print axioms apex_terminal
#print axioms confined_count
#print axioms outside_DHP_contradiction
#print axioms full_J_contradiction
#print axioms empty_W_count
#print axioms exact_supports
#print axioms exact_dhp
#print axioms exact_strict
#print axioms not_full_surplus
#print axioms exact_cycle
end TwoApexExposure20
