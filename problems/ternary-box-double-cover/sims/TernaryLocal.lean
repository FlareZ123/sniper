import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TernaryLocal

def ch2 (n : Nat) : Int := Int.ofNat (n * (n-1) / 2)
def Z (n : Nat) : Int := Int.ofNat n

def score (a b c e f g : Nat) : Int :=
  -4132 * ch2 a + 780 * Z a * Z e + 588 * Z a * Z f + 236 * Z a * Z g
  -8 * (ch2 b + ch2 c) + 1112 * Z (b+c) * Z e + 920 * Z (b+c) * Z f
  +568 * Z (b+c) * Z g + 1332 * ch2 e + 1220 * Z e * Z f
  +1148 * Z e * Z g +1308 * ch2 f +1396 * Z f * Z g +1784 * ch2 g +692 * Z b * Z c

def cost (k : Nat) : Int := Z (119680 / 2^k)
def bonus (k : Nat) : Int := if k = 0 then 77390 else if k = 1 then 28470 else if k = 2 then 8060 else 0

def slackOK (a b c e f g : Nat) : Bool :=
  let k := b+e+f+g
  let l := c+e+f+g
  decide (cost k + cost l + score a b c e f g >= 22600 + bonus k + bonus l)

def checkPoint (a b c e f : Nat) : Bool :=
  if a+b+c+e+f ≤ 6 ∧ b ≤ c then slackOK a b c e f (6-(a+b+c+e+f)) else true

def allPoints : Bool :=
  (List.range 7).all fun a => (List.range 7).all fun b =>
  (List.range 7).all fun c => (List.range 7).all fun e =>
  (List.range 7).all fun f => checkPoint a b c e f

theorem allPoints_true : allPoints = true := by decide

theorem point_certificate (a b c e f g : Nat)
  (hs : a+b+c+e+f+g=6) (hbc : b ≤ c) : slackOK a b c e f g = true := by
  have ha : a ∈ List.range 7 := List.mem_range.mpr (by omega)
  have hb : b ∈ List.range 7 := List.mem_range.mpr (by omega)
  have hc : c ∈ List.range 7 := List.mem_range.mpr (by omega)
  have he : e ∈ List.range 7 := List.mem_range.mpr (by omega)
  have hf : f ∈ List.range 7 := List.mem_range.mpr (by omega)
  have h := allPoints_true
  unfold allPoints at h
  simp only [List.all_eq_true] at h
  have h' := h a ha b hb c hc e he f hf
  unfold checkPoint at h'
  have hsum : a+b+c+e+f ≤ 6 := by omega
  rw [if_pos ⟨hsum,hbc⟩] at h'
  have hg : 6-(a+b+c+e+f)=g := by omega
  rwa [hg] at h'

theorem budget_cases (x0 x1 x2 : Nat)
  (hvol : (x0+2*x1)%4=2)
  (hmin : x0=0 → x1≥3)
  (hbudget : 77390*x0+56940*x1+32240*x2≤293580) :
  (x0=0 ∧ x1=3 ∧ x2≤3) ∨ (x0=0 ∧ x1=5 ∧ x2=0) ∨
  (x0=2 ∧ x1=0 ∧ x2≤4) ∨ (x0=2 ∧ x1=2 ∧ x2=0) := by omega

theorem budget_constant : (119680 : Nat)*63-(22600*3^6-7596*15*3^4)=293580 := by decide
theorem negative_word_counts : 3*(3^5-1)/2 > 3*3^4 ∧ (3^6-1)/2 > 4*3^4 := by decide

#print axioms point_certificate
#print axioms budget_cases
#print axioms budget_constant
#print axioms negative_word_counts

end TernaryLocal
