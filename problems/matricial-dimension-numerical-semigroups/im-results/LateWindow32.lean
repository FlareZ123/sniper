import Std
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace LateWindow32

def apery (r : Nat) := 40*(r%8)+47*(r/8)
def forbidden (j : Nat) : Prop := apery ((389-j)%39) <= 389-j
instance (j : Nat) : Decidable (forbidden j) := inferInstanceAs (Decidable (_ <= _))
def E : List Nat := [0,7,39,40,46,47,54,78,79]
theorem exactSupport : ∀ j : Fin 80, forbidden j.val ↔ j.val ∉ E := by decide
theorem rows41 : ∀ j : Fin 85, 41 <= j.val → j.val <= 45 → forbidden j.val := by decide
theorem rows81 : ∀ j : Fin 85, 81 <= j.val → j.val <= 84 → forbidden j.val := by decide
theorem rows56 : forbidden 5 ∧ forbidden 6 := by decide
theorem gaps07 : ¬ forbidden 0 ∧ ¬ forbidden 7 := by decide
-- Closure under earlier coefficient indices of the inverse-square denominator.
theorem closed39 : ∀ j : Fin 85, 39 <= j.val → forbidden j.val → forbidden (j.val-39) := by decide
theorem closed40 : ∀ j : Fin 85, 40 <= j.val → forbidden j.val → forbidden (j.val-40) := by decide
theorem closed78 : ∀ j : Fin 85, 78 <= j.val → forbidden j.val → forbidden (j.val-78) := by decide
theorem closed79 : ∀ j : Fin 85, 79 <= j.val → forbidden j.val → forbidden (j.val-79) := by decide
theorem closed80 : ∀ j : Fin 85, 80 <= j.val → forbidden j.val → forbidden (j.val-80) := by decide

variable {K : Type} [Field K]
def shift (z : Nat → K) (j s : Nat) : K := if s <= j then z (j-s) else 0
-- This is exactly the coefficient of Z/(1-aX^39-bX^40)^2 for j<=84.
def coeff (a b : K) (z : Nat → K) (j : Nat) : K :=
  z j+2*a*shift z j 39+2*b*shift z j 40+
  3*a*a*shift z j 78+6*a*b*shift z j 79+3*b*b*shift z j 80

def trim (z : Nat → K) (j : Nat) : K := if forbidden j then z j else 0

theorem shiftTrim (z : Nat → K) (j s : Nat)
    (h : s <= j → forbidden (j-s)) : shift (trim z) j s = shift z j s := by
  by_cases hs : s <= j
  · simp [shift,trim,hs,h hs]
  · simp [shift,hs]

theorem coeffTrim (a b : K) (z : Nat → K) (j : Nat)
    (hj : j <= 84) (hf : forbidden j) : coeff a b (trim z) j = coeff a b z j := by
  let j' : Fin 85 := ⟨j,by omega⟩
  have h39 := shiftTrim z j 39 (fun h => closed39 j' h hf)
  have h40 := shiftTrim z j 40 (fun h => closed40 j' h hf)
  have h78 := shiftTrim z j 78 (fun h => closed78 j' h hf)
  have h79 := shiftTrim z j 79 (fun h => closed79 j' h hf)
  have h80 := shiftTrim z j 80 (fun h => closed80 j' h hf)
  simp [coeff,trim,hf,h39,h40,h78,h79,h80]

theorem earlyCoeff (a b : K) (z : Nat → K) (j : Nat) (hj : j < 39) :
    coeff a b z j = z j := by
  have h39 : ¬39 <= j := by omega
  have h40 : ¬40 <= j := by omega
  have h78 : ¬78 <= j := by omega
  have h79 : ¬79 <= j := by omega
  have h80 : ¬80 <= j := by omega
  simp [coeff,shift,h39,h40,h78,h79,h80,Semiring.mul_zero,AddCommMonoid.add_zero]

theorem middleCoeff (a b : K) (z : Nat → K) (j : Nat) (hj : 40 <= j) (hj' : j < 78) :
    coeff a b z j = z j+2*a*z (j-39)+2*b*z (j-40) := by
  have h39 : 39 <= j := by omega
  have h78 : ¬78 <= j := by omega
  have h79 : ¬79 <= j := by omega
  have h80 : ¬80 <= j := by omega
  simp [coeff,shift,h39,hj,h78,h79,h80,Semiring.mul_zero,AddCommMonoid.add_zero]

theorem tailCoeff (a b : K) (z : Nat → K) (j : Nat) (hj : 80 <= j) (hz : z j=0) :
    coeff a b z j = 2*a*z (j-39)+2*b*z (j-40)+3*a*a*z (j-78)+6*a*b*z (j-79)+3*b*b*z (j-80) := by
  have h39 : 39 <= j := by omega
  have h40 : 40 <= j := by omega
  have h78 : 78 <= j := by omega
  have h79 : 79 <= j := by omega
  simp [coeff,shift,h39,h40,h78,h79,hj,hz,AddCommMonoid.zero_add]

-- A local field identity valid in all characteristics, including 2 and 5.
theorem eliminate (a b x y z u v : K) (hb : b ≠ 0)
    (h1 : u+2*a*x+2*b*y=0) (h2 : v+2*a*y+2*b*z=0)
    (h3 : 2*a*u+2*b*v+3*a*a*x+6*a*b*y+3*b*b*z=0)
    (hx : x=0) (hy : y=0) : z=0 := by
  have hz : b*b*z=0 := by grind
  have hinv := Field.mul_inv_cancel hb
  grind

theorem earlyFour (a b : K) (z : Nat → K) (hb : b ≠ 0)
    (h5 : z 5=0) (h6 : z 6=0)
    (hm : ∀ j, 41 <= j → j <= 45 → z j+2*a*z (j-39)+2*b*z (j-40)=0)
    (ht : ∀ j, 81 <= j → j <= 84 →
       2*a*z (j-39)+2*b*z (j-40)+3*a*a*z (j-78)+6*a*b*z (j-79)+3*b*b*z (j-80)=0) :
    z 1=0 ∧ z 2=0 ∧ z 3=0 ∧ z 4=0 := by
  have h4 : z 4=0 := eliminate a b (z 6) (z 5) (z 4) (z 45) (z 44) hb
    (hm 45 (by decide) (by decide)) (hm 44 (by decide) (by decide))
    (ht 84 (by decide) (by decide)) h6 h5
  have h3 : z 3=0 := eliminate a b (z 5) (z 4) (z 3) (z 44) (z 43) hb
    (hm 44 (by decide) (by decide)) (hm 43 (by decide) (by decide))
    (ht 83 (by decide) (by decide)) h5 h4
  have h2 : z 2=0 := eliminate a b (z 4) (z 3) (z 2) (z 43) (z 42) hb
    (hm 43 (by decide) (by decide)) (hm 42 (by decide) (by decide))
    (ht 82 (by decide) (by decide)) h4 h3
  have h1 : z 1=0 := eliminate a b (z 3) (z 2) (z 1) (z 42) (z 41) hb
    (hm 42 (by decide) (by decide)) (hm 41 (by decide) (by decide))
    (ht 81 (by decide) (by decide)) h3 h2
  exact ⟨h1,h2,h3,h4⟩

theorem zeroShift (z : Nat → K) (j s : Nat) (hs : 0 < s)
    (h : ∀ i, i < j → z i=0) : shift z j s=0 := by
  by_cases hs' : s <= j
  · simp [shift,hs',h (j-s) (by omega)]
  · simp [shift,hs']

-- The entire support-elimination theorem, not just a stored coefficient identity.
theorem lateSupport (a b : K) (z : Nat → K) (hb : b ≠ 0)
    (hdeg : ∀ j, 80 <= j → z j=0)
    (hseries : ∀ j, 5 <= j → j <= 84 → forbidden j → coeff a b z j=0) :
    ∀ j, j < 80 → forbidden j → z j=0 := by
  let t := trim z
  have htdeg : ∀ j, 80 <= j → t j=0 := by
    intro j hj
    simp [t,trim,hdeg j hj]
  have htgap : ∀ j, ¬forbidden j → t j=0 := by
    intro j hj
    simp [t,trim,hj]
  have htseries : ∀ j, 5 <= j → j <= 84 → forbidden j → coeff a b t j=0 := by
    intro j hj hj' hf
    rw [coeffTrim a b z j hj' hf]
    exact hseries j hj hj' hf
  have hmid : ∀ j, 5 <= j → j < 39 → t j=0 := by
    intro j hj hj'
    by_cases hf : forbidden j
    · rw [← earlyCoeff a b t j hj']
      exact htseries j hj (by omega) hf
    · exact htgap j hf
  have hfirst := earlyFour a b t hb (hmid 5 (by decide) (by decide)) (hmid 6 (by decide) (by decide))
    (fun j hj hj' => by
      rw [← middleCoeff a b t j (by omega) (by omega)]
      exact htseries j (by omega) (by omega) (rows41 ⟨j,by omega⟩ hj hj'))
    (fun j hj hj' => by
      rw [← tailCoeff a b t j (by omega) (htdeg j (by omega))]
      exact htseries j (by omega) hj' (rows81 ⟨j,by omega⟩ hj hj'))
  have hall : ∀ j, j < 80 → t j=0 := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro hj
      by_cases h0 : j=0
      · subst j; exact htgap 0 gaps07.1
      by_cases hlow : j < 5
      · have hc : j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
        rcases hc with h|h|h|h
        · simpa only [h] using hfirst.1
        · simpa only [h] using hfirst.2.1
        · simpa only [h] using hfirst.2.2.1
        · simpa only [h] using hfirst.2.2.2
      by_cases hf : forbidden j
      · have hprev : ∀ i, i < j → t i=0 := fun i hi => ih i hi (by omega)
        have hz := htseries j (by omega) (by omega) hf
        simp [coeff,zeroShift t j 39 (by decide) hprev,zeroShift t j 40 (by decide) hprev,
          zeroShift t j 78 (by decide) hprev,zeroShift t j 79 (by decide) hprev,
          zeroShift t j 80 (by decide) hprev,Semiring.mul_zero,AddCommMonoid.add_zero] at hz
        exact hz
      · exact htgap j hf
  intro j hj hf
  simpa [t,trim,hf] using hall j hj

#print axioms exactSupport
#print axioms eliminate
#print axioms lateSupport
end LateWindow32
