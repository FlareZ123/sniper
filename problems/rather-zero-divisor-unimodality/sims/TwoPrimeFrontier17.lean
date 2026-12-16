import Std

/-! Literal gcd-exponent adjacency in two-prime moduli, the low/high
quadrant decomposition and its restriction by a square-zero class.
Also the arithmetic for the all-p^h*q^2 finite reduction. -/
namespace TwoPrimeFrontier17
abbrev Point := Nat × Nat

def threshold (h : Nat) : Nat := (h+1)/2

def conflict (h b : Nat) (u v : Point) : Prop :=
  h <= u.1+v.1 ∧ b <= u.2+v.2

def LL (h b : Nat) (u : Point) : Prop :=
  u.1 < threshold h ∧ u.2 < threshold b

def HL (h b : Nat) (u : Point) : Prop :=
  threshold h <= u.1 ∧ u.2 < threshold b

def LH (h b : Nat) (u : Point) : Prop :=
  u.1 < threshold h ∧ threshold b <= u.2

def HH (h b : Nat) (u : Point) : Prop :=
  threshold h <= u.1 ∧ threshold b <= u.2

theorem quadrants (h b : Nat) (u : Point) :
    LL h b u ∨ HL h b u ∨ LH h b u ∨ HH h b u := by
  unfold LL HL LH HH
  omega

theorem lowSum (h i j : Nat) (hi : i < threshold h) (hj : j < threshold h) : i+j<h := by
  unfold threshold at *
  omega

theorem highSum (h i j : Nat) (hi : threshold h <= i) (hj : threshold h <= j) : h<=i+j := by
  unfold threshold at *
  omega

theorem llWithHL (h b : Nat) (u v : Point) (hu : LL h b u) (hv : HL h b v) :
    ¬ conflict h b u v := by
  unfold LL HL conflict at *
  have := lowSum b u.2 v.2 hu.2 hv.2
  omega

theorem llWithLH (h b : Nat) (u v : Point) (hu : LL h b u) (hv : LH h b v) :
    ¬ conflict h b u v := by
  unfold LL LH conflict at *
  have := lowSum h u.1 v.1 hu.1 hv.1
  omega

theorem llWithLL (h b : Nat) (u v : Point) (hu : LL h b u) (hv : LL h b v) :
    ¬ conflict h b u v := by
  unfold LL conflict at *
  have := lowSum h u.1 v.1 hu.1 hv.1
  omega

theorem hlIndependent (h b : Nat) (u v : Point) (hu : HL h b u) (hv : HL h b v) :
    ¬ conflict h b u v := by
  unfold HL conflict at *
  have := lowSum b u.2 v.2 hu.2 hv.2
  omega

theorem lhIndependent (h b : Nat) (u v : Point) (hu : LH h b u) (hv : LH h b v) :
    ¬ conflict h b u v := by
  unfold LH conflict at *
  have := lowSum h u.1 v.1 hu.1 hv.1
  omega

theorem hhClique (h b : Nat) (u v : Point) (hu : HH h b u) (hv : HH h b v) :
    conflict h b u v := by
  unfold HH conflict at *
  exact ⟨highSum h u.1 v.1 hu.1 hv.1, highSum b u.2 v.2 hu.2 hv.2⟩

-- If a square-zero class is occupied, the two nontrivial sides are truncated.
theorem hlAllowed (h b : Nat) (u c : Point) (hu : HL h b u) (hc : HH h b c)
    (hc2 : c.2 <= b) : ¬ conflict h b u c ↔ u.2 < b-c.2 := by
  unfold HL HH conflict at *
  have := highSum h u.1 c.1 hu.1 hc.1
  omega

theorem lhAllowed (h b : Nat) (u c : Point) (hu : LH h b u) (hc : HH h b c)
    (hc1 : c.1 <= h) : ¬ conflict h b u c ↔ u.1 < h-c.1 := by
  unfold LH HH conflict at *
  have := highSum b u.2 c.2 hu.2 hc.2
  omega

-- A smaller B grid point has contained neighborhood; maximal occupied points suffice.
theorem monotoneNeighborhood (h b : Nat) (a u v : Point)
    (h1 : u.1 <= v.1) (h2 : u.2 <= v.2) (ha : conflict h b a u) :
    conflict h b a v := by
  unfold conflict at *
  omega

theorem truncatedIsolatedB (h b : Nat) (u a c : Point)
    (ha : a.2 < b-c.2) (hu : u.2 <= c.2) (hc : c.2 <= b) :
    ¬ conflict h b a u := by unfold conflict; omega

theorem truncatedIsolatedA (h b : Nat) (u a c : Point)
    (hu : u.1 < h-c.1) (ha : a.1 <= c.1) (hc : c.1 <= h) :
    ¬ conflict h b a u := by unfold conflict; omega

-- The exact prime-power totient formula and its prefix telescoping.
def phiPow (p : Nat) : Nat → Nat
  | 0 => 1
  | v+1 => (p-1)*p^v

def phiPrefix (p : Nat) : Nat → Nat
  | 0 => phiPow p 0
  | v+1 => phiPrefix p v + phiPow p (v+1)

theorem phiPrefixExact (p : Nat) (hp : 1 <= p) (v : Nat) : phiPrefix p v = p^v := by
  induction v with
  | zero => simp [phiPrefix, phiPow]
  | succ v ih =>
    rw [phiPrefix, ih, phiPow, Nat.pow_succ]
    calc
      p^v+(p-1)*p^v = (1+(p-1))*p^v := by rw [Nat.add_mul, Nat.one_mul]
      _ = p*p^v := by rw [show 1+(p-1)=p by omega]
      _ = p^v*p := Nat.mul_comm _ _

def weightedPrefix (p : Nat) : Nat → Nat
  | 0 => phiPow p 0
  | v+1 => weightedPrefix p v + (1+2*(v+1))*phiPow p (v+1)

theorem weightedPrefixBound (p v : Nat) :
    weightedPrefix p v <= (1+2*v)*phiPrefix p v := by
  induction v with
  | zero => simp [weightedPrefix, phiPrefix]
  | succ v ih =>
    rw [weightedPrefix, phiPrefix]
    rw [Nat.mul_add (1+2*(v+1)) (phiPrefix p v) (phiPow p (v+1))]
    have hx : (1+2*v)*phiPrefix p v <= (1+2*(v+1))*phiPrefix p v :=
      Nat.mul_le_mul_right _ (by omega)
    exact Nat.add_le_add_right (Nat.le_trans ih hx) _

-- Exponent thresholds for the uniform B/D <= 1/3 bound.
theorem evenExponentMass (t : Nat) : 3*(2*(t+4)+2) <= 4*2^(t+3) := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show t+1+3=t+3+1 by omega, Nat.pow_succ]
    omega

theorem oddExponentMass (t : Nat) : 3*(2*(t+3)+3) <= 4*2^(t+3) := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show t+1+3=t+3+1 by omega, Nat.pow_succ]
    omega

theorem coarseGrowth (h j : Rat) (hh : 21 <= h) (hj : 83 <= j) :
    (h+3)*(j+7)*(j+7) <= 4*(h+1)*j*j := by
  have h1 : 0 <= j*j := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_nonneg (show 0 <= j-83 by grind) (show 0 <= j+69 by grind)
  have h3 : (j+7)*(j+7) <= 2*j*j := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show 0 <= h+3 by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_right (show h+3 <= 2*(h+1) by grind) (show 0 <= 2*j*j by grind)
  grind

theorem coarseBase21 : 12*22*83^2 <= (2:Nat)^21 := by decide

theorem coarseBase22 : 12*23*83^2 <= (2:Nat)^22 := by decide

#print axioms quadrants
#print axioms lowSum
#print axioms highSum
#print axioms llWithHL
#print axioms llWithLH
#print axioms llWithLL
#print axioms hlIndependent
#print axioms lhIndependent
#print axioms hhClique
#print axioms hlAllowed
#print axioms lhAllowed
#print axioms monotoneNeighborhood
#print axioms truncatedIsolatedB
#print axioms truncatedIsolatedA
#print axioms phiPrefixExact
#print axioms weightedPrefixBound
#print axioms evenExponentMass
#print axioms oddExponentMass
#print axioms coarseGrowth
#print axioms coarseBase21
#print axioms coarseBase22
end TwoPrimeFrontier17
