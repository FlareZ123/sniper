import Std

namespace OneHoleThird58

theorem trimmedPositiveCommon (r d x y : Int)
    (hx : x < r-d) (hy : y < r-d) (hd : d < r)
    (hx0 : 0 <= 2*x+d) (hy0 : 0 <= 2*y+d) (hd0 : 0 <= d) :
    r+2 <= 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem trimmedNegativeCommon (r d x y : Int)
    (hx : -r < x) (hy : -r < y) (hd : d < r)
    (hx0 : 2*x+d <= 0) (hy0 : 2*y+d <= 0) (hd0 : 0 <= d) :
    r+2 <= 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem strictPrefixLengths (r d RA RB LA LB : Int)
    (hd : d <= r) (ha : RA <= 2*r-d) (hb : RB <= 2*r-d)
    (hP : RA+RB <= 2*r)
    (hLA : LA = max 0 (min (2*r-d) (2*r-RB)-RA+2))
    (hLB : LB = max 0 (min (2*r-d) (2*r-RA)-RB+2)) :
    2*r+4-RA-RB <= LA+LB := by omega

theorem strictBudget (r t u P N Lp Ln : Int)
    (_hu : 1 <= u) (hr : 2*t+u <= r)
    (hp : r+2-P <= Lp) (hn : max 0 (r+1-N) <= Ln)
    (h : P+N-2+Lp+Ln-2*u <= 4*t) : False := by omega

theorem noRawPairBudget (r t u P N : Int)
    (hu : 1 <= u) (hr : 2*t+u <= r)
    (hp : r+1 <= P) (hn : r+1 <= N)
    (h : P+N-2 <= 4*t) : False := by omega

theorem twoCandidates (r t valid invalid : Int) (hr : r=2*t+1)
    (hv : valid <= 2) (hi : invalid <= 2*t) (h : valid+invalid=r+1) :
    valid=2 ∧ invalid=2*t := by omega

theorem extremePositiveRaw (r d y : Int) (hy : -r <= y ∧ y <= r-d)
    (hd : 0 <= d) (hdr : d <= r) :
    (-r <= (r-d)+y+d ∧ (r-d)+y+d <= r) ↔ y <= 0 := by omega

theorem extremeNegativeRaw (r d x : Int) (hx : -r <= x ∧ x <= r-d)
    (_hd : 0 <= d) (_hdr : d <= r) :
    (-r <= x-r+d ∧ x-r+d <= r) ↔ -d <= x := by omega

theorem blockedOrder (r d xp yb ye h : Int) (hx : xp < r-d)
    (hb : h= -r-yb) (he : h= -xp-ye-d) : yb < ye := by omega

theorem zeroHole (r yb h : Int) (hy : yb = -r) (hh : h= -r-yb) : h=0 := by omega

theorem twoTailBridges (r d xp ye : Int) (hd : 1 <= d)
    (hxp : xp < r-d) (hx0 : 0 <= 2*xp+d) (hye : ye= -xp-d) :
    -r <= (-d-1)+ye+d ∧ (-d-1)+ye+d <= r ∧ (-d-1)+ye+d ≠ 0 ∧
    -r <= xp+1+d ∧ xp+1+d <= r ∧ xp+1+d ≠ 0 := by omega

theorem shortTailOnly (r t d : Int) (hr : r=2*t+1) (ht : 2 <= t)
    (hd : d <= t+1) (hl : r-d=2) : t=2 ∧ r=5 ∧ d=3 := by omega

theorem shortTailHoles (h : Int) (hh : -3 <= h ∧ h <= 2)
    (hshift : -3 <= h-3 ∧ h-3 <= 2) (hne : h≠2) : h=0 ∨ h=1 := by omega

theorem shortTailBridge (x : Int) (hx : x=-5 ∨ x=-4) :
    -5 <= x-2+3 ∧ x-2+3 <= 5 ∧ x-2+3 ≠ 0 := by omega

#print axioms trimmedPositiveCommon
#print axioms trimmedNegativeCommon
#print axioms strictPrefixLengths
#print axioms strictBudget
#print axioms noRawPairBudget
#print axioms twoCandidates
#print axioms extremePositiveRaw
#print axioms extremeNegativeRaw
#print axioms blockedOrder
#print axioms zeroHole
#print axioms twoTailBridges
#print axioms shortTailOnly
#print axioms shortTailHoles
#print axioms shortTailBridge

end OneHoleThird58
