import Std.Tactic

namespace PaletteActiveCubic36

def sp (b : Bool) : Int := if b then 1 else -1
def signs : List Bool := [false,true]

def pairSum (a b : Bool) : Int := sp a + sp b

theorem odd_boundary_core (a b c d : Bool) (h : sp a*sp b*sp c*sp d = -1) :
  ∃ x y : Bool, pairSum a b + sp x + sp y = 0 ∧
    pairSum c d + sp x - sp y = 0 := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [sp,pairSum] <;> decide

theorem middle_one_core (k t : Bool) :
  let K := sp k; let T := sp t
  ((1+K)*T+(1-K)*T=2*T) ∧ ((1-K)*T+(1+K)*T=2*T) := by
  cases k <;> cases t <;> decide

theorem alignment (ex ey sx sy px py : Bool)
    (h : sp ex*sp ey*sp sx*sp sy*sp px*sp py = -1) :
    ((sp sx*sp ex=sp px) ∧ (sp sy*sp ey= -sp py)) ∨
    ((sp sx*sp ex= -sp px) ∧ (sp sy*sp ey=sp py)) := by
  cases ex <;> cases ey <;> cases sx <;> cases sy <;> cases px <;> cases py <;> simp_all [sp]

theorem odd_T_witness (sx sy rx ry ex ey : Bool)
    (h : sp sx*sp sy*sp rx*sp ry*sp ex*sp ey = 1) :
    let X := sp sx*sp ex; let Y := sp sy*sp ey
    let P := -sp rx; let Q := sp ry
    let a := X==P
    let R : Int := if a then 2 else -2
    let tx : Int := if a then 0 else 2*X
    let ty : Int := if a then 2*Y else 0
    let x := X+P+tx; let y := Y+Q+ty
    x=2*X ∧ y=2*Y ∧
    ((tx=0 ∧ (ty=2 ∨ ty= -2)) ∨ (ty=0 ∧ (tx=2 ∨ tx= -2))) ∧
    (R=2 ∨ R=x*0-2) ∧
    (R=2 ∨ x= -2*P) ∧ (R= -2 ∨ y= -2*Q) ∧
    (sp rx=1 → R= -x) ∧ (sp ry=1 → R= -y) := by
  cases sx <;> cases sy <;> cases rx <;> cases ry <;> cases ex <;> cases ey <;>
    simp_all [sp] <;> decide

theorem two_even_groups (a b p q sx sy lc ld C D : Bool)
    (h1 : sp a*sp b= -1)
    (h2 : sp p= -sp sx*sp a) (h3 : sp q= -sp sy*sp b)
    (h4 : sp p*sp q*sp C*sp D=sp sx*sp sy*sp lc*sp ld) :
    (-sp lc*sp C)*(-sp ld*sp D)= -1 := by
  cases a <;> cases b <;> cases p <;> cases q <;> cases sx <;> cases sy <;>
    cases lc <;> cases ld <;> cases C <;> cases D <;> simp_all [sp]

theorem even_group_independent (a b : Bool) :
    sp a*sp a*sp b*sp b=1 ∧ pairSum a a=2*sp a ∧ pairSum b b=2*sp b := by
  cases a <;> cases b <;> decide

#print axioms odd_boundary_core
#print axioms middle_one_core
#print axioms alignment
#print axioms odd_T_witness
#print axioms two_even_groups
#print axioms even_group_independent
end PaletteActiveCubic36
