import Std
namespace PlusTwoRatio68

-- Arithmetic support for the variable-denominator normalization and witnesses.
-- This is not a formalization of the monoid semantics.
theorem pairNormalize (b i j : Nat) (hb : 2<=b)
    (hi : 2<=i ∧ i<b) (hj : 2<=j ∧ j<b) :
    ∃ v w : Nat, v+w=i+j ∧ 1<=v ∧ v<=b ∧ 1<=w ∧ w<=b ∧ (v=b ∨ w=1) := by
  by_cases hh : i+j<=b+1
  · exact ⟨i+j-1,1,by omega,by omega,by omega,by omega,by omega,Or.inr rfl⟩
  · exact ⟨b,i+j-b,by omega,by omega,by omega,by omega,by omega,Or.inl rfl⟩

theorem tripleHeight (p b j : Nat) (hp : p=2*b+1) (hj : 2<=j ∧ j<=b) :
    1<=b+b+j-p ∧ b+b+j-p<=b-1 := by omega

theorem tripleQuota (a p H : Nat) (hH : p<=H) :
    a*p+2+(a*(H-p)+1)=a*H+3 := by
  have he : a*p+a*(H-p)=a*H := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

theorem countEarly (p b r c n z : Nat) (hp : p=2*b+1) (hb : 2<=b)
    (hn : n<=3) (_hz : n<=z) (hnz : n=3 → b+2<=z)
    (hH : p*c+z<=p*r+b+1) : c+n<=r+2 := by
  have hc : c<=r := by
    by_cases h : c<=r
    · exact h
    · have hm:=Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  by_cases he : c=r
  · subst c
    by_cases h : n=3
    · have h' := hnz h
      omega
    · omega
  · omega

theorem countLate (p b r c n z : Nat) (hp : p=2*b+1) (hb : 2<=b)
    (hn : n<=3) (hz : n<=z) (hH : p*c+z<=p*(r+1)+1) : c+n<=r+3 := by
  have hc : c<=r+1 := by
    by_cases h : c<=r+1
    · exact h
    · have hm:=Nat.mul_le_mul_left p (show r+2<=c by omega)
      rw [Nat.mul_add] at hm
      rw [Nat.mul_add,Nat.mul_one] at hH
      omega
  by_cases h : c<=r
  · omega
  · have he : c=r+1 := by omega
    subst c
    omega

theorem countBoundary (p b r c n z : Nat) (hp : p=2*b+1) (hb : 2<=b)
    (hn : n<=3) (hz : n<=z) (hH : p*c+z<=p*(r+1)+1)
    (hN : c+n=r+3) : c=r ∧ n=3 := by
  have hc : c<=r+1 := by
    by_cases h : c<=r+1
    · exact h
    · have hm:=Nat.mul_le_mul_left p (show r+2<=c by omega)
      rw [Nat.mul_add] at hm
      rw [Nat.mul_add,Nat.mul_one] at hH
      omega
  by_cases h : c<=r
  · omega
  · have he : c=r+1 := by omega
    subst c
    omega

theorem shortWitnessHeight (p b j c n : Nat) (hp : p=2*b+1) (hb : 2<=b)
    (hn : c<=n) (hn' : n<=j+2) (hc : p*c<=p*j+b+2)
    (hH : p*j+b+2<=p*c+b*(n-c)) : c=j := by
  have hcle : c<=j := by
    by_cases h : c<=j
    · exact h
    · have hm:=Nat.mul_le_mul_left p (show j+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  by_cases hne : c=j
  · exact hne
  ·
    have hsum : c+(n-c)=n := by omega
    have hpc : p*c=b*c+(b+1)*c := by
      rw [← Nat.add_mul]
      congr 1
      omega
    have hpb : p*j=b*j+(b+1)*j := by
      rw [← Nat.add_mul]
      congr 1
      omega
    have hsum' : b*c+b*(n-c)=b*n := by rw [← Nat.mul_add,hsum]
    have h1:=Nat.mul_le_mul_left b hn'
    rw [Nat.mul_add] at h1
    have h2:=Nat.mul_le_mul_left (b+1) (show c+1<=j by omega)
    rw [Nat.mul_add,Nat.mul_one] at h2
    omega

theorem matchingCarryOne (k beta M B V Av Ar : Int)
    (hv : M-beta<=V+Av) (hr : k-(M+B-V)<=Ar) : k-beta-B<=Av+Ar := by omega

theorem matchingCarryTwo (k beta M B V Av Ar : Int)
    (hv : M-beta<=V+Av) (hr : 2*k-(M+B-V)<=Ar) : 2*k-beta-B<=Av+Ar := by omega

theorem muSmallBoundary (g E S : Int) (hs : S=E+1) (hc : S<=g) : E+1<=g := by omega

theorem gapCarryNecessary (d K Z S beta U A1 A2 : Int)
    (hU : U<=beta) (hA : 2*d+2*K-U<=A1+A2)
    (hB : A1+A2<=2*d+Z-S) : 2*K-Z+S<=beta := by omega

theorem gapCarrySufficient (K Z S B M beta : Int)
    (hK : 0<K) (hZ : Z<=K) (hS : 0<S) (hB : 0<=B)
    (hc : S+B<=Z) (hbeta : 2*K-Z+S<=beta) :
    0<2*K-Z+S+B ∧ 2*K-Z+S+B<=2*K ∧ M-beta<=M-(2*K-Z+S) := by omega

theorem catenarySeparation (d K Z S A : Int) (hS : 0<S)
    (hZ : Z<=K) (hK : K<d) (hA : A=2*d+Z-S) : A<3*d ∧ A<2*d+K := by omega

theorem muCarryExclusion (d k g W P A : Int) (hg : 0<g)
    (hd : k+2*g<=d) (hw : P+k<W) (ha : A<=P+2*k-3*g) : A-W<d := by omega

theorem gapInteriorCarry (d k g W P A : Int) (hg : 0<g)
    (hd : k+2*g<=d) (hw : P+k<W) (ha : A<=P+d+2*k-4*g) : A-W<2*d := by omega

theorem matchingLateResidue (p b t : Int) (hp : p=2*b+1)
    (ht : b+2<=t) : 2*p-1-2*t<=p-4 := by omega

#print axioms pairNormalize
#print axioms tripleHeight
#print axioms tripleQuota
#print axioms countEarly
#print axioms countLate
#print axioms countBoundary
#print axioms shortWitnessHeight
#print axioms matchingCarryOne
#print axioms matchingCarryTwo
#print axioms muSmallBoundary
#print axioms gapCarryNecessary
#print axioms gapCarrySufficient
#print axioms catenarySeparation
#print axioms muCarryExclusion
#print axioms gapInteriorCarry
#print axioms matchingLateResidue
end PlusTwoRatio68
