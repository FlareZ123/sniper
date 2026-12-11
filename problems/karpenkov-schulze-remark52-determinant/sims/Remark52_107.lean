import Std

namespace Remark52

structure V where
  x : Rat
  y : Rat

def sub (p q : V) : V := ⟨p.x - q.x, p.y - q.y⟩
def cross (p q : V) : Rat := p.x*q.y - p.y*q.x
def br (p q r : V) : Rat := cross (sub q p) (sub r p)

theorem br_swap (p q r : V) : br p q r = - br q p r := by
  cases p; cases q; cases r
  simp [br, cross, sub]
  grind

theorem br_cycle (p q r : V) : br p q r = br q r p := by
  cases p; cases q; cases r
  simp [br, cross, sub]
  grind

-- The literal local force equations at a degree-three vertex, projected
-- against its third incident direction.
theorem projected_balance (p q r w : V) (a b c : Rat)
    (hx : a*(q.x-p.x)+b*(r.x-p.x)+c*(w.x-p.x)=0)
    (hy : a*(q.y-p.y)+b*(r.y-p.y)+c*(w.y-p.y)=0) :
    a*br p q w + b*br p r w = 0 := by
  have h : (w.y-p.y)*(a*(q.x-p.x)+b*(r.x-p.x)+c*(w.x-p.x)) -
      (w.x-p.x)*(a*(q.y-p.y)+b*(r.y-p.y)+c*(w.y-p.y)) = 0 := by rw [hx,hy]; grind
  simp [br, cross, sub]
  grind

-- At the two hubs the net wrench forces the residual to be along the
-- line of centers. This identity does not divide by the vertical gap.
theorem hub_residual (dx dy jx jy fx fy : Rat)
    (h : dx*fy-dy*fx=0) :
    (dx*jy-dy*jx)*fy = dy*(fx*jy-fy*jx) := by
  have hh : (dx*fy-dy*fx)*jy = 0 := by rw [h]; grind
  grind

-- Transfer along the path 3--7--4, with source bracket signs.
theorem left_transport (t s37 s47 s14 a b c d e f : Rat)
    (h3 : s37*a=t*b) (h7 : s47*c=s37*d) (h4 : s14*e=s47*f) :
    s14*(a*c*e)=t*(b*d*f) := by
  calc
    s14*(a*c*e) = (a*c)*(s14*e) := by grind
    _ = (a*c)*(s47*f) := by rw [h4]
    _ = a*f*(s47*c) := by grind
    _ = a*f*(s37*d) := by rw [h7]
    _ = d*f*(s37*a) := by grind
    _ = d*f*(t*b) := by rw [h3]
    _ = t*(b*d*f) := by grind

-- Transfer along 3--7--8--6.
theorem right_transport (t s37 s78 s68 s16 a b c d e f g h : Rat)
    (h3 : s37*a=t*b) (h7 : s78*c=s37*d)
    (h8 : s68*e=s78*f) (h6 : s16*g=s68*h) :
    s16*(a*c*e*g)=t*(b*d*f*h) := by
  calc
    s16*(a*c*e*g) = (a*c*e)*(s16*g) := by grind
    _ = (a*c*e)*(s68*h) := by rw [h6]
    _ = a*c*h*(s68*e) := by grind
    _ = a*c*h*(s78*f) := by rw [h8]
    _ = a*h*f*(s78*c) := by grind
    _ = a*h*f*(s37*d) := by rw [h7]
    _ = d*h*f*(s37*a) := by grind
    _ = d*h*f*(t*b) := by rw [h3]
    _ = t*(b*d*f*h) := by grind

-- The two projected stress transfers give the exact source identity
-- after clearing all incident bracket denominators. No cancellation of
-- the pure condition, or of the pinned-coordinate gap, is used.
theorem cleared_ratio_sum (s14 s16 dL nL dR nR b14 b16 c : Rat)
    (hL : s14*dL=nL) (hR : s16*dR=nR) :
    (s14*b14+s16*b16-c)*(c*dL)*(c*dR) =
      c*((b14*nL)*(c*dR)+(b16*nR)*(c*dL)-(c*dL)*(c*dR)) := by
  calc
    (s14*b14+s16*b16-c)*(c*dL)*(c*dR) =
        c*((b14*(s14*dL))*(c*dR)+(b16*(s16*dR))*(c*dL)-(c*dL)*(c*dR)) := by grind
    _ = c*((b14*nL)*(c*dR)+(b16*nR)*(c*dL)-(c*dL)*(c*dR)) := by rw [hL,hR]

-- Combine exact source pivots: [327]=[732], [748]=[874],
-- [412]=-[142], [856]=[685], [512]=[125], [612]=-[162].
theorem pivot_product (a b c d e f g : Rat) :
    a*b*(-c)*d*e*(-f)*g = e*(c*f*d*b*a*g) := by grind

-- At a branch a prescribed nonzero parent mass and its two nonzero
-- child masses give a legal phantom variable and its complement.
theorem split_fraction (p l r : Rat) (hp : p ≠ 0)
    (hl : l ≠ 0) (hr : r ≠ 0) (hs : l+r=p) :
    l/p ≠ 0 ∧ l/p ≠ 1 ∧ p*(l/p)=l ∧ p*(1-l/p)=r := by
  have hm : l/p*p=l := Rat.div_mul_cancel hp
  constructor
  · intro h; rw [h] at hm; grind
  constructor
  · intro h; rw [h] at hm; grind
  constructor
  · grind
  · grind

-- Literal source point labels and all path equations, rather than a
-- certificate for unrelated scalar placeholders.
def balanced (p q r w : V) (a b c : Rat) : Prop :=
  a*(q.x-p.x)+b*(r.x-p.x)+c*(w.x-p.x)=0 ∧
  a*(q.y-p.y)+b*(r.y-p.y)+c*(w.y-p.y)=0

def m1n (p1 p2 p3 p4 p5 p7 p8 : V) : Rat :=
  br p1 p4 p2 * br p4 p7 p8 * br p7 p3 p2 * br p3 p1 p5

def m1d (p1 p2 p3 p4 p5 p7 p8 : V) : Rat :=
  br p1 p4 p5 * br p4 p7 p2 * br p7 p3 p8 * br p3 p1 p2

def m2n (p1 p2 p3 p4 p5 p6 p7 p8 : V) : Rat :=
  br p1 p6 p2 * br p6 p8 p5 * br p8 p7 p4 * br p7 p3 p2 * br p3 p1 p5

def m2d (p1 p2 p3 p4 p5 p6 p7 p8 : V) : Rat :=
  br p1 p6 p5 * br p6 p8 p2 * br p8 p7 p5 * br p7 p3 p4 * br p3 p1 p2

theorem literal_source_clear (p1 p2 p3 p4 p5 p6 p7 p8 : V)
    (s14 s16 s23 s24 s26 s37 s47 s58 s68 s78 : Rat)
    (h3 : balanced p3 p1 p7 p2 1 s37 s23)
    (h4 : balanced p4 p7 p1 p2 s47 s14 s24)
    (h6 : balanced p6 p8 p1 p2 s68 s16 s26)
    (h7 : balanced p7 p3 p4 p8 s37 s47 s78)
    (h8 : balanced p8 p7 p6 p5 s78 s68 s58) :
    let n1 := m1n p1 p2 p3 p4 p5 p7 p8
    let d1 := m1d p1 p2 p3 p4 p5 p7 p8
    let n2 := m2n p1 p2 p3 p4 p5 p6 p7 p8
    let d2 := m2d p1 p2 p3 p4 p5 p6 p7 p8
    (br p1 p3 p5 + s14*br p1 p4 p5 + s16*br p1 p6 p5)*n1*n2 =
      br p3 p1 p5*(d1*n2+d2*n1-n1*n2) := by
  have h3p := projected_balance p3 p1 p7 p2 1 s37 s23 h3.1 h3.2
  rw [br_swap p3 p7 p2] at h3p
  have h3' : s37*br p7 p3 p2=br p3 p1 p2 := by grind
  have h7p := projected_balance p7 p3 p4 p8 s37 s47 s78 h7.1 h7.2
  rw [br_swap p7 p4 p8] at h7p
  have h7' : s47*br p4 p7 p8=s37*br p7 p3 p8 := by grind
  have h4p := projected_balance p4 p7 p1 p2 s47 s14 s24 h4.1 h4.2
  rw [br_swap p4 p1 p2] at h4p
  have h4' : s14*br p1 p4 p2=s47*br p4 p7 p2 := by grind
  have h7q : balanced p7 p3 p8 p4 s37 s78 s47 := by
    constructor <;> (have hx := h7.1; have hy := h7.2; grind)
  have h7qp := projected_balance p7 p3 p8 p4 s37 s78 s47 h7q.1 h7q.2
  rw [br_swap p7 p8 p4] at h7qp
  have h7q' : s78*br p8 p7 p4=s37*br p7 p3 p4 := by grind
  have h8p := projected_balance p8 p7 p6 p5 s78 s68 s58 h8.1 h8.2
  rw [br_swap p8 p6 p5] at h8p
  have h8' : s68*br p6 p8 p5=s78*br p8 p7 p5 := by grind
  have h6p := projected_balance p6 p8 p1 p2 s68 s16 s26 h6.1 h6.2
  rw [br_swap p6 p1 p2] at h6p
  have h6' : s16*br p1 p6 p2=s68*br p6 p8 p2 := by grind
  have hL := left_transport 1 s37 s47 s14
      (br p7 p3 p2) (br p3 p1 p2) (br p4 p7 p8) (br p7 p3 p8)
      (br p1 p4 p2) (br p4 p7 p2) (by grind) h7' h4'
  have hR := right_transport 1 s37 s78 s68 s16
      (br p7 p3 p2) (br p3 p1 p2) (br p8 p7 p4) (br p7 p3 p4)
      (br p6 p8 p5) (br p8 p7 p5) (br p1 p6 p2) (br p6 p8 p2)
      (by grind) h7q' h8' h6'
  have hh := cleared_ratio_sum s14 s16
      (br p7 p3 p2 * br p4 p7 p8 * br p1 p4 p2)
      (br p3 p1 p2 * br p7 p3 p8 * br p4 p7 p2)
      (br p7 p3 p2 * br p8 p7 p4 * br p6 p8 p5 * br p1 p6 p2)
      (br p3 p1 p2 * br p7 p3 p4 * br p8 p7 p5 * br p6 p8 p2)
      (br p1 p4 p5) (br p1 p6 p5) (br p3 p1 p5) (by grind) (by grind)
  dsimp [m1n,m1d,m2n,m2d]
  rw [br_swap p1 p3 p5]
  grind

theorem literal_pivot_product (p1 p2 p3 p4 p5 p6 p7 p8 : V) :
    (br p3 p2 p7 * br p7 p4 p8 * br p4 p1 p2 * br p8 p5 p6 *
      br p5 p1 p2 * br p6 p1 p2) * br p3 p1 p5 =
    br p1 p2 p5 * (br p1 p4 p2 * br p1 p6 p2 * br p6 p8 p5 *
      br p8 p7 p4 * br p7 p3 p2 * br p3 p1 p5) := by
  rw [br_cycle p3 p2 p7, br_cycle p2 p7 p3, br_cycle p7 p4 p8, br_cycle p4 p8 p7,
      br_swap p4 p1 p2, br_cycle p8 p5 p6, br_cycle p5 p6 p8,
      br_cycle p5 p1 p2, br_swap p6 p1 p2]
  grind

#print axioms br_swap
#print axioms br_cycle
#print axioms projected_balance
#print axioms hub_residual
#print axioms left_transport
#print axioms right_transport
#print axioms cleared_ratio_sum
#print axioms pivot_product
#print axioms split_fraction
#print axioms literal_source_clear
#print axioms literal_pivot_product

end Remark52
