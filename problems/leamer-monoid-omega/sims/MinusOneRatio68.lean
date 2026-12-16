import Std

namespace MinusOneRatio68

-- Unbounded integer count and subset-selection lemmas, with variable denominator p.
-- These are supporting arithmetic results; the Leamer atom semantics are proved in prose.

theorem countEarly (p r t c a : Nat) (_hp : 3<=p) (ht : t+2<=p)
    (ha : a<=p) (hh : p*c+a<=p*r+t+1) : c+a<=r+p-1 := by
  have hcr : c<=r := by
    by_cases h : c<=r
    · exact h
    · have hmul := Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega
  by_cases hc : c=r
  · subst c
    omega
  · omega

theorem countLate (p r c a : Nat) (hp : 3<=p) (ha : a<=p)
    (hh : p*c+a<=p*(r+1)+1) : c+a<=r+p := by
  have hcr : c<=r+1 := by
    by_cases h : c<=r+1
    · exact h
    · have hmul := Nat.mul_le_mul_left p (show (r+1)+1<=c by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega
  by_cases hc : c<=r
  · omega
  · have hc' : c=r+1 := by omega
    subst c
    omega

theorem subsetEarly (p r t c a : Nat) (_ht : t+2<=p) (ha : a<=p)
    (hh : p*r+t+2<=p*c+a) : r+1<=c ∨ (c=r ∧ t+2<=a) := by
  by_cases hc : r+1<=c
  · exact Or.inl hc
  · right
    have hcr : c=r := by
      by_cases h : c=r
      · exact h
      · have hm := Nat.mul_le_mul_left p (show c+1<=r by omega)
        rw [Nat.mul_add, Nat.mul_one] at hm
        omega
    subst c
    exact ⟨rfl, by omega⟩

theorem subsetLate (p r c a d : Nat) (hd : 1<=d) (ha : a<=p)
    (hh : p*(r+1)+d<=p*c+a) : r+2<=c ∨ (c=r+1 ∧ d<=a) := by
  by_cases hc : r+2<=c
  · exact Or.inl hc
  · right
    have hcr : c=r+1 := by
      by_cases h : c=r+1
      · exact h
      · have hm := Nat.mul_le_mul_left p (show c+1<=r+1 by omega)
        rw [Nat.mul_add, Nat.mul_one] at hm
        omega
    subst c
    exact ⟨rfl, by omega⟩

theorem pureHeightOrLong (p j c a : Nat) (hp : 3<=p)
    (hh : p*c+a=p*j) (hn : c+a<j+p-1) : c=j ∧ a=0 := by
  have hcr : c<=j := by
    by_cases h : c<=j
    · exact h
    · have hm := Nat.mul_le_mul_left p (show j+1<=c by omega)
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega
  have hprod : p*j=p*c+p*(j-c) := by
    rw [← Nat.mul_add]
    congr 1
    omega
  have ha : a=p*(j-c) := by omega
  by_cases hc : c=j
  · subst c
    omega
  · have hq : 1<=j-c := by omega
    have hm := Nat.mul_le_mul_left (p-1) hq
    rw [Nat.mul_one] at hm
    have hp' : p=1+(p-1) := by omega
    have hpp : p*(j-c)=(j-c)+(p-1)*(j-c) := by
      calc
        p*(j-c) = (1+(p-1))*(j-c) := congrArg (fun z => z*(j-c)) hp'
        _ = (j-c)+(p-1)*(j-c) := by rw [Nat.add_mul, Nat.one_mul]
    omega

theorem subsetSizeEarly (p r t : Nat) (hp : 3<=p) (ht : t+3<=p) :
    r+t+2<=r+p-1 := by omega

theorem subsetSizeLate (p r : Nat) (hp : 3<=p) : r+3<=r+p := by omega

theorem carryInterior (g delta P V k e W : Int)
    (he : 0<=e ∧ e<=g) (hk : 3*g<=k) (hv : V<=P-delta)
    (hw : P+k<W) : V+2*delta+e+2*g-W<delta := by omega

theorem carryTop (delta P k e W : Int) (he : e<=k) (hw : P+k<W) :
    P+2*delta+e-W<2*delta := by omega

theorem localRaySplit (delta t F A1 A2 : Nat)
    (hF : F<delta*(t+1)) (h1 : delta<=A1) (h2 : delta<=A2)
    (hA : A1+A2<=F) : A1<delta*t ∧ A2<delta*t := by
  rw [Nat.mul_add, Nat.mul_one] at hF
  omega

theorem nextMultiple (k delta g A q a : Nat) (_hg : 0<g) (hkg : 3*g<=k)
    (hd : delta+g=k*a) (hA : A=k*q) (h : 2*delta<A) : 2*a<=q := by
  by_cases hq : 2*a<=q
  · exact hq
  · have hm := Nat.mul_le_mul_left k (show q+1<=2*a by omega)
    rw [Nat.mul_add, Nat.mul_one] at hm
    have heq : k*(2*a)=2*(k*a) := by rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
    rw [heq] at hm
    omega

theorem exceptionQuota (k delta g W P A : Int)
    (hk : 3*g<=k) (hg : 0<g) (hw : 2*delta+k<W)
    (ha : A>=P+W-2*delta) : P+g<A := by omega

theorem boundaryLight (g S B M beta delta : Int)
    (hg : 0<g) (hs : 0<S) (hb : 0<=B) (hc : S+B<=g)
    (hd : 2*g<=delta) (hbeta : delta<=beta) (_hM : 2*beta<M) :
    0<=g-S-B ∧ g-S-B<delta ∧ M-beta<=M+B-2*g ∧ M+B-2*g<M := by omega

theorem boundarySeparation (g S delta A : Int)
    (hg : 0<g) (hs : 0<S) (hd : 2*g<=delta) (hA : A=2*delta+g-S) :
    A<2*delta+g ∧ A<3*delta := by omega

#print axioms countEarly
#print axioms countLate
#print axioms subsetEarly
#print axioms subsetLate
#print axioms pureHeightOrLong
#print axioms subsetSizeEarly
#print axioms subsetSizeLate
#print axioms carryInterior
#print axioms carryTop
#print axioms localRaySplit
#print axioms nextMultiple
#print axioms exceptionQuota
#print axioms boundaryLight
#print axioms boundarySeparation
end MinusOneRatio68
