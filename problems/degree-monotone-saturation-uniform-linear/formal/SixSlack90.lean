import Std
import Lean

set_option warningAsError true
namespace SixSlack90

-- All quantities integral; A and B count singleton and paired incidences.
theorem slack_identity (p C H D s eA K Hc A B beta c eF : Int)
    (hH : H=s+Hc) (hC : C=H+D)
    (hF : eF=eA+K+Hc-c+beta)
    (hdeg : A+B=3*H+D-2*eF)
    (hp : 2*p=2*H+4*D-A-2*B) :
    2*p-C=2*(D-s+eA+K-c+beta)-B := by omega

theorem residue_slack (p C ell nE n t : Int)
    (hC : C=2*(p-ell)) (hnE : nE=2*C-p) (hn : n=nE+6*t) (ht : t%2=0) :
    nE=3*p-4*ell ∧ n%12=(3*p-4*ell)%12 := by omega

-- The hypotheses here are the analytic classification of slack zero/one
-- and the minimum exceptional-core order, not a formal graph proof.
def Admissible (p nE ell : Int) : Prop :=
  0≤ell ∧ ell≠1 ∧ (ell=0 → p%3=0) ∧ nE=3*p-4*ell ∧ 5≤nE ∧ (nE=5 → p=15)

theorem exclude_r3_p5 (nE ell : Int) (h : Admissible 5 nE ell) (hr : nE%12=3) : False := by
  unfold Admissible at h
  omega

theorem exclude_r8_p4 (nE ell : Int) (h : Admissible 4 nE ell) (hr : nE%12=8) : False := by
  unfold Admissible at h
  omega

theorem exclude_r2_p6 (nE ell : Int) (h : Admissible 6 nE ell) (hr : nE%12=2) : False := by
  unfold Admissible at h
  omega

theorem exclude_r11_p5 (nE ell : Int) (h : Admissible 5 nE ell) (hr : nE%12=11) : False := by
  unfold Admissible at h
  omega

theorem exclude_r5_p7 (nE ell : Int) (h : Admissible 7 nE ell) (hr : nE%12=5) : False := by
  unfold Admissible at h
  omega

-- The catalogue weight bound: W is twice the sum of cubic-block weights.
theorem anomaly_excess (p D s eA K Aa Ac W : Int)
    (hp : 2*p=3*D-s+2*eA+W)
    (hK : K=3*s+D-2*eA-Aa)
    (hA : Aa≤Ac) (hW : 3*W≥K+Ac) : 5*D+2*eA≤3*p := by omega

#print axioms slack_identity
#print axioms residue_slack
#print axioms exclude_r3_p5
#print axioms exclude_r8_p4
#print axioms exclude_r2_p6
#print axioms exclude_r11_p5
#print axioms exclude_r5_p7
#print axioms anomaly_excess
end SixSlack90
