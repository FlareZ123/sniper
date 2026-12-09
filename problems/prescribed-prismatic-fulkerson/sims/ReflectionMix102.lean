import Std

namespace ReflectionMix102

-- Aggregate edge-sum inequalities for an alternating two-layer walk.
theorem evenShift (h r b : Int) (hh : 1 <= h)
    (hr : 0 <= r ∧ r <= 2*h) (hb : 8*h <= b ∧ b <= 10*h) :
    6*h <= b-r ∧ b-r <= 10*h := by omega

theorem evenPort (h r b x y p : Int) (hh : 1 <= h)
    (hr : 0 <= r ∧ r <= 2*h) (hb : 8*h <= b ∧ b <= 10*h)
    (hx : 0 <= x ∧ x <= 5) (hy : 0 <= y ∧ y <= 5) (hp : 10*h+5 < p) :
    0 < b-r-(y-x) ∧ b-r-(y-x) < p := by omega

theorem oddRed (h r b x y p : Int) (hh : 1 <= h)
    (hr : 0 <= r ∧ r <= 2*(h+1)) (hb : 8*h <= b ∧ b <= 10*h)
    (hx : 0 <= x ∧ x <= 5) (hy : 0 <= y ∧ y <= 5) (hp : 10*h+10 < p) :
    0 < x+y-(r-b) ∧ x+y-(r-b) < p := by omega

theorem oddBlue (h r b x y p : Int) (hh : 1 <= h)
    (hr : 0 <= r ∧ r <= 2*h) (hb : 8*(h+1) <= b ∧ b <= 10*(h+1))
    (hx : 0 <= x ∧ x <= 5) (hy : 0 <= y ∧ y <= 5) (hp : 10*h+10 < p) :
    0 < b-r-(x+y) ∧ b-r-(x+y) < p := by omega

theorem oneEdge (x y : Int) (hx : 0 <= x ∧ x <= 1) (hy : 4 <= y ∧ y <= 5) :
    4 <= x+y ∧ x+y <= 6 := by omega

theorem groupDensity (t a b c : Nat) (ht : 3 <= t ∧ t <= 5)
    (hs : 64*t+4 <= a+b+c) : 21*t <= a ∨ 21*t <= b ∨ 21*t <= c := by omega

theorem survivesCorrections (k removed : Nat) (hk : 21 <= k) (hr : removed <= 20) :
    1 <= k-removed := by omega

theorem shortRoundedSide (H a b c d e : Nat) (ha : a < H) (hb : b < H)
    (hc : c < H) (hd : d < H) (he : e <= 1) : a+b+c+d+e <= 4*H+3 := by omega

theorem intervalHole (s a b : Nat) (ha : 2*a >= s+1) (hb : 2*b >= s+1) :
    s < a+b := by omega

#print axioms evenShift
#print axioms evenPort
#print axioms oddRed
#print axioms oddBlue
#print axioms oneEdge
#print axioms groupDensity
#print axioms survivesCorrections
#print axioms shortRoundedSide
#print axioms intervalHole
end ReflectionMix102
