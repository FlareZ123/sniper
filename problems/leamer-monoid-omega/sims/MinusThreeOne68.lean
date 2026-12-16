import Std
namespace MinusThreeOne68

-- Arithmetic certificates used in the proof. Not a formalization of monoid semantics.
theorem pairHeights (p h l : Nat) (hh : 3 <= h) (hp : p=3*h-2) (hl : l=2*h-1) :
    h+h=l+1 ∧ h+l=p+1 ∧ l+l=p+h := by omega

theorem firstRecord (p h j : Nat) (hp : p=3*h-2) (hh : 3<=h) (hj : 1<=j ∧ j<h) :
    3*j<p ∧ 2<3*j := by omega

theorem secondRecord (p h j : Nat) (hp : p=3*h-2) (hh : 3<=h) (hj : h<=j ∧ j<2*h-1) :
    p<=3*j ∧ 3*j<2*p ∧ 2<=3*j-p := by omega

theorem thirdRecord (p h j : Nat) (hp : p=3*h-2) (hh : 3<=h) (hj : 2*h-1<=j ∧ j<p) :
    2*p<=3*j ∧ 3*j<3*p ∧ 1<=3*j-2*p := by omega

theorem recordErrors (p h : Nat) (hp : p=3*h-2) (hh : 3<=h) :
    3*h-p=2 ∧ 3*(2*h-1)-2*p=1 := by omega

theorem countEarly (p h r c n z t : Nat) (hp : p=3*h-2) (hh : 3<=h)
    (ht : t<=h-2) (hn : n<=h) (hz : n<=z) (hH : p*c+z<=p*r+t+1) : c+n<=r+h-1 := by
  have hc : c<=r := by
    by_cases hcr : c<=r
    · exact hcr
    · have hm:=Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  by_cases he : c=r
  · subst c
    omega
  · omega

theorem countLate (p h r c n z : Nat) (hp : p=3*h-2) (hh : 3<=h)
    (hn : n<=h) (hz : n<=z) (hH : p*c+z<=p*(r+1)+1) : c+n<=r+h := by
  have hc : c<=r+1 := by
    by_cases hcr : c<=r+1
    · exact hcr
    · have hm:=Nat.mul_le_mul_left p (show r+2<=c by omega)
      rw [Nat.mul_add] at hm
      rw [Nat.mul_add,Nat.mul_one] at hH
      omega
  by_cases hcr : c<=r
  · omega
  · have he : c=r+1 := by omega
    subst c
    omega

theorem selectEarly (p r t c z : Nat) (hz : z<=p) (_ht : t+2<=p)
    (hH : p*r+t+2<=p*c+z) : r+1<=c ∨ (c=r ∧ t+2<=z) := by
  by_cases hc : r+1<=c
  · exact Or.inl hc
  · have he : c=r := by
      by_cases he' : c=r
      · exact he'
      · have hm:=Nat.mul_le_mul_left p (show c+1<=r by omega)
        rw [Nat.mul_add,Nat.mul_one] at hm
        omega
    subst c
    exact Or.inr ⟨rfl,by omega⟩

theorem boundaryLight (g S B M beta Z R : Int) (hg : 0<g) (hS : 0<S) (hB : 0<=B)
    (hZ : Z=2*g ∨ Z=5*g) (hchi : S+B<=Z) (hbeta : 6*g-Z+S<=beta)
    (hR : R=6*g-Z+S+B) : 0<R ∧ R<=6*g ∧ M-beta<=M+B-R ∧ M+B-R<M := by omega

theorem carryNecessary (g S beta Z R d A1 A2 : Int)
    (hR : R<=beta) (hA : 2*d+6*g-R<=A1+A2)
    (hbudget : A1+A2<=2*d+Z-S) : 6*g-Z+S<=beta := by omega

theorem carryBudget (g S Z d beta : Int) (hg : 0<g) (_hS : 0<S) (hd : 4*g<=d)
    (hb : d<=beta) (_hZ : Z=2*g ∨ Z=5*g) (hf : beta<6*g-Z+S) : Z-S<d := by omega

theorem separation (g S Z d A : Int) (hg : 0<g) (_hS : 0<S)
    (hd : 4*g<=d) (hs : Z-S<3*g) (hA : A=2*d+Z-S) : A<3*d ∧ A<2*d+3*g := by omega

theorem muCarryExclusion (d k g W P A : Int) (hg : 0<g)
    (hd : 4*g<=d) (hw : P+k<W) (ha : A<=P+k+2*g) : A-W<d := by omega

theorem interiorGapCarry (d k g W P A : Int) (hg : 0<g) (hk : 7*g<=k)
    (hd' : 4*g<=d) (hw : P+k<W) (ha : A<=P+d+9*g) : A-W<2*d := by omega

#print axioms pairHeights
#print axioms firstRecord
#print axioms secondRecord
#print axioms thirdRecord
#print axioms recordErrors
#print axioms countEarly
#print axioms countLate
#print axioms selectEarly
#print axioms boundaryLight
#print axioms carryNecessary
#print axioms carryBudget
#print axioms separation
#print axioms muCarryExclusion
#print axioms interiorGapCarry
end MinusThreeOne68
