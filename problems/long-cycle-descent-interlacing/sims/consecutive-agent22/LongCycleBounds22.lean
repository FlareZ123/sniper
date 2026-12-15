import Std

/-! Exact rational side conditions in the Agent22 corrected interlacing proof.
These are kernel-decided scalar lemmas, not a formalization of the analytic
partial-fraction argument or of the complete finite GMP certificate. -/
namespace LongCycleBounds22

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- Unreduced exact rational arithmetic; inequalities include positivity of
both denominators and use integer cross multiplication. -/
structure Q where
  num : Int
  den : Int

def qAdd (a b : Q) : Q := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def qSub (a b : Q) : Q := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def qMul (a b : Q) : Q := ⟨a.num*b.num,a.den*b.den⟩
def qDiv (a b : Q) : Q := ⟨a.num*b.den,a.den*b.num⟩
instance (n : Nat) : OfNat Q n := ⟨⟨Int.ofNat n,1⟩⟩
instance : Coe Nat Q := ⟨fun n => ⟨Int.ofNat n,1⟩⟩
instance : Add Q := ⟨qAdd⟩
instance : Sub Q := ⟨qSub⟩
instance : Mul Q := ⟨qMul⟩
instance : Div Q := ⟨qDiv⟩
def qPow (a : Q) : Nat → Q
  | 0 => 1
  | n+1 => qMul a (qPow a n)
instance : HPow Q Nat Q := ⟨qPow⟩
def qLt (a b : Q) : Prop := 0<a.den ∧ 0<b.den ∧ a.num*b.den<b.num*a.den
instance : LT Q := ⟨qLt⟩
instance (a b : Q) : Decidable (a < b) :=
  inferInstanceAs (Decidable (0<a.den ∧ 0<b.den ∧ a.num*b.den<b.num*a.den))
def eqv (a b : Q) : Prop := 0<a.den ∧ 0<b.den ∧ a.num*b.den=b.num*a.den
instance (a b : Q) : Decidable (eqv a b) :=
  inferInstanceAs (Decidable (0<a.den ∧ 0<b.den ∧ a.num*b.den=b.num*a.den))

def R : Q := 63/25
def v : Q := 4/5
def B : Q := 2/25
def C : Q := 1 + 3*(16/24 : Q)^6 + 5*(16/40 : Q)^6 +
  16^6 * (1/(7:Q)^11 + 1/(20*(7:Q)^10))
def poleTail : Q := 3*(8/16 : Q)^6 + 5*(8/32 : Q)^6 +
  8^6 * (1/(7:Q)^11 + 1/(20*(7:Q)^10))

theorem rhoBounds : (25/4 : Q)*128+10 < R^2*129 ∧ R^2>25/4 ∧
    (31/10 : Q)^2 > (3/2)*R^2 ∧ (31/10 : Q) > (6/5)*R := by decide

theorem poleBounds : C < 4/3 ∧ poleTail < 1/10 := by decide

theorem coefficientBounds : (R/v)^2*129/(128*127) < B ∧
    (R/v)^2*129/64^2 < 4/9 ∧ (R/v)^2*129/126^2 < 1/4 := by decide

theorem farDegreeBounds : (11/4 : Q)^2*(R/v)^2*129/128^2 < 16/25 ∧
    R^2*129/8 < 128 ∧ (25/36 : Q)*128^2*129*(4/5 : Q)^128 < (1/1000 : Q)^2 ∧
    (4/5 : Q)*129*130/128^2 < 1 := by decide

theorem rootSmall : (10/7 : Q)^2>2 ∧
    ((10/7)* (8/3)*B+1/1000)/(1-B) < 1/3 := by decide

theorem nextPoleLarge : 1-(11/30 : Q)^2>(9/10 : Q)^2 ∧
    eqv ((9/10 : Q)-1/10-1/3) (7/15) := by decide

theorem nextPerturbationSmall : B/3+(10/7)*(4/3)*B+1/1000 < 1/5 ∧
    (1/5 : Q)<7/15 := by decide

def radius : Q := 4/3
def shortLogMass : Q := radius/(1-radius/2) +
  ((List.range 7).map (fun i => (2 : Q)*radius^(i+2)/((i+2 : Nat)*(1-(radius/2)^(i+2))))).sum

theorem shortLogMassBound : shortLogMass < 21 := by decide

def smallCutoffError : Q := (1152/39)*3^21*(3/4 : Q)^129

theorem smallCutoffBounds : (128+3 : Q)*smallCutoffError < 1/100 ∧
    (3/4 : Q)*132/131<1 := by decide

def delta (q : Q) : Q := (5/(4*q))^5
def dev (q : Q) : Q := 2*q*delta q/(1-delta q)

theorem largeCutoffBounds : delta 2 < 1/10 ∧ dev 2+dev 3<1/2 ∧ dev 3+dev 4<1/5 := by decide

def tailMass : Q := 296/2401

theorem geometricTail : eqv (2*((1/50 : Q)/(1-1/50)^2+2*(1/50)/(1-1/50))) tailMass := by decide

theorem shortCutoffTailSmall :
    (39/64 : Q)*(99/100) > (89/64)*(101/100)*(2*(1/50)+tailMass) ∧
    (231/256 : Q)*(99/100) > (89/64)*(101/100)*(2*(1/7)+tailMass) := by decide

theorem longCutoffTailSmall :
    (9/10 : Q)*(1/2) > (11/10)*(3/2)*(2*(1/50)+tailMass) ∧
    (9/10 : Q)*(4/5) > (11/10)*(3/2)*(2*(1/7)+tailMass) := by decide

/-- The order part of the finite sign certificate. With one f-root in each
odd interval and one g-root in each even interval, they strictly interlace.
The real-polynomial IVT and degree bound supply these interval hypotheses;
this lemma itself is generic and does not assume rational roots. -/
theorem separatorInterlaces {α : Type} [LT α]
    (htrans : ∀ {a b c : α}, a<b → b<c → a<c)
    (d : Nat) (s f g : Nat → α)
    (fl : ∀ i, i<d → s (2*i+1)<f i)
    (fr : ∀ i, i<d → f i<s (2*i+2))
    (gl : ∀ i, i<d+1 → s (2*i)<g i)
    (gr : ∀ i, i<d+1 → g i<s (2*i+1)) :
    ∀ i, i<d → g i<f i ∧ f i<g (i+1) := by
  intro i hi
  have hi' : i<d+1 := by omega
  have hi'' : i+1<d+1 := by omega
  have hidx : 2*(i+1)=2*i+2 := by omega
  exact ⟨htrans (gr i hi') (fl i hi),
    htrans (fr i hi) (by simpa only [hidx] using gl (i+1) hi'')⟩

#print axioms rhoBounds
#print axioms poleBounds
#print axioms coefficientBounds
#print axioms farDegreeBounds
#print axioms rootSmall
#print axioms nextPoleLarge
#print axioms nextPerturbationSmall
#print axioms shortLogMassBound
#print axioms smallCutoffBounds
#print axioms largeCutoffBounds
#print axioms geometricTail
#print axioms shortCutoffTailSmall
#print axioms longCutoffTailSmall
#print axioms separatorInterlaces
end LongCycleBounds22
