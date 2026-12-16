import Std
namespace ConeResidual57

theorem contrast44 (l : Nat) (hl : 162 < l) (hc : l % 37 = 3) : 188 <= l := by omega

theorem close44 (lA lB m : Nat) (ha : 162 < lA) (hb : 162 < lB)
    (ca : lA % 37 = 3) (cb : lB % 37 = 3)
    (hu : 2*855+lA+lB <= 1980+m) (hm : m < 96) : False := by
  have la := contrast44 lA ha ca
  have lb := contrast44 lB hb cb
  omega

theorem close44Scalar :
    162 * (1334040581298099560782992045550980008024 : Nat) < 216361299518154853324392122897537249078263 ∧
    (7623653568757392846589513139039 : Nat) < 96 * 79748024896365869593849766805 := by decide

theorem treeBall :
    (16 + 3*9 + 6*4 + 12 : Nat) = 79 ∧
    2*(12+2*6+4*2) = 64 ∧ 1+3+6+12=22 := by decide

theorem close2668Scalar :
    2*(126047013324988740655577780275261330211723 : Nat) < 287415409005669274467917867944537252967626 ∧
    15*(462633548767848244146401187726446 : Nat) < 79*106701049950796624924496353202955 := by decide

theorem mixed23 : (13*3 : Nat)%23=16 ∧ (13*22)%23=10 ∧ 1219%23=0 ∧ 92%23=0 := by decide

#print axioms contrast44
#print axioms close44
#print axioms close44Scalar
#print axioms treeBall
#print axioms close2668Scalar
#print axioms mixed23
end ConeResidual57
