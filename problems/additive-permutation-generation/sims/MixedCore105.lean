import Lean

namespace MixedCore105

-- A second exterior jump would force both exterior lengths into the
-- range where all core increments are zero.
theorem twoExteriorShort (t c D d g1 g2 : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hD : D=2*c-2)
    (hd : d>=c+1) (hg1 : g1>=d) (hg2 : g2>=d)
    (hbudget : D+(g1-1)+(g2-1)<=t) : g1<=D ∧ g2<=D := by omega

theorem twoExteriorImpossible (t c D d g1 g2 r p1 p2 : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hD : D=2*c-2)
    (hd : d>=c+1) (hg2 : g2>=d)
    (horder : p2>=p1+g2) (hp2 : p2<=r)
    (hpath : r-p1+1<=g1-c)
    (hbudget : D+(g1-1)+(g2-1)<=t) : False := by omega

theorem commonWindowFull (t c s q d x p : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hs : s=t+2*c) (hq : q=t-c)
    (hd : 2*d<=t+2) (hp : p>=s+1) (hx : x=p-d) : x>q := by omega

theorem positiveCoreUnusable (t c r s D e d p p0 : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hr : r=2*t+c) (hs : s=t+2*c)
    (hD : D=2*c-2) (he : e<=t-D+1) (hd : 2*d<=t+2)
    (hp0 : p0>=s+1) (hp : p>=s+1-(e-D)) : p>r-p0+d := by omega

theorem sameSignSavingMixed (t c r s D d e k1 k2 p p' : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hD : D=2*c-2)
    (hc : 9*c>2*t+9) (hd : d>=c+1) (he : e<=t-D+1)
    (hk1 : k1<=(e-D)+(e-d+1)) (hk2 : k2<=2*(e-D))
    (hp : p>=s+1-k1) (hp' : p'>=s+1-k2) :
    p+p'-r-1>0 ∧ p>3*t-r+k2 := by omega

theorem oppositeSavingWithNeighbors (t c r d e hD hE v ED EE a m : Int)
    (hr : r=2*t+c) (hd : 1<=d) (he : d<=e)
    (hhD : 2*hD<=d ∧ d<=2*hD+1) (hhE : 2*hE<=e ∧ e<=2*hE+1)
    (hv : e-d<=2*v ∧ 2*v<=e-d+1)
    (hED : ED=max 0 (min (d-1) (a+hE)))
    (hEE : EE=max 0 (min (e-1) (-a+hD)))
    (hcover : 2*r-hD-hE-(2*t-ED-EE+m)<=2*t+v) :
    e>=2*c+d-1-m := by omega

theorem longOverlapShortMin (t c D d e g bad : Int)
    (hD : D=2*c-2) (hc : 9*c>2*t+9) (he : e<=t-D+1)
    (hd : d<=D) (hg : g>D)
    (hupper : bad<=e-D+d-c) (hlower : bad>=2*c+g-e) : False := by omega

theorem longOverlapLongMin (t c D d e g bad : Int)
    (ht : t>=1) (hD : D=2*c-2) (hc : 9*c>2*t+9) (he : e<=t-d+2)
    (hd : d>D) (hg : g>=d)
    (hupper : bad<=2*(e-d+1)) (hlower : bad>=2*c+g-e) : False := by omega

theorem shortExteriorContradiction (t c D d e g m : Int)
    (ht : t>=1) (hD : D=2*c-2) (hc : 9*c>2*t+9)
    (hg : g>=d) (hm : m<=d-c) (he : e>=2*c+g-1-m) :
    D+(e-1)>t := by omega

theorem overlapCount (t c r e g good bad : Int)
    (hr : r=2*t+c) (hgood : good<=2*t-g+1)
    (hvalid : good+bad>=2*r+1-e-2*t) : bad>=2*c+g-e := by omega

end MixedCore105

#print axioms MixedCore105.twoExteriorShort
#print axioms MixedCore105.twoExteriorImpossible
#print axioms MixedCore105.commonWindowFull
#print axioms MixedCore105.positiveCoreUnusable
#print axioms MixedCore105.sameSignSavingMixed
#print axioms MixedCore105.oppositeSavingWithNeighbors
#print axioms MixedCore105.longOverlapShortMin
#print axioms MixedCore105.longOverlapLongMin
#print axioms MixedCore105.shortExteriorContradiction
#print axioms MixedCore105.overlapCount
