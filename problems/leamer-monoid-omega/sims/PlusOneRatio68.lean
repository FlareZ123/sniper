import Std

namespace PlusOneRatio68

-- Variable-denominator supporting arithmetic for the proof, not a formalization
-- of the Leamer-monoid semantics.

theorem pairHeight (p h1 h2 : Nat) (hp : 3 <= p)
    (h1lo : 2 <= h1) (h1hi : h1 < p) (h2lo : 2 <= h2) (h2hi : h2 < p) :
    ∃ x y : Nat, x+y=h1+h2 ∧ 1<=x ∧ x<=p ∧ 1<=y ∧ y<=p ∧
      (x=p ∨ y=1) := by
  by_cases h : h1+h2<=p+1
  · exact ⟨h1+h2-1,1,by omega,by omega,by omega,by omega,by omega,Or.inr rfl⟩
  · exact ⟨p,h1+h2-p,by omega,by omega,by omega,by omega,by omega,Or.inl rfl⟩

theorem splitBudget (R cap1 cap2 : Nat) (h : R<=cap1+cap2) :
    ∃ R1 R2 : Nat, R1+R2=R ∧ R1<=cap1 ∧ R2<=cap2 := by
  by_cases h1 : R<=cap1
  · exact ⟨R,0,by omega,h1,by omega⟩
  · exact ⟨cap1,R-cap1,by omega,by omega,by omega⟩

theorem quotaFloor (k g a h q B : Nat) (_hk : 0<k) (hg : 0<g)
    (hh : 1<=h) (hA : (a*k+g)*h+B<=k*q) : a*h+1<=q := by
  by_cases hn : a*h+1<=q
  · exact hn
  · have hq : q<=a*h := by omega
    have hm := Nat.mul_le_mul_left k hq
    have he : (a*k+g)*h=k*(a*h)+g*h := by
      rw [Nat.add_mul, Nat.mul_comm a k, Nat.mul_assoc]
    rw [he] at hA
    have hpos : 0<g*h := Nat.mul_pos hg (by omega)
    omega

theorem capacityPair (p g h1 h2 x y : Nat) (hh : x+y=h1+h2)
    (h1p : h1<=p) (h2p : h2<=p) (hxp : x<=p) (hyp : y<=p) :
    (p-h1)*g+(p-h2)*g=(p-x)*g+(p-y)*g := by
  rw [← Nat.add_mul, ← Nat.add_mul]
  congr 1
  omega

theorem countBound (p r t c n h : Nat) (hp : 3<=p) (ht : t<p)
    (hn : n<=2) (hh1 : n<=h) (hh2 : p*c+h<=p*r+t+1) :
    c+n<=r+2 := by
  have hc : c<=r+1 := by
    by_cases h : c<=r+1
    · exact h
    · have hm := Nat.mul_le_mul_left p (show r+2<=c by omega)
      rw [Nat.mul_add] at hm
      omega
  by_cases hc' : c<=r
  · omega
  · have he : c=r+1 := by omega
    subst c
    rw [Nat.mul_add, Nat.mul_one] at hh2
    omega

theorem countZeroRemainder (p r c n h : Nat) (hp : 3<=p)
    (hn : n<=2) (hh1 : n<=h) (hh2 : p*c+h<=p*r+1) : c+n<=r+1 := by
  have hc : c<=r := by
    by_cases h : c<=r
    · exact h
    · have hm := Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega
  by_cases he : c=r
  · subst c
    omega
  · omega

theorem countOneRemainderEquality (p r c n h : Nat) (hp : 3<=p)
    (hn : n<=2) (hh1 : n<=h) (hh2 : p*c+h<=p*r+2) (he : c+n=r+2) :
    c=r ∧ n=2 ∧ h=2 := by
  have hc : c<=r := by
    by_cases h : c<=r
    · exact h
    · have hm := Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega
  have hc' : c=r := by omega
  subst c
  omega

theorem selectEarly (p r t c h : Nat) (hh : h<=p) (_ht : t+2<=p)
    (hH : p*r+t+2<=p*c+h) : r+1<=c ∨ (c=r ∧ t+2<=h) := by
  by_cases hc : r+1<=c
  · exact Or.inl hc
  · have he : c=r := by
      by_cases h : c=r
      · exact h
      · have hm := Nat.mul_le_mul_left p (show c+1<=r by omega)
        rw [Nat.mul_add, Nat.mul_one] at hm
        omega
    subst c
    exact Or.inr ⟨rfl,by omega⟩

theorem selectLate (p r c h : Nat) (hh : h<=p)
    (hH : p*(r+1)+1<=p*c+h) : r+2<=c ∨ (c=r+1 ∧ 1<=h) := by
  by_cases hc : r+2<=c
  · exact Or.inl hc
  · have he : c=r+1 := by
      by_cases h : c=r+1
      · exact h
      · have hm := Nat.mul_le_mul_left p (show c+1<=r+1 by omega)
        rw [Nat.mul_add, Nat.mul_one] at hm
        omega
    subst c
    exact Or.inr ⟨rfl,by omega⟩

theorem shortWitnessNeedsTall (p j n : Nat) (_hp : 3<=p) (hn : 1<=n)
    (hnj : n<=j+1) (hH : p*j+2<=p*(n-1)+1) : False := by
  have hm := Nat.mul_le_mul_left p (show n-1<=j by omega)
  omega

theorem witnessQuotaMismatch (a H j : Nat) : a*H+j+1≠a*H+j+2 := by omega

theorem muCarryExclusion (d k g W P A : Int)
    (hd : k+g<=d) (hg : 0<g) (hw : P+k<W)
    (hA : A<=P+2*(k-g)) : A-W<d := by omega

theorem gapInteriorCarry (d k g W P A : Int)
    (hd : k+g<=d) (hg : 0<g) (hw : P+k<W)
    (hA : A<=P+d+2*(k-g)) : A-W<2*d := by omega

theorem lightMuBoundary (k g S B M beta d : Int)
    (hg : 0<g) (_hk : 3*g<=k) (hs : 0<S) (hb : 0<=B)
    (hc : S+B<=k-2*g) (hd : k+g<=d) (hbeta : d<=beta) :
    0<=k-2*g-S-B ∧ k-2*g-S-B<d ∧
    M-beta<=M+B-(k-g) ∧ M+B-(k-g)<M := by omega

theorem gapCarryNecessary (k g S beta d R A1 A2 : Int)
    (hR : R<=beta) (hA : 2*d+2*(k-g)-R<=A1+A2)
    (hbudget : A1+A2<=2*d+k-2*g-S) : k+S<=beta := by omega

theorem gapCarrySufficient (k g S B M beta : Int)
    (hg : 0<g) (hk : 3*g<=k) (hs : 0<S) (hb : 0<=B)
    (hc : S+B<=k-2*g) (hbeta : k+S<=beta) :
    0<k+S+B ∧ k+S+B<=2*(k-g) ∧
    M-beta<=M-k-S ∧ M-k-S<M := by omega

theorem catenarySeparation (k g S d A : Int)
    (hg : 0<g) (_hk : 3*g<=k) (hs : 0<S) (hd : k+g<=d)
    (hA : A=2*d+k-2*g-S) : A<3*d ∧ A<2*d+k-g := by omega

#print axioms pairHeight
#print axioms splitBudget
#print axioms quotaFloor
#print axioms capacityPair
#print axioms countBound
#print axioms countZeroRemainder
#print axioms countOneRemainderEquality
#print axioms selectEarly
#print axioms selectLate
#print axioms shortWitnessNeedsTall
#print axioms witnessQuotaMismatch
#print axioms muCarryExclusion
#print axioms gapInteriorCarry
#print axioms lightMuBoundary
#print axioms gapCarryNecessary
#print axioms gapCarrySufficient
#print axioms catenarySeparation
end PlusOneRatio68
