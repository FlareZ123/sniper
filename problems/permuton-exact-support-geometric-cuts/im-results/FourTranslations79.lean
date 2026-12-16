import Std

namespace FourTranslations79

-- Integer linear-arithmetic certificate for the interval geometry; the
-- manuscript supplies the real, measure-theoretic and ergodic arguments.
def A (a b c x : Int) : Int :=
  if x < a then x+b+c else if x < a+b then x-a else x

def B (a b c d x : Int) : Int :=
  if x < c then x else if x < c+a then x-d else x-a

theorem parameter_order (p q r a b c d th : Int)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r)
    (hd : d = p+q+r) (ha : a = 3*p+2*q+3*r)
    (ht : th = p+q+2*r) (hc : 2*c = 3*a+th) (hb : b = c-d) :
    0 < 2*d ∧ 2*d < a ∧ a < b ∧ b < c ∧ c < a+b ∧
    a+b < b+c ∧ b+c < a+b+c ∧ 0 < th ∧ th < a := by omega

theorem row_geometry (a b c d x : Int)
    (hd : 0 < d) (ha : 2*d < a) (hab : a < b)
    (hc : c = b+d) (hx : 0 ≤ x) (hL : x < a+b+c) :
    0 ≤ A a b c x ∧ A a b c x < a+b+c ∧
    0 ≤ B a b c d x ∧ B a b c d x < a+b+c ∧ A a b c x ≠ B a b c d x := by
  unfold A B
  repeat' first | split | omega

-- The two incoming row coordinates and their source sheets in each target interval.
def incoming (a b c d y : Int) : (Int × Bool) × (Int × Bool) :=
  if y < b then ((y+a,true),(y,false))
  else if y < c then ((y,false),(y+d,false))
  else if y < a+b then ((y+d,false),(y+a,false))
  else if y < b+c then ((y,true),(y+a,false))
  else ((y-b-c,true),(y,true))

def value (a b c d : Int) (z : Int × Bool) : Int :=
  if z.2 then A a b c z.1 else B a b c d z.1

theorem incoming_geometry (a b c d y : Int)
    (hd : 0 < d) (ha : 2*d < a) (hab : a < b)
    (hc : c = b+d) (hy : 0 ≤ y) (hL : y < a+b+c) :
    let i := incoming a b c d y
    0 ≤ i.1.1 ∧ i.1.1 < a+b+c ∧
    0 ≤ i.2.1 ∧ i.2.1 < a+b+c ∧ i.1.1 ≠ i.2.1 ∧
    value a b c d i.1 = y ∧ value a b c d i.2 = y := by
  dsimp only
  by_cases h1 : y < b
  · simp [incoming,h1,value,A,B]
    repeat' first | split | omega
  by_cases h2 : y < c
  · simp [incoming,h1,h2,value,A,B]
    repeat' first | split | omega
  by_cases h3 : y < a+b
  · simp [incoming,h1,h2,h3,value,A,B]
    repeat' first | split | omega
  by_cases h4 : y < b+c
  · simp [incoming,h1,h2,h3,h4,value,A,B]
    repeat' first | split | omega
  · simp [incoming,h1,h2,h3,h4,value,A,B]
    repeat' first | split | omega

-- A rotation by Y+Z on a circle of circumference X+2Y+Z.
def T (X Y Z t : Int) : Int :=
  if t+Y+Z < X+2*Y+Z then t+Y+Z else t-X-Y

def S (X Y Z t : Int) : Int :=
  if t < X then t+Y+Z else if t < X+Y then t+Z-X else t-X-Y

theorem gap_returns (X Y Z t : Int)
    (hx : 0 < X) (hy : 0 < Y) (hz : 0 < Z)
    (h1 : X+Y+Z ≤ t) (h2 : t < X+2*Y+Z) :
    Z ≤ T X Y Z t ∧ T X Y Z t < Y+Z := by
  unfold T
  split <;> omega

theorem induced_return (X Y Z t : Int)
    (hx : 0 < X) (hy : 0 < Y) (hz : 0 < Z)
    (h1 : 0 ≤ t) (h2 : t < X+Y+Z) :
    S X Y Z t = (if T X Y Z t < X+Y+Z then T X Y Z t else T X Y Z (T X Y Z t)) ∧
    0 ≤ S X Y Z t ∧ S X Y Z t < X+Y+Z := by
  unfold T S
  repeat' first | split | omega

theorem pair_p (p q r t : Int)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (ht : 0 ≤ t) (ht' : t < p) :
    S (p+q) (p+r) (q+r) t = t+p+q+2*r ∧
    S (p+q) (p+r) (q+r) (t+p+q+r) = t+q+2*r := by
  unfold S
  repeat' first | split | omega

theorem pair_q (p q r t : Int)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (ht : p ≤ t) (ht' : t < p+q) :
    S (p+q) (p+r) (q+r) t = t+p+q+2*r ∧
    S (p+q) (p+r) (q+r) (t+p+q+r) = t-p := by
  unfold S
  repeat' first | split | omega

theorem pair_r (p q r t : Int)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (ht : p+q ≤ t) (ht' : t < p+q+r) :
    S (p+q) (p+r) (q+r) t = t+r-p ∧
    S (p+q) (p+r) (q+r) (t+p+q+r) = t-p := by
  unfold S
  repeat' first | split | omega

theorem span_identities (p q r a b c d th : Int)
    (hd : d = p+q+r) (ha : a = 3*p+2*q+3*r)
    (ht : th = p+q+2*r) (hc : 2*c = 3*a+th) (hb : b = c-d) :
    b+c = 3*a+r ∧ q = 3*d-a ∧ p = d-q-r := by omega

#print axioms parameter_order
#print axioms row_geometry
#print axioms incoming_geometry
#print axioms gap_returns
#print axioms induced_return
#print axioms pair_p
#print axioms pair_q
#print axioms pair_r
#print axioms span_identities
end FourTranslations79
