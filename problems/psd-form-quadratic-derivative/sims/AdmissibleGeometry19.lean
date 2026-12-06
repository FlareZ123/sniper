import Lean

/- Denominator-cleared zonal harmonic coefficients and the exact first three
   transverse-degree jets of a quadratic annihilator. The proof is universal
   in the ordered-ring dimension and degree parameters; the manuscript derives
   these scalar equations from the actual polynomial differential operator. -/
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
namespace AdmissibleGeometry19
open Std Lean.Grind
universe u v
variable {R : Type u} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def c0 (n : R) : R := 8*n*(n+2)
def c1 (n d : R) : R := -4*(n+2)*d*(d-1)
def c2 (d : R) : R := d*(d-1)*(d-2)*(d-3)

def jet0 (n d a tau : R) : R := d*(d-1)*c0 n*a+2*c1 n d*tau
def jet1 (n d b : R) : R := 4*c1 n d*(d-2)*b
def jetDiag (n d a tau c : R) : R := c1 n d*(d-2)*(d-3)*a+4*c2 d*tau+8*c2 d*c
def jetOff (d c : R) : R := 16*c2 d*c

theorem recurrence0 (n d : R) : d*(d-1)*c0 n+2*n*c1 n d=0 := by
  unfold c0 c1; grind

theorem recurrence1 (n d : R) : (d-2)*(d-3)*c1 n d+4*(n+2)*c2 d=0 := by
  unfold c1 c2; grind

theorem jet0Factor (n d a tau : R) : jet0 n d a tau=8*(n+2)*d*(d-1)*(n*a-tau) := by
  unfold jet0 c0 c1; grind

theorem jet1Factor (n d b : R) : jet1 n d b= -16*(n+2)*d*(d-1)*(d-2)*b := by
  unfold jet1 c1; grind

theorem jetDiagFactor (n d a tau c : R) : jetDiag n d a tau c=4*c2 d*(tau+2*c-(n+2)*a) := by
  unfold jetDiag c1 c2; grind

theorem cancelPos (a b : R) (ha : 0<a) (h : a*b=0) : b=0 := by
  rcases LinearOrder.trichotomy 0 b with hb | hb | hb
  · have hh := OrderedRing.mul_pos ha hb
    grind
  · exact hb.symm
  · have hh := OrderedRing.mul_neg_of_pos_of_neg ha hb
    grind

theorem c2pos (d : R) (hd : 3<d) : 0<c2 d := by
  unfold c2
  exact OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)) (by grind)

-- All coefficient equations are stated for every entry, not a finite sample.
-- tau stands for the transverse trace; no separate trace assumption is needed
-- for the forward implication because jet0 already determines it.
theorem uniqueFromJet {ι : Type v} [DecidableEq ι] (n d a tau : R)
    (b : ι→R) (C : ι→ι→R) (hn:0<n) (hd:3<d) :
    (jet0 n d a tau=0 ∧ (∀ i, jet1 n d (b i)=0) ∧
      (∀ i, jetDiag n d a tau (C i i)=0) ∧
      (∀ i j, i≠j → jetOff d (C i j)=0)) ↔
    (tau=n*a ∧ (∀ i,b i=0) ∧ (∀ i j,C i j=if i=j then a else 0)) := by
  constructor
  · rintro ⟨h0,h1,hdiag,hoff⟩
    have hp0 : 0<8*(n+2)*d*(d-1) :=
      OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)) (by grind)
    rw [jet0Factor] at h0
    have ht := cancelPos _ _ hp0 h0
    have htau : tau=n*a := by grind
    have hp1 : 0<16*(n+2)*d*(d-1)*(d-2) :=
      OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)) (by grind)) (by grind)
    have hp2 := c2pos d hd
    refine ⟨htau,?_,?_⟩
    · intro i
      have he := h1 i
      rw [jet1Factor] at he
      have he' : (16*(n+2)*d*(d-1)*(d-2))*b i=0 := by grind
      exact cancelPos _ _ hp1 he'
    · intro i j
      by_cases hij:i=j
      · subst j
        have he := hdiag i
        rw [jetDiagFactor] at he
        have h := cancelPos _ _ (OrderedRing.mul_pos (show 0<(4:R) by grind) hp2) he
        simp
        grind
      · have he := hoff i j hij
        unfold jetOff at he
        have h := cancelPos _ _ (OrderedRing.mul_pos (show 0<(16:R) by grind) hp2) he
        simp [hij,h]
  · rintro ⟨ht,hb,hc⟩
    refine ⟨?_,?_,?_,?_⟩
    · rw [jet0Factor,ht]; grind
    · intro i; rw [hb]; unfold jet1; grind
    · intro i; rw [hc,ite_eq_left rfl,jetDiagFactor,ht]; grind
    · intro i j hij; rw [hc,ite_eq_right hij]; unfold jetOff; grind

-- The cubic case: the first two jets already give exactly trace and mixed
-- block constraints, with no restriction on the trace-free transverse block.
theorem cubicFromJet {ι : Type v} (n a tau : R) (b : ι→R) (hn:0<n) :
    (jet0 n 3 a tau=0 ∧ ∀ i,jet1 n 3 (b i)=0) ↔ (tau=n*a ∧ ∀ i,b i=0) := by
  constructor
  · rintro ⟨h0,hb⟩
    rw [jet0Factor] at h0
    have hp : 0<8*(n+2)*(3:R)*(3-1) :=
      OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)) (by grind)
    have ht := cancelPos _ _ hp h0
    refine ⟨by grind,?_⟩
    intro i
    have he := hb i
    rw [jet1Factor] at he
    have hp' : 0<16*(n+2)*(3:R)*(3-1)*(3-2) :=
      OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)) (by grind)) (by grind)
    have he' : 16*(n+2)*3*(3-1)*(3-2)*b i=0 := by grind
    exact cancelPos _ _ hp' he'
  · rintro ⟨ht,hb⟩
    refine ⟨?_,?_⟩
    · rw [jet0Factor,ht]; grind
    · intro i; rw [hb]; unfold jet1; grind

#print axioms recurrence0
#print axioms recurrence1
#print axioms jet0Factor
#print axioms jet1Factor
#print axioms jetDiagFactor
#print axioms uniqueFromJet
#print axioms cubicFromJet
end AdmissibleGeometry19
