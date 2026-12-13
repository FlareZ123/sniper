import Std
namespace StarMinimization97

theorem exchange (P E t s A D C : Rat)
    (hP : 1 ≤ P-t) (hT : P+E ≤ t+s)
    (hAD : A+C < D) (hC : 0 ≤ C) (hD : 0 ≤ D) :
    P*A+E*D+C < t*A+s*D := by
  have h1 : 0 ≤ (P-t-1)*(D-A) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (s-E-(P-t))*D := Rat.mul_nonneg (by grind) hD
  have h3 : t*A+s*D-(P*A+E*D+C) = (D-A-C)+(P-t-1)*(D-A)+(s-E-(P-t))*D := by grind
  grind

def strictConvex (J : Nat → Rat) : Prop :=
  ∀ a b : Nat, a < b → J (a+1)-J a < J (b+1)-J b

theorem transfer_le (J : Nat → Rat) (hc : strictConvex J)
    (a b d : Nat) (hab : a ≤ b) (hd : d ≤ a) :
    J a+J b ≤ J (a-d)+J (b+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hda : d ≤ a := by omega
    have hprev := ih hda
    have hindex : a-(d+1) < b+d := by omega
    have hstep := hc (a-(d+1)) (b+d) hindex
    have heq : a-(d+1)+1 = a-d := by omega
    have heq2 : b+d+1=b+(d+1) := by omega
    rw [heq,heq2] at hstep
    grind

theorem transfer_strict (J : Nat → Rat) (hc : strictConvex J)
    (a b d : Nat) (hab : a ≤ b) (hd : d ≤ a) (hp : 0 < d) :
    J a+J b < J (a-d)+J (b+d) := by
  cases d with
  | zero => omega
  | succ d =>
    have hda : d ≤ a := by omega
    have hprev := transfer_le J hc a b d hab hda
    have hindex : a-(d+1) < b+d := by omega
    have hstep := hc (a-(d+1)) (b+d) hindex
    have heq : a-(d+1)+1 = a-d := by omega
    have heq2 : b+d+1=b+(d+1) := by omega
    rw [heq,heq2] at hstep
    grind

theorem majorization (J : Nat → Rat) (hc : strictConvex J)
    (hm : ∀ a b : Nat, a ≤ b → J a ≤ J b)
    (P E t s : Nat) (hst : s ≤ t) (hpt : t < P)
    (hs : 0 < s) (hT : t+s < P+E) : J t+J s < J P+J E := by
  by_cases h : t+s ≤ P
  · have htr := transfer_strict J hc s t s hst (by omega) hs
    have hsub : s-s=0 := by omega
    rw [hsub] at htr
    have h1 := hm (t+s) P h
    have h2 := hm 0 E (by omega)
    grind
  · have hd : P-t ≤ s := by omega
    have hp : 0 < P-t := by omega
    have htr := transfer_strict J hc s t (P-t) hst hd hp
    have hsum : t+(P-t)=P := by omega
    rw [hsum] at htr
    have h2 := hm (s-(P-t)) E (by omega)
    grind

theorem midpoint_to_second_diff (Jm Jm1 Jm2 e : Rat)
    (hrec : Jm2=Jm+2*e) (hmid : Jm1<Jm2-e) :
    Jm1-Jm < Jm2-Jm1 := by grind

#print axioms exchange
#print axioms transfer_le
#print axioms transfer_strict
#print axioms majorization
#print axioms midpoint_to_second_diff
end StarMinimization97
