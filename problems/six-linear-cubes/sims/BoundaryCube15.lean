import Lean

namespace BoundaryCube15

theorem sq_nonneg (x : Int) : 0 ≤ x^2 := by
  have he : x^2=x*x := by grind
  rw [he]
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hh : x ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos hh hh

theorem sq_eq_zero (x : Int) (h : x^2=0) : x=0 := by
  have he : x^2=x*x := by grind
  rw [he] at h
  rcases Int.mul_eq_zero.mp h with h|h <;> exact h


-- All quantities are integer; z is the positive normalized minority intercept.
def CubeSum (z y₁ y₂ y₃ y₄ : Int) : Int := z^3+y₁^3+y₂^3+y₃^3+y₄^3

-- No absolute-value machinery is needed: the signed coordinate is bounded
-- below by -M, and y^2>=0.
theorem cube_lower (y M : Int) (h : -M ≤ y) : -M*y^2 ≤ y^3 := by
  have hmul := Int.mul_nonneg (show 0 ≤ y+M by omega) (sq_nonneg y)
  grind

theorem gap_lower (z M y₁ y₂ y₃ y₄ : Int)
    (hM : 0 ≤ M) (h₁ : -M ≤ y₁) (h₂ : -M ≤ y₂)
    (h₃ : -M ≤ y₃) (h₄ : -M ≤ y₄)
    (hs : y₁^2+y₂^2+y₃^2+y₄^2 ≤ z^2) :
    z^2*(z-M) ≤ CubeSum z y₁ y₂ y₃ y₄ := by
  have h1 := cube_lower y₁ M h₁
  have h2 := cube_lower y₂ M h₂
  have h3 := cube_lower y₃ M h₃
  have h4 := cube_lower y₄ M h₄
  have hmul := Int.mul_nonneg hM (show 0 ≤ z^2-(y₁^2+y₂^2+y₃^2+y₄^2) by omega)
  unfold CubeSum
  grind

theorem sum_squares_bound (A c₁ c₂ c₃ c₄ z y₁ y₂ y₃ y₄ : Int)
    (hA : 0 < A) (hc₁ : A ≤ c₁) (hc₂ : A ≤ c₂)
    (hc₃ : A ≤ c₃) (hc₄ : A ≤ c₄)
    (hQ : A*z^2 = c₁*y₁^2+c₂*y₂^2+c₃*y₃^2+c₄*y₄^2) :
    y₁^2+y₂^2+y₃^2+y₄^2 ≤ z^2 := by
  have h1 := Int.mul_nonneg (show 0 ≤ c₁-A by omega) (sq_nonneg y₁)
  have h2 := Int.mul_nonneg (show 0 ≤ c₂-A by omega) (sq_nonneg y₂)
  have h3 := Int.mul_nonneg (show 0 ≤ c₃-A by omega) (sq_nonneg y₃)
  have h4 := Int.mul_nonneg (show 0 ≤ c₄-A by omega) (sq_nonneg y₄)
  apply Int.le_of_not_gt
  intro hn
  have hm := Int.mul_pos hA (show 0 < y₁^2+y₂^2+y₃^2+y₄^2-z^2 by omega)
  grind

-- If the maximum coordinate has magnitude z, the other three vanish;
-- the linear moment then forces y_1=-z. This excludes M=z at N≠0.
theorem saturation_zero (A c₁ c₂ c₃ c₄ z y₁ y₂ y₃ y₄ : Int)
    (hz : 0 < z) (hA : 0 < A) (hc₁ : A ≤ c₁) (hc₂ : A ≤ c₂)
    (hc₃ : A ≤ c₃) (hc₄ : A ≤ c₄)
    (hM : y₁=z ∨ y₁ = -z)
    (hQ : A*z^2 = c₁*y₁^2+c₂*y₂^2+c₃*y₃^2+c₄*y₄^2)
    (hL : A^2*z+c₁^2*y₁+c₂^2*y₂+c₃^2*y₃+c₄^2*y₄=0) :
    CubeSum z y₁ y₂ y₃ y₄=0 := by
  have hs := sum_squares_bound A c₁ c₂ c₃ c₄ z y₁ y₂ y₃ y₄ hA hc₁ hc₂ hc₃ hc₄ hQ
  have hys : y₁^2=z^2 := by rcases hM with h|h <;> rw [h] <;> grind
  have h2 := sq_nonneg y₂
  have h3 := sq_nonneg y₃
  have h4 := sq_nonneg y₄
  have hrest : y₂^2=0 ∧ y₃^2=0 ∧ y₄^2=0 := by omega
  obtain ⟨hy₂,hy₃,hy₄⟩ := hrest
  have hy₂ := sq_eq_zero _ hy₂
  have hy₃ := sq_eq_zero _ hy₃
  have hy₄ := sq_eq_zero _ hy₄
  have hneg : y₁ = -z := by
    rcases hM with h|h
    · have hposA := Int.mul_pos (Int.mul_pos hA hA) hz
      have hcpos : 0 < c₁ := by omega
      have hposC := Int.mul_pos (Int.mul_pos hcpos hcpos) hz
      rw [h,hy₂,hy₃,hy₄] at hL
      grind
    · exact h
  unfold CubeSum
  rw [hneg,hy₂,hy₃,hy₄]
  grind

-- If y₁ is a signed maximum with |y₁|=z-d, the remaining
-- squared coordinates are bounded by 2*z*d.
theorem residual_radius (z d y₁ y₂ y₃ y₄ : Int)
    (hM : y₁=z-d ∨ y₁=-(z-d))
    (hs : y₁^2+y₂^2+y₃^2+y₄^2 ≤ z^2) :
    y₂^2+y₃^2+y₄^2 ≤ 2*z*d := by
  have hys : y₁^2=(z-d)^2 := by rcases hM with h|h <;> rw [h] <;> grind
  have hd := sq_nonneg d
  grind

theorem integer_height_bound (z M C X : Int)
    (_hz : 0 < z) (hM : M < z) (hC : z^2*(z-M) ≤ C) (hX : C ≤ X) :
    1 ≤ z-M ∧ z^2 ≤ X := by
  have hd : 1 ≤ z-M := by omega
  have hm := Int.mul_nonneg (sq_nonneg z) (show 0 ≤ z-M-1 by omega)
  constructor
  · exact hd
  · grind

theorem example_witness (x : Int) :
  x^3+(18*x+254)^3+(-x-9)^3+(-9*x-124)^3+(-12*x-172)^3+(-15*x-211)^3 = -2668 := by
  grind

theorem example_cutoff (m M : Int) (hm : 310 ≤ m) (hM : M ≤ m)
    (hgap : m^2*(m-M) ≤ 15559776)
    (hcase : 162 ≤ m-M ∨ 3*M ≤ m) : False := by
  have hsq : 310^2 ≤ m^2 := by
    have h := Int.mul_nonneg (show 0 ≤ m-310 by omega) (show 0 ≤ m+310 by omega)
    grind
  have hsq0 := sq_nonneg m
  rcases hcase with h|h
  · have ha := Int.mul_le_mul_of_nonneg_left h hsq0
    have hb := Int.mul_le_mul_of_nonneg_left hsq (show 0 ≤ (162:Int) by decide)
    grind
  · have ha : 620 ≤ 3*(m-M) := by omega
    have hb := Int.mul_le_mul_of_nonneg_left ha hsq0
    have hc := Int.mul_le_mul_of_nonneg_left hsq (show 0 ≤ (620:Int) by decide)
    grind

#print axioms example_witness
#print axioms example_cutoff
#print axioms cube_lower
#print axioms gap_lower
#print axioms sum_squares_bound
#print axioms saturation_zero
#print axioms residual_radius
#print axioms integer_height_bound
end BoundaryCube15
