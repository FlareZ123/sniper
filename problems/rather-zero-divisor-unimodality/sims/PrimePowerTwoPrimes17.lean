import Std

/-! Gcd-exponent layer adjacency and row-count/cutoff arithmetic for p^h*q*r. -/
namespace PrimePowerTwoPrimes17

inductive Layer where
  | A | B | C | D
  deriving DecidableEq
open Layer

def qBit : Layer → Nat
  | A | C => 0
  | B | D => 1

def rBit : Layer → Nat
  | A | B => 0
  | C | D => 1

def conflict (h i j : Nat) (u v : Layer) : Prop :=
  h ≤ i+j ∧ 1 ≤ qBit u + qBit v ∧ 1 ≤ rBit u + rBit v

-- This is exactly the coordinatewise valuation-sum predicate for q,r exponent 1.
theorem layerConflict (h i j : Nat) (u v : Layer) :
    conflict h i j u v ↔ h ≤ i+j ∧
      (u=D ∨ v=D ∨ (u=B ∧ v=C) ∨ (u=C ∧ v=B)) := by
  cases u <;> cases v <;> simp [conflict,qBit,rBit]

theorem dConflict (h i j : Nat) (u : Layer) :
    conflict h i j u D ↔ h ≤ i+j := by simp [layerConflict]

theorem aFree (h i j : Nat) (u : Layer) (hu : u ≠ D) :
    ¬ conflict h i j A u := by simp [layerConflict,hu]

theorem bIndependent (h i j : Nat) : ¬ conflict h i j B B := by
  simp [layerConflict]

theorem cIndependent (h i j : Nat) : ¬ conflict h i j C C := by
  simp [layerConflict]

theorem bcThreshold (h i j : Nat) : conflict h i j B C ↔ h ≤ i+j := by
  simp [layerConflict]

theorem dAllowed (h i j : Nat) (hj : j≤h) (u : Layer) :
    ¬ conflict h i j u D ↔ i < h-j := by rw [dConflict];omega

theorem lowIndependent (h i j : Nat) (hi : i < (h+1)/2) (hj : j < (h+1)/2)
    (u v : Layer) : ¬ conflict h i j u v := by rw [layerConflict];omega

theorem highDCompatiblePrefix (h i j k : Nat) (hj : (h+1)/2 ≤ j) (hjh : j≤h)
    (hi : i<h-j) (hk : k<h-j) (u v : Layer) : ¬ conflict h i k u v := by
  rw [layerConflict];omega

theorem highDClique (h i j : Nat) (hi : (h+1)/2≤i) (hj : (h+1)/2≤j) :
    conflict h i j D D := by rw [dConflict];omega

theorem initialBFree (h i j v : Nat) (hi : i+v<h) (hj : j≤v) :
    ¬ conflict h i j B C := by rw [bcThreshold];omega

theorem maxBControls (h i j k : Nat) (hk : k≤i) (hn : ¬ conflict h i j B C) :
    ¬ conflict h k j B C := by rw [bcThreshold] at *;omega

-- Positive/negative row counts: the low-D products have 1+2m terms of
-- each sign when the B-C prefix has m nontrivial occupied-B choices.
def oddSum : Nat → Nat
  | 0 => 0
  | n+1 => oddSum n + 2*n+1

def evenSum : Nat → Nat
  | 0 => 0
  | n+1 => evenSum n + 2*(n+1)

theorem oddSumExact (m : Nat) : oddSum m = m*m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [oddSum,ih]
    simp [Nat.add_mul,Nat.mul_add]
    omega

theorem evenSumExact (m : Nat) : evenSum m = m*(m+1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [evenSum,ih]
    simp [Nat.add_mul,Nat.mul_add]
    omega

theorem evenRowBound (m : Nat) :
    2*(2*m+2+m+2*oddSum m)=(2*m)*(2*m)+3*(2*m)+4 := by
  rw [oddSumExact]
  simp [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  omega

theorem oddRowBound (m : Nat) :
    2*(2*m+3+(m+1)+2*evenSum m)=(2*m+1)*(2*m+1)+3*(2*m+1)+4 := by
  rw [evenSumExact]
  simp [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  omega

-- For h>=3, a positive shifted mass <=Psmall and D>=2Psmall*4 gives B/D<=1/8.
theorem shiftMassBound (B D U : Rat) (hb : B<=U) (hd : 8*U<=D) : 8*B<=D := by grind

theorem highMargin : (1:Rat)/2+1/8 <= 3/4 := by grind

theorem lowMargin : (1:Rat)/2*(3/4) <= 10/21 := by grind

-- Uniform exponent cutoff: J(h+1)<=6J(h)/5 for h>=28.
theorem jGrowth (h : Rat) (hh : 28<=h) :
    5*((h+1)*(h+1)+3*(h+1)+3) <= 6*(h*h+3*h+3) := by
  have := Rat.mul_nonneg (show 0<=h-28 by grind) (show 0<=h+21 by grind)
  grind

theorem cGrowth (h j k : Rat) (hh : 28<=h) (hj : 0<=j) (hk : 0<=k)
    (hg : 5*k<=6*j) : (h+2)*k*k <= 2*(h+1)*j*j := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hg (show 0<=5*k by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hg (show 0<=6*j by grind)
  have h3 : 25*k*k<=36*j*j := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right (show 4*(h+2)<=5*(h+1) by grind) (show 0<=k*k by exact Rat.mul_nonneg hk hk)
  have h5 := Rat.mul_le_mul_of_nonneg_left h3 (show 0<=5*(h+1) by grind)
  have h6 := Rat.mul_nonneg (show 0<=h+1 by grind) (show 0<=j*j by exact Rat.mul_nonneg hj hj)
  grind

theorem cutoffBase : 16*29*871^2 <= 6*(2:Nat)^26 := by decide

-- Abstract induction is separate from the large closed comparison.
theorem cutoffInduction (C : Nat → Nat) (base : C 28 <= 6*2^26)
    (step : ∀ h, 28<=h → C (h+1)<=2*C h) (t : Nat) :
    C (t+28) <= 6*2^(t+26) := by
  induction t with
  | zero => exact base
  | succ t ih =>
    rw [show t+1+28=t+28+1 by omega,show t+1+26=t+26+1 by omega,Nat.pow_succ]
    have hx := step (t+28) (by omega)
    have hy := Nat.mul_le_mul_left 2 ih
    omega

#print axioms layerConflict
#print axioms dConflict
#print axioms aFree
#print axioms bIndependent
#print axioms cIndependent
#print axioms bcThreshold
#print axioms dAllowed
#print axioms lowIndependent
#print axioms highDCompatiblePrefix
#print axioms highDClique
#print axioms initialBFree
#print axioms maxBControls
#print axioms oddSumExact
#print axioms evenSumExact
#print axioms evenRowBound
#print axioms oddRowBound
#print axioms shiftMassBound
#print axioms highMargin
#print axioms lowMargin
#print axioms jGrowth
#print axioms cGrowth
#print axioms cutoffBase
#print axioms cutoffInduction
end PrimePowerTwoPrimes17
