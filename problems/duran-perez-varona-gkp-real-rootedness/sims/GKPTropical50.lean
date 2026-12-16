import Std

/-! Discrete core of the two-spectrum tropical onset theorem.
    Analytic face-polynomial localization is proved in the manuscript.
    Here signs are Booleans, widths natural, and height arithmetic rational. -/
namespace GKPTropical50

def realCount (g : Nat) (s t : Bool) : Nat :=
  if g % 2 = 1 then 1 else if s != t then 2 else 0

def deficit (g : Nat) (s t : Bool) : Nat := g-realCount g s t

theorem realCount_le (g : Nat) (s t : Bool) (hg : 0 < g) :
    realCount g s t ≤ g := by
  by_cases hp : g % 2 = 1 <;> cases s <;> cases t <;> simp [realCount, hp] <;> omega

/-- Inserting an intermediate nonzero sample cannot decrease the
    number of real roots predicted by two-term face polynomials. -/
theorem splitReal (a b : Nat) (s u t : Bool) :
    realCount (a+b) s t ≤ realCount a s u + realCount b u t := by
  have h : (a+b)%2=(a%2+b%2)%2 := Nat.add_mod a b 2
  by_cases ha : a % 2 = 1 <;> by_cases hb : b % 2 = 1 <;>
    by_cases hab : (a+b)%2=1 <;> cases s <;> cases u <;> cases t <;>
    simp [realCount, ha, hb, hab] <;> omega

theorem splitDeficit (a b : Nat) (s u t : Bool) (ha : 0 < a) (hb : 0 < b) :
    deficit a s u + deficit b u t ≤ deficit (a+b) s t := by
  have h1 := realCount_le a s u ha
  have h2 := realCount_le b u t hb
  have h3 := realCount_le (a+b) s t (by omega)
  have h4 := splitReal a b s u t
  unfold deficit
  omega

theorem deficit_zero_iff (g : Nat) (s t : Bool) (hg : 0 < g) :
    deficit g s t = 0 ↔ g=1 ∨ (g=2 ∧ s≠t) := by
  by_cases hp : g % 2 = 1 <;> cases s <;> cases t <;> simp [deficit, realCount, hp] <;> omega

theorem deficit_even (g : Nat) (s t : Bool) (hg : 0 < g) :
    deficit g s t % 2 = 0 := by
  by_cases hp : g % 2 = 1 <;> cases s <;> cases t <;> simp [deficit, realCount, hp] <;> omega

abbrev Vertex := Nat × Bool

def totalDeficit (p : Vertex) : List Vertex → Nat
  | [] => 0
  | q::qs => deficit (q.1-p.1) p.2 q.2 + totalDeficit q qs

/-- One valid insertion into a strictly ordered sequence of vertices. -/
inductive InsertVertex : Vertex → List Vertex → List Vertex → Prop where
  | here {a b u : Vertex} {xs : List Vertex}
      (h1 : a.1 < u.1) (h2 : u.1 < b.1) :
      InsertVertex a (b::xs) (u::b::xs)
  | there {a b : Vertex} {xs ys : List Vertex}
      (h : InsertVertex b xs ys) :
      InsertVertex a (b::xs) (b::ys)

theorem oneInsertion (p : Vertex) (xs ys : List Vertex)
    (h : InsertVertex p xs ys) : totalDeficit p ys ≤ totalDeficit p xs := by
  induction h with
  | @here a b u rest h1 h2 =>
    have he : u.1-a.1+(b.1-u.1)=b.1-a.1 := by omega
    have hh := splitDeficit (u.1-a.1) (b.1-u.1) a.2 u.2 b.2 (by omega) (by omega)
    rw [he] at hh
    simp only [totalDeficit]
    omega
  | there _ ih =>
    simp only [totalDeficit]
    omega

inductive Refines (p : Vertex) : List Vertex → List Vertex → Prop where
  | refl (xs) : Refines p xs xs
  | step {xs ys zs} : Refines p xs ys → InsertVertex p ys zs → Refines p xs zs

/-- Arbitrarily many tropical hull refinements, not a finite example. -/
theorem refinementMonotone (p : Vertex) (xs ys : List Vertex)
    (h : Refines p xs ys) : totalDeficit p ys ≤ totalDeficit p xs := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ h2 ih =>
    exact Nat.le_trans (oneInsertion _ _ _ h2) ih

/-- Cross-multiplied chord deviation for model heights c*l-p. -/
def chordDev (a j b : Nat) (l p : Nat → Rat) (c : Rat) : Rat :=
  (b-a : Nat)*(c*l j-p j) -
    (b-j : Nat)*(c*l a-p a) -
    (j-a : Nat)*(c*l b-p b)

def concavityGap (a j b : Nat) (l : Nat → Rat) : Rat :=
  (b-a : Nat)*l j - (b-j : Nat)*l a - (j-a : Nat)*l b

def orderGap (a j b : Nat) (p : Nat → Rat) : Rat :=
  (b-a : Nat)*p j - (b-j : Nat)*p a - (j-a : Nat)*p b

theorem deviationLinear (a j b : Nat) (l p : Nat → Rat) (c : Rat) :
    chordDev a j b l p c = c*concavityGap a j b l-orderGap a j b p := by
  unfold chordDev concavityGap orderGap
  grind

/-- A point on or above every chord becomes strictly exposed when the
    log-spectral concavity term is increased. -/
theorem deviationStrict (a j b : Nat) (l p : Nat → Rat) (c c' : Rat)
    (hc : c < c') (hl : 0 < concavityGap a j b l)
    (hh : 0 ≤ chordDev a j b l p c) :
    0 < chordDev a j b l p c' := by
  have hp := Rat.mul_pos (show 0 < c'-c by grind) hl
  rw [deviationLinear] at hh ⊢
  grind

def strictVisible (J j : Nat) (l p : Nat → Rat) (c : Rat) : Prop :=
  ∀ a b : Nat, a<j → j<b → b≤J → 0 < chordDev a j b l p c

def weakVisible (J j : Nat) (l p : Nat → Rat) (c : Rat) : Prop :=
  ∀ a b : Nat, a<j → j<b → b≤J → 0 ≤ chordDev a j b l p c

theorem visibilityRefines (J j : Nat) (l p : Nat → Rat) (c c' : Rat)
    (hc : c < c')
    (hl : ∀ a b : Nat, a<j → j<b → b≤J → 0 < concavityGap a j b l)
    (hv : weakVisible J j l p c) :
    strictVisible J j l p c' := by
  intro a b ha hb hJ
  exact deviationStrict a j b l p c c' hc (hl a b ha hb hJ) (hv a b ha hb hJ)

/-- A zero-order sample is visible at every positive slope-time. -/
theorem unmissingVisible (J j : Nat) (l p : Nat → Rat) (c : Rat)
    (hc : 0 < c) (hj : p j=0) (hp : ∀ i, 0 ≤ p i)
    (hl : ∀ a b : Nat, a<j → j<b → b≤J → 0 < concavityGap a j b l) :
    strictVisible J j l p c := by
  intro a b ha hb hJ
  rw [deviationLinear]
  have h1 := Rat.mul_pos hc (hl a b ha hb hJ)
  have h2 : 0 ≤ ((b-j : Nat) : Rat)*p a := Rat.mul_nonneg (by grind) (hp a)
  have h3 : 0 ≤ ((j-a : Nat) : Rat)*p b := Rat.mul_nonneg (by grind) (hp b)
  unfold orderGap
  rw [hj]
  grind

/-- The example's adjacent missing run has deficit two; exposing the
    negative sample at index 1 already gives zero deficit before index 2
    is exposed.  true/false encode positive/negative. -/
theorem earlyOnsetExample :
    totalDeficit (0,true) [(3,true)] = 2 ∧
    totalDeficit (0,true) [(1,false),(3,true)] = 0 ∧
    totalDeficit (0,true) [(1,false),(2,true),(3,true)] = 0 := by decide

/-- Exact source spectral samples of the example W_eta(t).
    W=(t-4)(t-6)-eta(6-t)/2+eta^3(t-4)/2. -/
def exampleW (eta t : Rat) : Rat :=
  (t-4)*(t-6)-eta*(6-t)/2+eta^3*(t-4)/2

theorem exampleSamples (eta : Rat) :
    exampleW eta 4 = -eta ∧ exampleW eta 6 = eta^3 ∧
    exampleW eta 2 = 8-2*eta-eta^3 ∧
    exampleW eta 8 = 8+eta+2*eta^3 := by
  unfold exampleW
  constructor <;> grind

/-- Critical cubic after endpoint rescaling:
    4*v^3-(q/4)*v+1 has discriminant q^3/4-432. -/
theorem cubicDiscriminant (q : Rat) :
    -4*4*(-q/4)^3-27*4^2 = q^3/4-432 := by grind

theorem cubicThreshold (q : Rat) :
    0 < q^3/4-432 ↔ 1728 < q^3 := by grind

#print axioms realCount_le
#print axioms splitReal
#print axioms splitDeficit
#print axioms deficit_zero_iff
#print axioms deficit_even
#print axioms oneInsertion
#print axioms refinementMonotone
#print axioms deviationLinear
#print axioms deviationStrict
#print axioms visibilityRefines
#print axioms unmissingVisible
#print axioms earlyOnsetExample
#print axioms exampleSamples
#print axioms cubicDiscriminant
#print axioms cubicThreshold
end GKPTropical50
