import Std

set_option autoImplicit false

namespace GlobalPort147

-- Graph assertions establishing these scalar premises are analytic.
theorem globalPortIdentity
    (rho r k mu n m b t w p em q g ej f s d : Int)
    (hrho : rho = r+k+mu-n-m+1)
    (ht : t = k-b) (hw : w = 2*t-p)
    (hq : q = t+mu-m+g)
    (hej : ej = b+2*r-2*n+w)
    (hf : f = 2*b-2*n+2*r-s)
    (hd : d = rho+ej+em-f-1) :
    d = r+s+t-n+(t+em-g)+q-p := by omega

theorem resourceDeficit (g multi groups t em : Int)
    (hg : g <= multi+groups) (ht : multi <= t) (hm : groups <= em) :
    0 <= t+em-g := by omega

theorem resourceEquality (g multi groups t em : Int)
    (hg : g <= multi+groups) (ht : multi <= t) (hm : groups <= em)
    (he : g = t+em) : multi = t ∧ groups = em ∧ g = multi+groups := by omega

theorem noBBDeficit (d a delta q p : Int)
    (hn : 0 <= a ∧ 0 <= delta ∧ 0 <= q) (hp : p <= 2)
    (hd : d = a+delta+q-p) (hneg : d < 0) :
    a+delta+q <= 1 ∧ 1 <= p := by omega

theorem largeSlackPiece (r t s a other delta q p d : Int)
    (hn : 0 <= r ∧ 0 <= t ∧ 0 <= other ∧ 0 <= delta ∧ 0 <= q)
    (hs : 2 <= s) (ha : a = r+t+s-1) (hp : p <= 2)
    (hd : d = a+other+delta+q-p) (hneg : d < 0) :
    r = 0 ∧ t = 0 ∧ s = 2 ∧ a = 1 ∧ other = 0 ∧ delta = 0 ∧ q = 0 ∧ p = 2 ∧ d = -1 := by omega

theorem otherMultiPiece (r t s : Int)
    (hn : 0 <= r ∧ 1 <= t ∧ 0 <= s) (ha : r+t+s = 1) :
    r = 0 ∧ t = 1 ∧ s = 0 := by omega

theorem farFreeZeroSlack (b r s f : Int)
    (hb : 1 <= b) (hr : 0 <= r) (hs : s = 2*b-2+2*r-f)
    (hf : f = 0) (hz : s = 0) : b = 1 ∧ r = 0 := by omega

theorem noTwoCharges (p a delta q : Int)
    (hp : p <= 1) (ha : 1 <= a) (hn : 0 <= delta ∧ 0 <= q) :
    0 <= a+delta+q-p := by omega

end GlobalPort147

#print axioms GlobalPort147.globalPortIdentity
#print axioms GlobalPort147.resourceDeficit
#print axioms GlobalPort147.resourceEquality
#print axioms GlobalPort147.noBBDeficit
#print axioms GlobalPort147.largeSlackPiece
#print axioms GlobalPort147.otherMultiPiece
#print axioms GlobalPort147.farFreeZeroSlack
#print axioms GlobalPort147.noTwoCharges
