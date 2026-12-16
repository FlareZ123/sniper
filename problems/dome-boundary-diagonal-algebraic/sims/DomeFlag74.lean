import Lean

/-! Independent algebraic core for the flag-colouring/quadric-chain theorem.
The geometric dimension argument, valuation extension, projective graph and
cycle assembly are proved in prose, not claimed formalized here. -/
namespace DomeFlag74
open Lean.Grind

structure M2 (K : Type) where
  x : K
  z : K
  y : K
structure P5 (K : Type) where
  a : K
  b : K
  c : K
  d : K
  e : K
variable {K : Type} [CommRing K]

def det (m : M2 K) : K := m.x*m.y-m.z*m.z

def coord (s i x y z : K) : M2 K :=
  ⟨s*(x+i*y), s*i*z, s*(x-i*y)⟩

theorem good_reduction_metric (s i x y z : K) (hi : i*i = -1) :
    det (coord s i x y z) = s*s*(x*x+y*y+z*z) := by
  unfold det coord
  grind

def Q (p : P5 K) : K := p.a*p.e-p.b*p.d+p.c*p.c

def B (p q : P5 K) : K := p.a*q.e+q.a*p.e-p.b*q.d-q.b*p.d+2*p.c*q.c

def combo (a b : K) (p q : P5 K) : P5 K :=
  ⟨a*p.a+b*q.a,a*p.b+b*q.b,a*p.c+b*q.c,a*p.d+b*q.d,a*p.e+b*q.e⟩

theorem totally_isotropic_pair (a b : K) (p q : P5 K)
    (hp : Q p=0) (hq : Q q=0) (h : B p q=0) : Q (combo a b p q)=0 := by
  unfold Q B combo at *
  grind

-- In residue characteristic two the central-coordinate radical has no
-- nonzero isotropic vectors, because a field has no zero divisors.
theorem central_coordinate (p : P5 K) (h : Q p=0)
    (ha : p.a=0) (hb : p.b=0) (hd : p.d=0) (he : p.e=0)
    (nozd : ∀ x y : K, x*y=0 → x=0 ∨ y=0) : p.c=0 := by
  have hc : p.c*p.c=0 := by
    unfold Q at h
    grind
  rcases nozd _ _ hc with h|h <;> exact h

-- The coefficient of the cross term is valid without division by 2.
theorem polar_char_two (p q : P5 K) (h2 : (2 : K)=0) :
    B p q=p.a*q.e+q.a*p.e-p.b*q.d-q.b*p.d := by
  unfold B
  rw [h2]
  grind

inductive Color where
  | one | two | three
  deriving DecidableEq, Repr

def mixed (a b : Color) : Bool :=
  (a == .two && b == .three) || (a == .three && b == .two)

def flag (a : Color) (hasThree : Bool) : Bool :=
  a == .two && hasThree

-- For any line with at most two colors, and with hasThree recording
-- the presence of color three, the edge cocycle is the XOR of its flags.
theorem factor_mixed (a b : Color) (hasThree : Bool)
    (hA : a = .three → hasThree = true)
    (hB : b = .three → hasThree = true)
    (hNo : hasThree = true → ¬ ((a = .one ∧ b = .two) ∨ (a = .two ∧ b = .one))) :
    mixed a b = xor (flag a hasThree) (flag b hasThree) := by
  cases a <;> cases b <;> cases hasThree <;> first | decide | (simp at *)

-- A flag colouring marks one point P as three; other points on a single
-- line L through P as two; all remaining points as one.
def fcolor (isP onL : Bool) : Color :=
  if isP then .three else if onL then .two else .one

def chosenFlag (isP isL : Bool) : Bool := isP && isL

-- Distinct endpoints on their common line: when one is P, the other
-- lies on L iff the common line is L (unique line through two points).
theorem flag_edge (p q lp lq isL : Bool)
    (distinct : ¬ (p = true ∧ q = true))
    (hP : p = true → lq = isL)
    (hQ : q = true → lp = isL) :
    mixed (fcolor p lp) (fcolor q lq) =
      xor (chosenFlag p isL) (chosenFlag q isL) := by
  cases p <;> cases q <;> cases lp <;> cases lq <;> cases isL <;>
    simp_all [mixed,fcolor,chosenFlag,xor]

-- Three distinct points on a common line: if the line passes through
-- the marked point and meets L away from it, it is L. Therefore the
-- two other endpoints have identical onL status whenever one is P.
theorem flag_no_rainbow (p q r lp lq lr : Bool)
    (hpq : ¬ (p=true ∧ q=true)) (hpr : ¬ (p=true ∧ r=true))
    (hqr : ¬ (q=true ∧ r=true))
    (hp : p=true → lq=lr) (hq : q=true → lp=lr) (hr : r=true → lp=lq) :
    fcolor p lp = fcolor q lq ∨ fcolor p lp = fcolor r lr ∨
    fcolor q lq = fcolor r lr := by
  cases p <;> cases q <;> cases r <;> cases lp <;> cases lq <;> cases lr <;>
    first | decide | (simp at *)

-- Zero-length incidence paths and triangles satisfy the parity law.
theorem collapsed_mixed (c : Color) : mixed c c = false := by cases c <;> decide

theorem xor_telescopes (a b c : Bool) :
    xor (xor (xor a b) (xor b c)) (xor c a) = false := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms good_reduction_metric
#print axioms totally_isotropic_pair
#print axioms central_coordinate
#print axioms polar_char_two
#print axioms factor_mixed
#print axioms flag_edge
#print axioms flag_no_rainbow
#print axioms collapsed_mixed
#print axioms xor_telescopes
end DomeFlag74
