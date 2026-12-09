import Std

/- The exact finite arithmetic gate in the order-nine S3 row census. -/
theorem permBalanceParity (n0 n1 n2 n3 n4 n5 : Nat)
    (h00 : n0+n1=3) (h01 : n2+n3=3) (h02 : n4+n5=3)
    (h10 : n2+n4=3) (h11 : n0+n5=3) (h12 : n1+n3=3)
    (h20 : n3+n5=3) (h21 : n1+n4=3) (h22 : n0+n2=3) :
    n0=n3 ∧ n3=n4 ∧ n1=n2 ∧ n2=n5 ∧ n0+n1=3 := by omega

theorem permBalanceTypes (k l : Nat) (h : k+l=3) (hk : k>0) :
    (k=1 ∧ l=2) ∨ (k=2 ∧ l=1) ∨ (k=3 ∧ l=0) := by omega

def cval (sgn : Bool) (e t : Fin 3) : Nat :=
  if sgn then (if e=t then 5 else 2) else (if e=t then 1 else 4)

theorem exceptionalDistinct : ∀ (sgn : Bool) (a b c : Fin 3),
    (∀ t : Fin 3, cval sgn a t+cval sgn b t+cval sgn c t=9) →
    a ≠ b ∧ a ≠ c ∧ b ≠ c := by decide

theorem ternaryLinkGate :
    (27-3:Nat)+9=33 ∧ (27-3:Nat)-9=15 ∧ (3-1:Nat)*(3-2)=2 := by decide

#print axioms permBalanceParity
#print axioms permBalanceTypes
#print axioms exceptionalDistinct
#print axioms ternaryLinkGate
