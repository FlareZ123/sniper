import Std

set_option autoImplicit false

namespace SlackEquality147

-- Graph assertions establishing these scalar premises are analytic.
theorem privatePortBudget (g t r s q p delta : Int)
    (hg : g <= t + delta) (he : g = r + 2*t - p + s + q) :
    t + r + s + q <= p + delta := by omega

theorem peelEquality (b r h s f e : Int)
    (hr : 0 <= r) (hs : 1 <= s) (hh : h = b - 1)
    (hf : f = 2*b - 2 + 2*r - s) (he : e = b + 2*r - 2)
    (hpay : f = e + r + h) : r = 0 ∧ s = 1 := by omega

theorem chargeFreePiece (t r s q p delta g : Int)
    (ht : 1 <= t) (hn : 0 <= r ∧ 0 <= s ∧ 0 <= q)
    (hp : p = 0) (hd : delta <= 1)
    (hbudget : t+r+s+q <= p+delta)
    (he : g = r+2*t-p+s+q) :
    t = 1 ∧ r = 0 ∧ s = 0 ∧ q = 0 ∧ g = 2 := by omega

theorem onePieceNoBB (t r s q p : Int)
    (ht : 1 <= t) (hn : 0 <= r ∧ 0 <= s ∧ 0 <= q)
    (hp : p <= 2) (hb : t+r+s+q <= p) : s <= 1 := by omega

theorem onePieceSlackOne (t r q p w g : Int)
    (ht : 1 <= t) (hn : 0 <= r ∧ 0 <= q) (hp : p <= 2)
    (hb : t+r+1+q <= p) (hw : w = 2*t-p)
    (hg : g = r+w+1+q) :
    t = 1 ∧ r = 0 ∧ q = 0 ∧ p = 2 ∧ w = 0 ∧ g = 1 := by omega

theorem twoPieceSlackOne (t r s q p w g : Int)
    (ht : 1 <= t) (hn : 0 <= r ∧ 1 <= s ∧ 0 <= q)
    (hp : p = 1) (hb : t+r+s+q <= p+1)
    (hw : w = 2*t-p) (hg : g = r+w+s+q) :
    t = 1 ∧ r = 0 ∧ s = 1 ∧ q = 0 ∧ w = 1 ∧ g = 2 := by omega

theorem connectedSlackOne (r w q : Int)
    (hn : 0 <= r ∧ 0 <= w ∧ 0 <= q)
    (he : 1 = r+w+1+q) : r = 0 ∧ w = 0 ∧ q = 0 := by omega

theorem tightOneCharge (t r w q g : Int)
    (ht : 1 <= t) (hn : 0 <= r ∧ 0 <= q)
    (hw : w = 2*t-1) (hg : g = r+w+q) (hcap : g <= 2) :
    t = 1 ∧ w = 1 ∧ r+q <= 1 := by omega

theorem pendantTripleEquality (r w q g : Int)
    (hn : 0 <= w ∧ 0 <= q) (hr : r = 1)
    (hg : g = r+w+1+q) (hcap : g <= 2) :
    g = 2 ∧ w = 0 ∧ q = 0 := by omega

theorem slackOneResidual (s : Int) (hnot : ¬ s <= 1) : 2 <= s := by omega

end SlackEquality147

#print axioms SlackEquality147.privatePortBudget
#print axioms SlackEquality147.peelEquality
#print axioms SlackEquality147.chargeFreePiece
#print axioms SlackEquality147.onePieceNoBB
#print axioms SlackEquality147.onePieceSlackOne
#print axioms SlackEquality147.twoPieceSlackOne
#print axioms SlackEquality147.connectedSlackOne
#print axioms SlackEquality147.tightOneCharge
#print axioms SlackEquality147.pendantTripleEquality
#print axioms SlackEquality147.slackOneResidual
