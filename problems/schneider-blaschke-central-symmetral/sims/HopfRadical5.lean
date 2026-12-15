import Std

namespace HopfRadical5
open Lean.Grind

/- Local scalar indicial and mixed-density identities.  All polynomial
   identities are denominator-free and valid in every commutative ring.
   These do not formalize meromorphic connection or monodromy theory. -/

theorem indicialFactor {R : Type u} [CommRing R] (m k : R) :
    k*(k-1)+2*(m-1)*k = k*(k+2*m-3) := by grind

theorem simpleCriticalFactor {R : Type u} [CommRing R] (k kap : R) :
    4*k*k+4*kap*k+kap-1 = (4*k+1)*kap+4*k*k-1 := by grind

-- The bracket in the leading unpaired K coefficient is B4/4.
-- On the two indicial constraints the right residuals vanish.
theorem unpairedKResidual {R : Type u} [CommRing R] (m k kap : R) :
    (4*k+1)*((m-1)*(kap-1)+8*k*(k+m-1))
      = 2*k*(k+1)*(9*k+1)
        +(m-1)*(4*k*k+4*kap*k+kap-1)
        +2*k*(7*k+1)*(k+2*m-3) := by grind

theorem balanceM {R : Type u} [CommRing R] (m k : R) :
    (m+k-2)-(3*k-4)+2*(k+2*m-3) = 5*m-4 := by grind

theorem balanceK {R : Type u} [CommRing R] (m k : R) :
    (k+2*m-3)-2*((m+k-2)-(3*k-4)) = 5*k-7 := by grind

-- For an N-th radical with 3 and 4 not dividing N, a nontrivial
-- squared branch character has order at least 5.
theorem squaredOrderAtLeastFive (N q : Nat)
    (hdiv : q ∣ N) (h3 : N % 3 ≠ 0) (h4 : N % 4 ≠ 0) (hq : q > 2) :
    (if q % 2 = 0 then q / 2 else q) ≥ 5 := by
  obtain ⟨t, ht⟩ := hdiv
  by_cases he : q % 2 = 0
  · simp [he]
    by_cases h : q / 2 ≥ 5
    · exact h
    · have hq' : q = 4 ∨ q = 6 ∨ q = 8 := by omega
      rcases hq' with hq4 | hq6 | hq8
      · subst q; omega
      · subst q; omega
      · subst q; omega
  · simp [he]
    by_cases h : q ≥ 5
    · exact h
    · have hq' : q = 3 := by omega
      subst q
      omega

-- The exceptional nonshared branch exponents are m=4/5,k=7/5.
theorem exceptionalArithmetic :
    (5 : Int)*4 = 20 ∧ (5 : Int)*7 = 35 ∧
    (7 : Int)+2*4=3*5 ∧ (4 : Int)+7-2*5=3*7-4*5 := by decide

theorem exceptionalKappa :
    (55 : Int)*(4*7*7-5*5)+(-57)*(4*7*5+5*5) = 0 := by decide

end HopfRadical5
#print axioms HopfRadical5.indicialFactor
#print axioms HopfRadical5.simpleCriticalFactor
#print axioms HopfRadical5.unpairedKResidual
#print axioms HopfRadical5.balanceM
#print axioms HopfRadical5.balanceK
#print axioms HopfRadical5.squaredOrderAtLeastFive
#print axioms HopfRadical5.exceptionalArithmetic
#print axioms HopfRadical5.exceptionalKappa
