import Std
namespace SquareChord62
def numerator (ma mb mc md ja jb jc jd ia ib ic id : Rat) : Rat :=
  ia+ib+ic+id+ma*jb+mb*ja+mc*jd+md*jc+(ma+mb)*(mc+md)-(ja-jb)*(jc-jd)
def reduced (ma mc ja jc ia ic : Rat) : Rat :=
  ia+ic+ja+jc+(ma+1)*(mc+1)-ja*jc
theorem atom_replacement (ma mb mc md ja jb jc jd ia ib ic id : Rat)
    (hma : 1 ≤ ma) (hmb : 1 ≤ mb) (hmc : 1 ≤ mc) (hmd : 1 ≤ md)
    (hja : 0 ≤ ja) (hjb : 0 ≤ jb) (hjb1 : jb ≤ 1) (hjc : 0 ≤ jc) (hjd : 0 ≤ jd)
    (hib : 0 ≤ ib) (hid : 0 ≤ id) :
    reduced ma mc ja jc ia ic + jb ≤ numerator ma mb mc md ja jb jc jd ia ib ic id := by
  have p1 : 0 ≤ (ma-1)*jb := Rat.mul_nonneg (by grind) hjb
  have p2 : 0 ≤ (mb-1)*ja := Rat.mul_nonneg (by grind) hja
  have p3 : 0 ≤ (mc-jb)*jd := Rat.mul_nonneg (by grind) hjd
  have p4 : 0 ≤ (md-1)*jc := Rat.mul_nonneg (by grind) hjc
  have p5 : 0 ≤ (mb-1)*(mc+1) := Rat.mul_nonneg (by grind) (by grind)
  have p6 : 0 ≤ (md-1)*(ma+mb) := Rat.mul_nonneg (by grind) (by grind)
  have p7 : 0 ≤ ja*jd := Rat.mul_nonneg hja hjd
  have p8 : 0 ≤ jb*jc := Rat.mul_nonneg hjb hjc
  have ident : numerator ma mb mc md ja jb jc jd ia ib ic id - reduced ma mc ja jc ia ic - jb =
      ib+id+(ma-1)*jb+(mb-1)*ja+(mc-jb)*jd+(md-1)*jc+(mb-1)*(mc+1)+(md-1)*(ma+mb)+ja*jd+jb*jc := by
    unfold numerator reduced
    grind
  grind
theorem reduced_bound (ma mc ja jc ia ic da dc : Rat)
    (hma : 1 ≤ ma) (hmc : 1 ≤ mc) (hja1 : ja ≤ 1)
    (hja : 1/2-da ≤ ja) (hjc : 1/2 ≤ jc)
    (hia : 1/6-da/2 ≤ ia) (hic : 1/6-dc/2 ≤ ic) :
    61/12-da-dc/2+2*(mc-1) ≤ reduced ma mc ja jc ia ic := by
  have p1 : 0 ≤ (1-ja)*(jc-1/2) := Rat.mul_nonneg (by grind) (by grind)
  have p2 : 0 ≤ (ma-1)*(mc+1) := Rat.mul_nonneg (by grind) (by grind)
  have h1 : 1/2+ja/2 ≤ ja+jc-ja*jc := by grind
  have h2 : 4+2*(mc-1) ≤ (ma+1)*(mc+1) := by grind
  unfold reduced
  grind
theorem moment_surplus (y j delta : Rat) (hy : 0 ≤ y) (hyh : y ≤ 1/2)
    (hj : y*y/2+y*(1-y) ≤ j) (hd : delta ≤ y*y) : y/4 ≤ j-delta := by
  have hp : 0 ≤ y*(3/4-3*y/2) := Rat.mul_nonneg hy (by grind)
  grind
theorem localization_gap (N N0 jb da dc mc y a : Rat)
    (hN : N0+jb ≤ N) (hN0 : 61/12-da-dc/2+2*(mc-1) ≤ N0)
    (hJ : y/4 ≤ jb-da) (hD : dc ≤ 2*(mc-1))
    (hE : (1-a)*(1-a)/4 ≤ mc-1) :
    61/12+(y+(1-a)*(1-a))/4 ≤ N := by grind
theorem corner_constant : numerator 1 1 1 1 (1/2) 0 (1/2) 0 (1/6) 0 (1/6) 0 / 36 = (61:Rat)/432 := by
  unfold numerator
  grind
theorem center_constant : numerator 1 1 1 1 (1/2) (1/2) (1/2) (1/2) (1/6) (1/6) (1/6) (1/6) / 36 = (5:Rat)/27 := by
  unfold numerator
  grind
theorem diagonal_expansion (e j i : Rat) :
    numerator 1 (1+e) 1 (1+e) (1/2) j (1/2) j (1/6) i (1/6) i =
      61/12+5*e+3*j+2*i+e*e-j*j := by
  unfold numerator
  grind
theorem inner_radius_bound (A l L T P R : Rat)
    (_hl : 0 < l) (hL : l ≤ L) (hR : 0 ≤ R)
    (hT : A ≤ 4*T) (hP : P ≤ 3*l) (hRP : R*P = 2*T) :
    A ≤ 6*L*R := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hP hR
  have h2 := Rat.mul_le_mul_of_nonneg_right hL hR
  grind
#print axioms atom_replacement
#print axioms reduced_bound
#print axioms moment_surplus
#print axioms localization_gap
#print axioms corner_constant
#print axioms center_constant
#print axioms diagonal_expansion
#print axioms inner_radius_bound
end SquareChord62
