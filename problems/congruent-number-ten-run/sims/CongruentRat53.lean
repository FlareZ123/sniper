import Std

/-! A semantic bridge from the descent certificates to genuine rational
right triangles. All sides are Lean's exact `Rat`; positivity, the Pythagorean
identity, and twice the area are included in the proposition itself. -/
noncomputable section
namespace CongruentRat53

/-- `D` is the area of a right triangle with three strictly positive rational
side lengths. For an integer congruent-number assertion use `CongruentRat (n:Rat)`.
The equation `x*y = 2*D` is exactly the usual area identity `x*y/2 = D`. -/
def CongruentRat (D : Rat) : Prop :=
  ∃ x y z : Rat, 0 < x ∧ 0 < y ∧ 0 < z ∧
    x^2 + y^2 = z^2 ∧ x*y = 2*D

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

/-- Universal descent-to-triangle bridge. The explicit witness is
`((a^2-b^2)/P, 2*a*b/P, (a^2+b^2)/P)`. -/
theorem triangle_from_factorization (a b c d D P : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (hP : 0 < P)
    (hc : a+b=c) (hdiff : a-b=d) (hprod : a*b*c*d=D*P^2) :
    CongruentRat D := by
  have hcpos : 0 < c := by grind
  have hx : 0 < a^2-b^2 := by
    have hp := Rat.mul_pos hcpos hd
    have he : a^2-b^2 = c*d := by grind
    rw [he]
    exact hp
  have hy : 0 < 2*a*b :=
    Rat.mul_pos (Rat.mul_pos (by grind) ha) hb
  have hz : 0 < a^2+b^2 := by
    have ha2 := Rat.pow_pos (n := 2) ha
    have hb2 := Rat.pow_pos (n := 2) hb
    grind
  have hPne : P ≠ 0 := by grind
  have hinv := Rat.mul_inv_cancel P hPne
  refine ⟨(a^2-b^2)/P, 2*a*b/P, (a^2+b^2)/P,
    rat_div_pos hx hP, rat_div_pos hy hP, rat_div_pos hz hP, ?_, ?_⟩
  · simp only [Rat.div_def]
    grind
  · simp only [Rat.div_def]
    grind

/-- Scale every side by a positive rational. The area scales by its square;
this is the actual triangle operation underlying squarefree-part reduction. -/
theorem scale_by_positive (D s : Rat) (hD : CongruentRat D) (hs : 0 < s) :
    CongruentRat (D*s^2) := by
  obtain ⟨x,y,z,hx,hy,hz,hpyth,harea⟩ := hD
  refine ⟨x*s,y*s,z*s,Rat.mul_pos hx hs,Rat.mul_pos hy hs,
    Rat.mul_pos hz hs,?_,?_⟩ <;> grind

#print axioms triangle_from_factorization
#print axioms scale_by_positive
end CongruentRat53
