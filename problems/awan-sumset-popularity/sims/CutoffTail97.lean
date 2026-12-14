import Std
namespace CutoffTail97

theorem supporting_nonneg (u v Wp Wq Wr : Rat)
    (hp : u ≤ Wp) (hq : v ≤ Wq) (hmp : Wp ≤ Wr)
    (hmq : Wq ≤ Wr) (hs : u+v=Wr) : 0 ≤ u ∧ 0 ≤ v := by grind

theorem tail_exclusion (u v a b h Wp Wq Wr : Rat)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hs : u+v=Wr) (hcut : h < Wp+Wq)
    (hmp : Wp ≤ Wr) (hmq : Wq ≤ Wr) : h < a*u+b*v := by
  have h1 := Rat.mul_nonneg (show 0 ≤ a-2 by grind) hu
  have h2 := Rat.mul_nonneg (show 0 ≤ b-2 by grind) hv
  have h3 : a*u+b*v = 2*(u+v)+(a-2)*u+(b-2)*v := by grind
  grind

theorem telescope_p (pa qa qb qc : Rat) :
    (pa+qa)^2+(pa+qb)^2-(pa+qb+qc)^2-(pa+qa-qc)^2 =
    2*qc*(qa-qb-qc) := by grind

theorem telescope_q (pa pb qb pc : Rat) :
    (pb+qb)^2+(pa+qb)^2-(pa+qb-pc)^2-(pb+qb+pc)^2 =
    2*pc*(pa-pb-pc) := by grind

theorem root_pair (pa qb pc qc : Rat) :
    pa^2+qb^2+(pc-qc)^2-(qb+pc)^2-(pa-qc)^2 =
    2*pa*qc-2*qb*pc-2*pc*qc := by grind

theorem completed_schur (A B R S : Rat) :
    2*A*S-2*B*R-2*R*S = -2*A*B-2*(R-A)*(S+B) := by grind

theorem negative_tail_witness (E D : Rat) (hE : 0 ≤ E) (hD : 0 ≤ D) :
    E - 2*(E+1)-D < 0 := by grind

#print axioms supporting_nonneg
#print axioms tail_exclusion
#print axioms telescope_p
#print axioms telescope_q
#print axioms root_pair
#print axioms completed_schur
#print axioms negative_tail_witness
end CutoffTail97
