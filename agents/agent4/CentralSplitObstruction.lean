import Std

namespace Agent4CentralSplitObstruction

def InH16 (x y : Int) : Prop :=
  -16 <= x ∧ x <= 16 ∧ -16 <= y ∧ y <= 16 ∧
  -16 <= x + y ∧ x + y <= 16

def InP (a b x0 y0 x y : Int) : Prop :=
  x0 <= x ∧ x <= x0 + a ∧ y0 - b <= y ∧ y <= y0

def OnBoundary (x y : Int) : Prop :=
  x = -16 ∨ x = 16 ∨ y = -16 ∨ y = 16 ∨
  x + y = -16 ∨ x + y = 16

def PolyArea (a b : Nat) : Nat := 2 * a * b

theorem A_inside (x y : Int) (h : InP 8 6 (-16) 16 x y) :
    InH16 x y := by
  simp [InP, InH16] at *
  omega

theorem B_inside (x y : Int) (h : InP 4 12 (-8) 12 x y) :
    InH16 x y := by
  simp [InP, InH16] at *
  omega

theorem C_inside (x y : Int) (h : InP 24 2 (-8) 0 x y) :
    InH16 x y := by
  simp [InP, InH16] at *
  omega

theorem AB_intersection (x y : Int)
    (ha : InP 8 6 (-16) 16 x y)
    (hb : InP 4 12 (-8) 12 x y) :
    x = -8 ∧ 10 <= y ∧ y <= 12 := by
  simp [InP] at ha hb
  omega

theorem BC_intersection (x y : Int)
    (hb : InP 4 12 (-8) 12 x y)
    (hc : InP 24 2 (-8) 0 x y) :
    y = 0 ∧ -8 <= x ∧ x <= -4 := by
  simp [InP] at hb hc
  omega

theorem AC_disjoint (x y : Int)
    (ha : InP 8 6 (-16) 16 x y)
    (hc : InP 24 2 (-8) 0 x y) : False := by
  simp [InP] at ha hc
  omega

theorem A_boundary_contact (x y : Int)
    (ha : InP 8 6 (-16) 16 x y)
    (hb : OnBoundary x y) :
    x = -16 ∨ y = 16 := by
  simp [InP, OnBoundary] at ha hb
  omega

theorem B_is_interior (x y : Int)
    (hb : InP 4 12 (-8) 12 x y) :
    ¬ OnBoundary x y := by
  simp [InP, OnBoundary] at hb ⊢
  omega

theorem C_boundary_contact (x y : Int)
    (hc : InP 24 2 (-8) 0 x y)
    (hb : OnBoundary x y) :
    x = 16 := by
  simp [InP, OnBoundary] at hc hb
  omega

example : PolyArea 8 6 = 96 := by decide
example : PolyArea 4 12 = 96 := by decide
example : PolyArea 24 2 = 96 := by decide

end Agent4CentralSplitObstruction
