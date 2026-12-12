import Lean

theorem density (q H alpha beta a k : Int)
    (hq : q >= 3*H+2) (ha : alpha <= 2*a) (hb : beta <= 2*k)
    (hbudget : a+k <= 2*H)
    (hover : alpha+beta >= q -> a+k <= H+alpha+beta-q+1) :
    alpha+beta < q := by omega

theorem onePool (m q H alpha beta a k b d : Int)
    (ha : alpha <= 2*a) (hb : beta <= 2*k) (hholes : a+k <= H)
    (ha0 : a >= 0) (hk0 : k >= 0)
    (hpool : b <= m-2*q+beta+a) (hd : d = q-H) :
    b <= m-2*d := by omega

theorem crossPool (m q H alpha beta a k b d : Int)
    (ha : alpha <= 2*a) (hb : beta <= 2*k) (hholes : a+k <= H)
    (ha0 : a >= 0) (hk0 : k >= 0)
    (hpool : b <= m-3*q+alpha+beta+k+1) (hd : d = q-H) :
    b <= m-3*d+1 := by omega

theorem samePool (m q H alpha beta a k b d : Int)
    (ha : alpha <= 2*a) (hb : beta <= 2*k) (hholes : a+k <= H)
    (hd : d = q-H) (hd1 : d >= 1)
    (hpool : b <= m-2*d-(2*q-alpha-beta-2)) :
    b <= m-3*d+1 := by omega

theorem injectiveWidth (p q alpha beta : Int)
    (hq : q >= 1) (hsep : alpha+beta < q) :
    (p+alpha)-(2*q-beta) < p := by omega

#print axioms density
#print axioms onePool
#print axioms crossPool
#print axioms samePool
#print axioms injectiveWidth
