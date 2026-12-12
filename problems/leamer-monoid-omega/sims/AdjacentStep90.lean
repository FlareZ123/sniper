import Std

namespace AdjacentStep

theorem quotientBudget (b t l h q : Nat) (hh : h=(b+1)*t+l) :
    b*t+l ≤ q ↔ h ≤ q+t := by
  rw [Nat.add_mul, Nat.one_mul] at hh
  omega

theorem lengthBudget (b t l h : Nat) (hh : h=(b+1)*t+l) :
    h=t+l+b*t := by
  rw [Nat.add_mul, Nat.one_mul] at hh
  omega

theorem heightDeficit (b g t l h A : Nat) (hh : h=(b+1)*t+l) :
    (g*(b+1))*(b*t)+(g*b)*l ≤ A ↔ (g*b)*h ≤ A := by
  have he : (g*(b+1))*(b*t)=(g*b)*((b+1)*t) := by
    simp only [Nat.mul_assoc]
    rw [Nat.mul_left_comm (b+1) b t]
  rw [hh, he, Nat.mul_add]

theorem bridgeHeight (b T e t h l A0 : Nat)
    (hb : b≥2) (he : e<b) (ht : T≤t)
    (ha : A0=(b+1)*T+e) (hl : h=l+b*t) :
    l-(h-A0) ≤ T+b-2+(if e=b-1 then 1 else 0) := by
  rw [Nat.add_mul, Nat.one_mul] at ha
  have hm := Nat.mul_le_mul_left b ht
  split
  · rename_i heq
    omega
  · rename_i heq
    omega

theorem bridgeQuotient (b T e t h l q Q : Nat)
    (hb : b≥2) (he : e<b) (ht : T≤t) (hq : q+t≥h)
    (hQ : Q=b*T+e) (hl : h=l+b*t) :
    l-(q-Q+1) ≤ T+b-2+(if e=b-1 then 1 else 0) := by
  have hm := Nat.mul_le_mul_left (b-1) ht
  have hb' : b=(b-1)+1 := by omega
  have hm1 : b*T=(b-1)*T+T := by
    conv => lhs; rw [hb',Nat.add_mul,Nat.one_mul]
  have hm2 : b*t=(b-1)*t+t := by
    conv => lhs; rw [hb',Nat.add_mul,Nat.one_mul]
  split
  · rename_i heq
    omega
  · rename_i heq
    omega

theorem hardFactorization (b T t l : Nat)
    (hn : T+b+1≤t+l) :
    b+2≤l ∨ T+1≤t ∨ (t=T ∧ l=b+1) := by omega

theorem reductionBudget (b T e Q A0 : Nat)
    (hb : b≥2) (he : e≤b-2)
    (hQ : Q=b*T+e) (ha : A0=(b+1)*T+e) :
    Q+2≤b*(T+1) ∧ A0+2≤(b+1)*(T+1) ∧ A0+2≤(b+1)*T+b := by
  rw [Nat.mul_add,Nat.mul_one,Nat.mul_add,Nat.mul_one]
  omega

theorem exceptionalCarry (g b e E : Nat)
    (hb : b≥2) (he : e=b-2) (hE : E<g*e) :
    2*g<g*b-E := by
  have he' : b=e+2 := by omega
  rw [he',Nat.mul_add]
  have hh : g*2=2*g := Nat.mul_comm _ _
  omega

end AdjacentStep

#print axioms AdjacentStep.quotientBudget
#print axioms AdjacentStep.lengthBudget
#print axioms AdjacentStep.heightDeficit
#print axioms AdjacentStep.bridgeHeight
#print axioms AdjacentStep.bridgeQuotient
#print axioms AdjacentStep.hardFactorization
#print axioms AdjacentStep.reductionBudget
#print axioms AdjacentStep.exceptionalCarry
