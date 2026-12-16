import Std.Tactic

-- All variables are integers; geometric hypotheses are proved in the manuscript.

theorem smallFiberProfile
    (t r s e0 e1 e2 x y z : Int)
    (ht : 13 ≤ t) (hsize : t = r+s) (hrs : s ≤ r)
    (hs : 2 ≤ s) (hsmall : s ≤ 4)
    (he0 : 0 ≤ e0) (he1 : 0 ≤ e1) (he2 : 0 ≤ e2)
    (he : e0+e1+e2 ≤ 2)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (_hz : 0 < z)
    (hpop : x+y+z = t)
    (hY : 2*y-3 ≤ 2*s-3+e2)
    (hZ : 2*z-3 ≤ t-1+e1)
    (hXZ : 0 < x → x+z-1 ≤ 2*s-3+e2) :
    s=4 ∧ t=13 ∧ r=9 ∧ e2=2 ∧ e0=0 ∧ e1=0 ∧ y=5 := by
  have hxp : 0 < x := by omega
  have hp := hXZ hxp
  omega

theorem samePhaseEquality
    (t h E e b z : Int)
    (ht : 13 ≤ t) (hh : 0 ≤ h ∧ h ≤ 1)
    (hE : 0 ≤ E ∧ E ≤ 2) (hhole : h=1 → E=0)
    (he : 0 ≤ e ∧ e ≤ E)
    (hpop : b+z=t) (hb : b ≤ h+4+E-e)
    (hz : 2*z ≤ t+2+h+e) :
    t ≤ 14 ∧ e ≤ 1 ∧ b=h+4+E-e := by
  omega

theorem twoPhaseEquality
    (t h E M : Int)
    (ht : 13 ≤ t) (hh : 0 ≤ h ∧ h ≤ 1)
    (hE : 0 ≤ E ∧ E ≤ 2) (hF : h=1 → E=0)
    (hM : 2*M ≤ 3*(t+h)-14)
    (hcap : 2*t ≤ M+12+E) :
    2*t = M+12+E ∧
      ((h=0 ∧ E=2 ∧ (t=13 ∨ t=14)) ∨ (h=1 ∧ E=0 ∧ t=13)) := by
  omega

theorem sideCharge
    (p q missing : Int)
    (hp : 0 ≤ p ∧ p ≤ 2) (hq : 0 ≤ q ∧ q ≤ 4)
    (hm : 0 ≤ missing)
    (hzero : p=0 → q≤2)
    (hone : p=1 → q=4 → 1≤missing) :
    q-missing ≤ 2+p := by
  omega

theorem rootPackingImpossible
    (r h E : Int)
    (hr : 7 ≤ r) (hh : 0 ≤ h ∧ h ≤ 1)
    (he : 0 ≤ E ∧ E ≤ 2) (_hF : h=1 → E=0)
    (hcap : 2*r-2 ≤ r+h+1+E) : False := by
  omega

#print axioms smallFiberProfile
#print axioms samePhaseEquality
#print axioms twoPhaseEquality
#print axioms sideCharge
#print axioms rootPackingImpossible
