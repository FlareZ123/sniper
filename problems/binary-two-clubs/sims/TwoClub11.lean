import Lean
open Lean.Grind

/-! Independent, unscaled Dickson principal-minor obstruction for FGaF 2019
    Problem 5.0.7. Formal polynomial/geometry bridge boundaries: the analytic
    slope determinant identity and unique binary coefficient selection supply
    `MinorCoefficientLaw` and `ReversedProductLaw`. No finite field size is
    enumerated, no rescaling of the exceptional slope or first coefficient is
    required, and no splitting/parity assumption is needed. -/
namespace TwoClub11
variable {F : Type} [Field F] [IsCharP F 2]

-- Translation of the three missing slopes by the sum of those slopes.
theorem shiftCubic (u v w l : F) (hl : l = u+v+w)
    (hp : u*v+u*w+v*w=0) :
    (u+l)+(v+l)+(w+l)=0 ∧
    (u+l)*(v+l)+(u+l)*(w+l)+(v+l)*(w+l)=l^2 ∧
    (u+l)*(v+l)*(w+l)=u*v*w := by
  grind

-- The first two reversed coefficients of the initial slope determinant
-- coincide with a0 and a0^2; comparison eliminates the missing pair sum.
theorem eliminatePairSum (a u v : F) (h1 : a+u=0)
    (h2 : a^2+u*a+v=0) : a=u ∧ v=0 := by
  grind

-- General characteristic-two Frobenius-Toeplitz entries. No p=d(1)=1
-- normalization: e(1) may also be arbitrary.
def entry (d e : Nat → F) (i j : Nat) : F :=
  if i < j then d (j-i) ^ (2^i)
  else if j < i then e (i-j) ^ (2^j)
  else 0

-- Laplace expansion along the first row; all signs are + in char 2.
-- On distinct row and column lists of equal size this is the determinant.
def laplace (d e : Nat → F) : List Nat → List Nat → F
  | [], _ => 1
  | i::is, js => (js.map (fun j => entry d e i j * laplace d e is (js.erase j))).sum

def minor (d e : Nat → F) (is : List Nat) : F := laplace d e is is

def weight (is : List Nat) : Nat := (is.map (fun i => 2^i)).sum

-- Literal positive-degree reversed coefficients of the slope polynomial.
def lead (s c : F) : Nat → F
  | 0 => 1
  | 1 => 0
  | 2 => 0
  | k+3 => s * lead s c (k+1) + c * lead s c k

-- Coefficient equations for R(T)(1+sT^2+cT^3)=(1+sT^2)(1+T^D).
-- This is exactly the truncated product identity below degree D=2^n-1.
def ReversedProductLaw (D : Nat) (s c : F) (r : Nat → F) : Prop :=
  r 0=1 ∧ r 1=0 ∧ r 2+s*r 0=s ∧
  ∀ k : Nat, k+3<D → r (k+3)+s*r (k+1)+c*r k=0

-- No implicit assumption that high coefficients are zero: the bound is strict.
theorem coefficientRecurrence (D : Nat) (s c : F) (r : Nat → F)
    (H : ReversedProductLaw D s c r) (k : Nat) (hk : k<D) :
    r k=lead s c k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    obtain ⟨h0,h1,h2,h⟩ := H
    match k with
    | 0 => exact h0
    | 1 => exact h1
    | 2 => simp [h0] at h2; simp [lead]; grind
    | k+3 =>
      have a := ih (k+1) (by omega) (by omega)
      have b := ih k (by omega) (by omega)
      have h' := h k hk
      simp only [lead]
      grind

-- The analytic determinant expansion supplies these coefficient equalities.
def MinorCoefficientLaw (n : Nat) (r : Nat → F) (d e : Nat → F) : Prop :=
  ∀ is : List Nat, is.Nodup → (∀ i ∈ is, i<n) → weight is<2^n-1 →
    minor d e is = r (weight is)

def MinorLaw (n : Nat) (s c : F) (d e : Nat → F) : Prop :=
  MinorCoefficientLaw n (lead s c) d e

-- Independently expand the actual determinants using Laplace recursion.
private theorem m01 (d e : Nat → F) : minor d e [0,1]=d 1*e 1 := by
  simp [minor,laplace,entry]; grind
private theorem m02 (d e : Nat → F) : minor d e [0,2]=d 2*e 2 := by
  simp [minor,laplace,entry]; grind
private theorem m03 (d e : Nat → F) : minor d e [0,3]=d 3*e 3 := by
  simp [minor,laplace,entry]; grind
private theorem m04 (d e : Nat → F) : minor d e [0,4]=d 4*e 4 := by
  simp [minor,laplace,entry]; grind
private theorem m012 (d e : Nat → F) :
    minor d e [0,1,2]=e 1^3*d 2+d 1^3*e 2 := by
  simp [minor,laplace,entry]; grind
private theorem m013 (d e : Nat → F) :
    minor d e [0,1,3]=d 1*d 2^2*e 3+e 1*e 2^2*d 3 := by
  simp [minor,laplace,entry]; grind
private theorem m023 (d e : Nat → F) :
    minor d e [0,2,3]=d 1^4*d 2*e 3+e 1^4*e 2*d 3 := by
  simp [minor,laplace,entry]; grind
private theorem m014 (d e : Nat → F) :
    minor d e [0,1,4]=d 1*d 3^2*e 4+e 1*e 3^2*d 4 := by
  simp [minor,laplace,entry]; grind
private theorem m024 (d e : Nat → F) :
    minor d e [0,2,4]=d 2^5*e 4+e 2^5*d 4 := by
  simp [minor,laplace,entry]; grind
private theorem m0123 (d e : Nat → F) :
    minor d e [0,1,2,3]=
      e 1^7*d 3+d 1*e 1^4*d 2^2*e 2+e 1^2*d 2^3*e 3+
      d 1^2*e 1^2*d 3*e 3+d 1^4*e 1*d 2*e 2^2+d 1^5*e 1^5+
      d 2^3*e 2^3+d 1^2*d 3*e 2^3+d 1^7*e 3 := by
  simp [minor,laplace,entry]; grind

-- The exact coefficients used in the two windows; symbolic in s and c.
theorem leads (s c : F) :
    lead s c 3=c ∧ lead s c 5=s*c ∧ lead s c 7=s^2*c ∧
    lead s c 9=c^3+s^3*c ∧ lead s c 11=c^3*s+c*s^4 ∧
    lead s c 13=c*s^5 ∧ lead s c 15=c^5+c*s^6 := by
  simp [lead]; grind

theorem zeroLeads (c : F) :
    lead 0 c 17=0 ∧ lead 0 c 19=0 ∧ lead 0 c 21=c^7 := by
  simp [lead]; grind

-- Raw polynomial ideal, independent of the earlier normalized elimination.
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 8192 in
theorem nonzeroRaw (s p q a b c v w : F) (hs : s ≠ 0) (hc : c ≠ 0)
    (h0 : p*q = c)
    (h1 : a*b = s*c)
    (h2 : q^3*a+p^3*b = s^2*c)
    (h3 : v*w = c^3+s^3*c)
    (h4 : p*a^2*w+q*b^2*v = c^3*s+c*s^4)
    (h5 : p^4*a*w+q^4*b*v = c*s^5)
    (h6 : q^7*v+p*q^4*a^2*b+q^2*a^3*w+p^2*q^2*v*w+p^4*q*a*b^2+s^6*c+a^3*b^3+p^2*v*b^3+p^7*w=0) : False := by
  grind (ringSteps := 5000000)

-- Universal cancellation for an even index bracketed by an odd index.
theorem cancelPair (p q x y a b : F) (hpq : p*q≠0) (hxy : x*y≠0)
    (hab : a*b=0) (h : p*x^2*b+q*y^2*a=0) : a=0 ∧ b=0 := by
  have hp : p≠0 := by intro z; grind
  have hq : q≠0 := by intro z; grind
  have hx : x≠0 := by intro z; grind
  have hy : y≠0 := by intro z; grind
  rcases Field.of_mul_eq_zero hab with ha | hb
  · have hb : p*x^2*b=0 := by grind
    grind
  · have ha : q*y^2*a=0 := by grind
    grind

-- All required subset weights <=21 < 31 <= 2^n-1 for n>=5.
omit [IsCharP F 2] in
private theorem extract {n : Nat} {s c : F} {d e : Nat → F}
    (hn : 5≤n) (H : MinorLaw n s c d e) (is : List Nat)
    (hd : is.Nodup) (hi : ∀ i ∈ is, i<5) (hw : weight is<31) :
    minor d e is=lead s c (weight is) := by
  apply H is hd
  · intro i hmem; exact Nat.lt_of_lt_of_le (hi i hmem) hn
  · have hp : 2^5≤2^n := Nat.pow_le_pow_right (by decide) hn
    omega

set_option maxHeartbeats 30000000 in
theorem nonzeroWindow {n : Nat} (hn : 5≤n) (s c : F) (d e : Nat → F)
    (hs : s≠0) (hc : c≠0) (H : MinorLaw n s c d e) : False := by
  obtain ⟨l3,l5,l7,l9,l11,l13,l15⟩ := leads s c
  have h01 := extract hn H [0,1] (by decide) (by decide) (by decide)
  have h02 := extract hn H [0,2] (by decide) (by decide) (by decide)
  have h012 := extract hn H [0,1,2] (by decide) (by decide) (by decide)
  have h03 := extract hn H [0,3] (by decide) (by decide) (by decide)
  have h013 := extract hn H [0,1,3] (by decide) (by decide) (by decide)
  have h023 := extract hn H [0,2,3] (by decide) (by decide) (by decide)
  have h0123 := extract hn H [0,1,2,3] (by decide) (by decide) (by decide)
  rw [m01] at h01; change _=lead s c 3 at h01; rw [l3] at h01
  rw [m02] at h02; change _=lead s c 5 at h02; rw [l5] at h02
  rw [m012] at h012; change _=lead s c 7 at h012; rw [l7] at h012
  rw [m03] at h03; change _=lead s c 9 at h03; rw [l9] at h03
  rw [m013] at h013; change _=lead s c 11 at h013; rw [l11] at h013
  rw [m023] at h023; change _=lead s c 13 at h023; rw [l13] at h023
  rw [m0123] at h0123; change _=lead s c 15 at h0123; rw [l15] at h0123
  have hlast : e 1^7*d 3+d 1*e 1^4*d 2^2*e 2+e 1^2*d 2^3*e 3+
      d 1^2*e 1^2*d 3*e 3+d 1^4*e 1*d 2*e 2^2+s^6*c+
      d 2^3*e 2^3+d 1^2*d 3*e 2^3+d 1^7*e 3=0 := by
    clear H l3 l5 l7 l9 l11 l13 l15 h02 h012 h03 h013 h023
    grind
  exact nonzeroRaw s (d 1) (e 1) (d 2) (e 2) c (d 3) (e 3)
    hs hc h01 h02 h012 h03 h013 h023 hlast

theorem zeroWindow {n : Nat} (hn : 5≤n) (c : F) (d e : Nat → F)
    (hc : c≠0) (H : MinorLaw n 0 c d e) : False := by
  obtain ⟨l3,l5,l7,l9,_,_,_⟩ := leads 0 c
  obtain ⟨l17,l19,l21⟩ := zeroLeads c
  have h01 := extract hn H [0,1] (by decide) (by decide) (by decide)
  have h02 := extract hn H [0,2] (by decide) (by decide) (by decide)
  have h012 := extract hn H [0,1,2] (by decide) (by decide) (by decide)
  have h03 := extract hn H [0,3] (by decide) (by decide) (by decide)
  have h04 := extract hn H [0,4] (by decide) (by decide) (by decide)
  have h014 := extract hn H [0,1,4] (by decide) (by decide) (by decide)
  have h024 := extract hn H [0,2,4] (by decide) (by decide) (by decide)
  rw [m01] at h01; change _=lead 0 c 3 at h01; rw [l3] at h01
  rw [m02] at h02; change _=lead 0 c 5 at h02; rw [l5] at h02
  rw [m012] at h012; change _=lead 0 c 7 at h012; rw [l7] at h012
  rw [m03] at h03; change _=lead 0 c 9 at h03; rw [l9] at h03
  rw [m04] at h04; change _=lead 0 c 17 at h04; rw [l17] at h04
  rw [m014] at h014; change _=lead 0 c 19 at h014; rw [l19] at h014
  rw [m024] at h024; change _=lead 0 c 21 at h024; rw [l21] at h024
  have hpq : d 1*e 1≠0 := by grind
  have h3ne : d 3*e 3≠0 := by
    intro hz
    have hc3 : c^3=0 := by grind
    exact hc (Field.of_pow_eq_zero c 3 hc3)
  have h02' : d 2*e 2=0 := by grind
  have h012' : d 1*(d 1)^2*e 2+e 1*(e 1)^2*d 2=0 := by grind
  have h04' : d 4*e 4=0 := by grind
  obtain ⟨hd2,he2⟩ := cancelPair (d 1) (e 1) (d 1) (e 1) (d 2) (e 2) hpq hpq h02' h012'
  obtain ⟨hd4,he4⟩ := cancelPair (d 1) (e 1) (d 3) (e 3) (d 4) (e 4) hpq h3ne h04' h014
  have hz : c^7=0 := by grind
  exact hc (Field.of_pow_eq_zero c 7 hz)

-- Arbitrary s, no exceptional-slope splitting parity or normalizations.
theorem noRawMinorLaw {n : Nat} (hn : 5≤n) (s c : F) (d e : Nat → F)
    (hc : c≠0) (H : MinorLaw n s c d e) : False := by
  by_cases hs : s=0
  · exact zeroWindow hn c d e hc (hs ▸ H)
  · exact nonzeroWindow hn s c d e hs hc H

-- More source-facing theorem: all positive-degree coefficient equalities
-- and the truncated rational product identity (rather than a recurrence
-- supplied as an assumption) already contradict each other.
theorem noReversedDickson {n : Nat} (hn : 5≤n) (s c : F) (d e r : Nat → F)
    (hc : c≠0) (H : MinorCoefficientLaw n r d e)
    (R : ReversedProductLaw (2^n-1) s c r) : False := by
  apply noRawMinorLaw hn s c d e hc
  intro is hd hi hw
  rw [H is hd hi hw, coefficientRecurrence _ s c r R _ hw]

#print axioms shiftCubic
#print axioms eliminatePairSum
#print axioms coefficientRecurrence
#print axioms m0123
#print axioms nonzeroRaw
#print axioms cancelPair
#print axioms nonzeroWindow
#print axioms zeroWindow
#print axioms noRawMinorLaw
#print axioms noReversedDickson
end TwoClub11
