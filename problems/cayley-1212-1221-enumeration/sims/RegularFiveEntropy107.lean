import Std.Tactic

-- Arithmetic side lemmas of the resource marking argument.
namespace RegularFiveEntropy107

theorem highBelowZero (k h z o excess : Int)
    (hc : k=h+z+o) (hm : k-1=o+h+excess) (he : h<=excess) :
    h+1<=z := by omega

theorem twoEndpoints (k z o t e : Int)
    (hc : k=z+o+t) (he : e=o+2*t) (hb : e<=k+3) :
    t<=z+3 := by omega

theorem markBound (p q h z t branch bad : Int)
    (hq : 1<=q) (hh : h+1<=q) (hz : z<=q+h)
    (ht : t<=z+3) (hb : branch<=q) (hd : bad<=4*h)
    (hp : p<=q+t+branch+bad) : p<=11*q := by omega

theorem slotBirth (Q Qchild pchild : Int)
    (hc : Qchild<=4*pchild) (hQ : Q<=Qchild) : Q<=4*pchild := by omega

theorem markedBirth (Q Qchildren pchildren : Int)
    (hc : Qchildren<=4*pchildren) (hQ : Q<=Qchildren+4) :
    Q<=4*(pchildren+1) := by omega

theorem lightSlotBudget (Q Qh Qextra p ph : Int)
    (hex : Qextra<=4*(p-ph+1)) (h : Q<=Qh+Qextra) :
    Q-Qh<=4*(p-ph+1) := by omega

theorem counts (N p q d g : Nat)
    (hd : d=N-p) (hg : g=p-q) (hqp : q<=p) (hpN : p<=N) :
    d+g=N-q := by omega

end RegularFiveEntropy107
#print axioms RegularFiveEntropy107.highBelowZero
#print axioms RegularFiveEntropy107.twoEndpoints
#print axioms RegularFiveEntropy107.markBound
#print axioms RegularFiveEntropy107.slotBirth
#print axioms RegularFiveEntropy107.markedBirth
#print axioms RegularFiveEntropy107.lightSlotBudget
#print axioms RegularFiveEntropy107.counts
