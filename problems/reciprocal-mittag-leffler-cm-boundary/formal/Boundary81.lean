import Std.Tactic

namespace Boundary81

def eval5 (c0 c1 c2 c3 c4 c5 v : Rat) : Rat :=
  c0 + c1*v + c2*v^2 + c3*v^3 + c4*v^4 + c5*v^5

def blend5 (b0 b1 b2 b3 b4 b5 v : Rat) : Rat :=
  b0*(1-v)^5 + 5*b1*v*(1-v)^4 + 10*b2*v^2*(1-v)^3 +
  10*b3*v^3*(1-v)^2 + 5*b4*v^4*(1-v) + b5*v^5

theorem bernsteinIdentity (c0 c1 c2 c3 c4 c5 v : Rat) :
    eval5 c0 c1 c2 c3 c4 c5 v =
    blend5 c0 (c0+c1/5) (c0+2*c1/5+c2/10)
      (c0+3*c1/5+3*c2/10+c3/10)
      (c0+4*c1/5+6*c2/10+4*c3/10+c4/5)
      (c0+c1+c2+c3+c4+c5) v := by
  unfold eval5 blend5
  grind

theorem weightsSum (v : Rat) :
    blend5 1 1 1 1 1 1 v = 1 := by
  unfold blend5
  grind

theorem blendNonneg (b0 b1 b2 b3 b4 b5 v : Rat)
    (hv0 : 0 ≤ v) (hv1 : v ≤ 1)
    (h0 : 0 ≤ b0) (h1 : 0 ≤ b1) (h2 : 0 ≤ b2)
    (h3 : 0 ≤ b3) (h4 : 0 ≤ b4) (h5 : 0 ≤ b5) :
    0 ≤ blend5 b0 b1 b2 b3 b4 b5 v := by
  have hw : 0 ≤ 1-v := by grind
  have t0 := Rat.mul_nonneg h0 (Rat.pow_nonneg (n := 5) hw)
  have t1 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 5) h1) hv0)
    (Rat.pow_nonneg (n := 4) hw)
  have t2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 10) h2)
    (Rat.pow_nonneg (n := 2) hv0)) (Rat.pow_nonneg (n := 3) hw)
  have t3 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 10) h3)
    (Rat.pow_nonneg (n := 3) hv0)) (Rat.pow_nonneg (n := 2) hw)
  have t4 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 5) h4)
    (Rat.pow_nonneg (n := 4) hv0)) hw
  have t5 := Rat.mul_nonneg h5 (Rat.pow_nonneg (n := 5) hv0)
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg
    (Rat.add_nonneg t0 t1) t2) t3) t4) t5

theorem blendLower (b0 b1 b2 b3 b4 b5 v m : Rat)
    (hv0 : 0 ≤ v) (hv1 : v ≤ 1)
    (h0 : m ≤ b0) (h1 : m ≤ b1) (h2 : m ≤ b2)
    (h3 : m ≤ b3) (h4 : m ≤ b4) (h5 : m ≤ b5) :
    m ≤ blend5 b0 b1 b2 b3 b4 b5 v := by
  have h := blendNonneg (b0-m) (b1-m) (b2-m) (b3-m) (b4-m) (b5-m) v hv0 hv1
    (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
  have he : blend5 (b0-m) (b1-m) (b2-m) (b3-m) (b4-m) (b5-m) v =
      blend5 b0 b1 b2 b3 b4 b5 v - m := by
    unfold blend5
    grind
  grind

structure Row where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  c3 : Rat
  c4 : Rat
  c5 : Rat

def rowOK (r : Row) : Bool :=
  decide (3000000 ≤ r.c0 ∧
    3000000 ≤ r.c0+r.c1/5 ∧
    3000000 ≤ r.c0+2*r.c1/5+r.c2/10 ∧
    3000000 ≤ r.c0+3*r.c1/5+3*r.c2/10+r.c3/10 ∧
    3000000 ≤ r.c0+4*r.c1/5+6*r.c2/10+4*r.c3/10+r.c4/5 ∧
    3000000 ≤ r.c0+r.c1+r.c2+r.c3+r.c4+r.c5)

theorem rowLower (r : Row) (h : rowOK r = true) (v : Rat)
    (hv0 : 0 ≤ v) (hv1 : v ≤ 1) :
    3000000 ≤ eval5 r.c0 r.c1 r.c2 r.c3 r.c4 r.c5 v := by
  unfold rowOK at h
  have hh := of_decide_eq_true h
  rcases hh with ⟨h0,h1,h2,h3,h4,h5⟩
  rw [bernsteinIdentity]
  exact blendLower _ _ _ _ _ _ _ _ hv0 hv1 h0 h1 h2 h3 h4 h5

theorem shiftedDistance (c L x y : Rat)
    (h : x*x+y*y < 2*(c+L)*x) :
    (c+L-x)^2+y^2 < (c+L)^2 := by grind

theorem strictRightPolePersists (x eta L c y : Rat)
    (h : y*y+(x-eta)^2 < 2*(c+L-eta)*(x-eta)) :
    (c+L-x)^2+y*y < (c+L-eta)^2 := by
  grind

#print axioms bernsteinIdentity
#print axioms weightsSum
#print axioms blendNonneg
#print axioms blendLower
#print axioms rowLower
#print axioms shiftedDistance
#print axioms strictRightPolePersists

end Boundary81
