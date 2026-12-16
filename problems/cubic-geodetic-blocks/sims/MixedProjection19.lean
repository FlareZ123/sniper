import Std

namespace MixedProjection19

abbrev Col := Fin 8

def next (k : Col) : Col := ⟨(k.val+1)%8, by omega⟩
def prev (k : Col) : Col := ⟨(k.val+7)%8, by omega⟩

def allowed (a b : Col) : Prop := a = b ∨ b = next a ∨ a = next b
instance (a b : Col) : Decidable (allowed a b) := inferInstanceAs (Decidable (_ ∨ _ ∨ _))

def edgeAt (k a b : Col) : Nat :=
  if (a = k ∧ b = next k) ∨ (b = k ∧ a = next k) then 1 else 0

def cross (p : Col → Bool) (a b : Col) : Nat := if p a = p b then 0 else 1

def one (k a : Col) : Bool := decide (a = k)

def parity (a : Col) : Bool := decide (a.val % 2 = 1)

def move (a b : Col) : Nat := if a = b then 0 else 1

/-- Actual permitted projection edges, checked over all eight classes. -/
theorem singletonEdge : ∀ k a b : Col, allowed a b →
    cross (one k) a b = edgeAt (prev k) a b + edgeAt k a b := by decide

theorem parityEdge : ∀ a b : Col, allowed a b → cross parity a b = move a b := by decide

def cutCount (p : Col → Bool) (a : Col) : List Col → Nat
  | [] => 0
  | b::bs => cross p a b + cutCount p b bs

def edgeCount (k a : Col) : List Col → Nat
  | [] => 0
  | b::bs => edgeAt k a b + edgeCount k b bs

def moveCount (a : Col) : List Col → Nat
  | [] => 0
  | b::bs => move a b + moveCount b bs

def finish (a : Col) : List Col → Col
  | [] => a
  | b::bs => finish b bs

def valid (a : Col) : List Col → Prop
  | [] => True
  | b::bs => allowed a b ∧ valid b bs

/-- Parity of crossing an arbitrary cut along an actual finite walk. -/
theorem cutParity (p : Col → Bool) (a : Col) (bs : List Col) :
    cutCount p a bs % 2 = cross p a (finish a bs) := by
  induction bs generalizing a with
  | nil => simp [cutCount, finish, cross]
  | cons b bs ih =>
    simp only [cutCount, finish]
    have hb := ih b
    cases ha : p a <;> cases hb1 : p b <;> cases hc : p (finish b bs) <;>
      simp [cross, ha, hb1, hc] at hb ⊢ <;> omega

/-- Crossing the singleton class k counts the two adjacent boundaries. -/
theorem singletonWalk (k a : Col) (bs : List Col) (h : valid a bs) :
    cutCount (one k) a bs = edgeCount (prev k) a bs + edgeCount k a bs := by
  induction bs generalizing a with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨hab, hbs⟩ := h
    simp only [cutCount, edgeCount]
    rw [singletonEdge k a b hab, ih b hbs]
    omega

/-- All boundary-count parities of a closed projection agree consecutively. -/
theorem closedBoundaryParity (k a : Col) (bs : List Col)
    (hv : valid a bs) (hc : finish a bs = a) :
    edgeCount (prev k) a bs % 2 = edgeCount k a bs % 2 := by
  have h := cutParity (one k) a bs
  rw [hc] at h
  simp [cross] at h
  rw [singletonWalk k a bs hv] at h
  omega

theorem parityWalk (a : Col) (bs : List Col) (h : valid a bs) :
    cutCount parity a bs = moveCount a bs := by
  induction bs generalizing a with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨hab, hbs⟩ := h
    simp only [cutCount, moveCount]
    rw [parityEdge a b hab, ih b hbs]

/-- The number of interclass edges of a closed ordinary cycle is even. -/
theorem closedMoveEven (a : Col) (bs : List Col)
    (hv : valid a bs) (hc : finish a bs = a) : moveCount a bs % 2 = 0 := by
  have h := cutParity parity a bs
  rw [hc] at h
  simp [cross] at h
  rw [parityWalk a bs hv] at h
  exact h

/-- Rotate an omitted class to zero. At most three base edges cross any
    boundary; parity forces at most two on each of the six remaining ones. -/
theorem omittedClassBudget (b0 b1 b2 b3 b4 b5 b6 b7 : Nat)
    (h0 : b0 = 0) (h7 : b7 = 0)
    (h1 : b1 ≤ 3) (h2 : b2 ≤ 3) (h3 : b3 ≤ 3)
    (h4 : b4 ≤ 3) (h5 : b5 ≤ 3) (h6 : b6 ≤ 3)
    (p1 : b0%2 = b1%2) (p2 : b1%2 = b2%2) (p3 : b2%2 = b3%2)
    (p4 : b3%2 = b4%2) (p5 : b4%2 = b5%2) (p6 : b5%2 = b6%2) :
    b0+b1+b2+b3+b4+b5+b6+b7 ≤ 12 := by omega

/-- If all ordinary roots have internal degree one, the cell incidence
    equality gives its exact residue constraint, even at mixed depths. -/
theorem cellCongruence (o t r q u v : Nat)
    (ho : 3*o = 2*r+2*q+v) (ht : 3*t = 2*u+v) : (q+r)%3 = u%3 := by omega

theorem fourRootNoTT (o t q v : Nat)
    (ho : 3*o = 8+2*q+v) (ht : 3*t = v) : 2 ≤ q := by omega

theorem threeRootLow (o t q v : Nat)
    (ho : 3*o = 6+2*q+v) (ht : 3*t = v) (hq : q ≤ 2) : q = 0 := by omega

/-- A directed base-cycle arc joining equal classes has length divisible by 8. -/
theorem equalClassArc (a n : Nat) (h : (a+n)%8 = a%8) : n%8 = 0 := by omega

/-- Two extra edges cannot complete one or two equal-class arcs into a
    cycle of length divisible by eight. -/
theorem twoExtraImpossible (a b n : Nat) (ha : a%8 = 0) (hb : b%8 = 0)
    (hn : n = a+b+2) (hm : n%8 = 0) : False := by omega

theorem lowBudgetJ (q j : Nat) (h : q ≤ 35) (hcount : 4*j ≤ q)
    (hj : 6 ≤ j) (he : j%2 = 0) : j = 6 ∨ j = 8 := by omega

theorem sixBudget (q a b c d : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b)
    (hc : 3 ≤ c) (hd : 3 ≤ d) (h : 24+a+b+c+d ≤ q) : 36 ≤ q := by omega

theorem eightBudget (q a b c d : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hc : 2 ≤ c) (hd : 2 ≤ d) (h : 32+a+b+c+d ≤ q) : 40 ≤ q := by omega

#print axioms singletonEdge
#print axioms parityEdge
#print axioms cutParity
#print axioms singletonWalk
#print axioms closedBoundaryParity
#print axioms parityWalk
#print axioms closedMoveEven
#print axioms omittedClassBudget
#print axioms cellCongruence
#print axioms fourRootNoTT
#print axioms threeRootLow
#print axioms equalClassArc
#print axioms twoExtraImpossible
#print axioms lowBudgetJ
#print axioms sixBudget
#print axioms eightBudget
end MixedProjection19
