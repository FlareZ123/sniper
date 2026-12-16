import Std

theorem star_annihilation (s q d e t : Int)
    (hd : s*d=0) (hq : q*d=1) (he : e = -1) :
    e+(q+t*s)*d=0 ∧ e≠0 := by
  constructor <;> grind

theorem cycle_central (p q : Int) :
    let r := p+q
    r-(p+r) = -p ∧ r-p=q := by omega

theorem cycle_neighbor (a b c : Int) (h : b=c) : a-b=a-c := by omega

theorem cycle_independent (px py qx qy a b : Int)
    (h : px*qy-py*qx ≠ 0)
    (hx : a*px=b*qx) (hy : a*py=b*qy) : a=0 ∧ b=0 := by
  have h1 : a*(px*qy-py*qx)=0 := by grind
  have h2 : b*(px*qy-py*qx)=0 := by grind
  exact ⟨(Int.mul_eq_zero.mp h1).resolve_right h, (Int.mul_eq_zero.mp h2).resolve_right h⟩

theorem quotient_minor (a b c : Int) (ha : a≠0) (hb : b≠0) :
    a*b-c*0≠0 := by
  simp only [Int.mul_zero, Int.sub_zero]
  intro hh
  exact (Int.mul_eq_zero.mp hh).elim ha hb

#print axioms star_annihilation
#print axioms cycle_central
#print axioms cycle_neighbor
#print axioms cycle_independent
#print axioms quotient_minor
