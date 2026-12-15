import Lean
namespace ParallelEnergy136

-- Twice the Dirichlet energy of the cut-height coordinate for the average
-- of two consecutive raw clipped-rectangle shapes.
def energy2 (x y c p X Y C P : Int) : Int :=
  (y+Y-c-C)*C^2 + (y+Y-p-P)*p^2 +
  (x+X-c-C)*y^2 + (x+X-p-P)*Y^2 +
  (c+C)*(y-c)^2 + (p+P)*(Y-P)^2

theorem energy2_sym (x y c p X Y C P : Int) :
  energy2 x y c p X Y C P = energy2 X Y P C x y p c := by
  unfold energy2
  grind

-- Ordered integer arithmetic version of the scale-invariant energy lemma.
-- The larger height is y; no ratio assumption on any of the dimensions.
theorem energy2_large (x y c p X Y C P A : Int)
    (ha : 0 < A) (hy : 0 < y) (hY : 0 < Y) (hle : Y ≤ y)
    (hc0 : 0 ≤ c) (hp0 : 0 ≤ p) (hC0 : 0 ≤ C) (hP0 : 0 ≤ P)
    (hcx : c ≤ x) (hpx : p ≤ x) (hcy : c ≤ y) (hpy : p ≤ y)
    (hCX : C ≤ X) (hPX : P ≤ X) (hCY : C ≤ Y) (hPY : P ≤ Y)
    (hk : A ≤ 2*x*y-c^2-p^2) (hK : A ≤ 2*X*Y-C^2-P^2) :
    3*A*y ≤ 128*energy2 x y c p X Y C P := by
  have nn1 := Int.mul_nonneg (show 0 ≤ y+Y-c-C by omega) (Int.pow_nonneg hC0 (m:=2))
  have nn2 := Int.mul_nonneg (show 0 ≤ y+Y-p-P by omega) (Int.pow_nonneg hp0 (m:=2))
  have nn3 := Int.mul_nonneg (show 0 ≤ x+X-c-C by omega) (Int.pow_nonneg (show 0 ≤ y by omega) (m:=2))
  have nn4 := Int.mul_nonneg (show 0 ≤ x+X-p-P by omega) (Int.pow_nonneg (show 0 ≤ Y by omega) (m:=2))
  have nn5 := Int.mul_nonneg (show 0 ≤ c+C by omega) (Int.pow_nonneg (show 0 ≤ y-c by omega) (m:=2))
  have nn6 := Int.mul_nonneg (show 0 ≤ p+P by omega) (Int.pow_nonneg (show 0 ≤ Y-P by omega) (m:=2))
  let S := energy2 x y c p X Y C P
  have lN : (x+X-c-C)*y^2 ≤ S := by dsimp [S,energy2]; omega
  have lD : (c+C)*(y-c)^2 ≤ S := by dsimp [S,energy2]; omega
  have lS : (x+X-p-P)*Y^2 ≤ S := by dsimp [S,energy2]; omega
  have lW : (y+Y-p-P)*p^2 ≤ S := by dsimp [S,energy2]; omega
  have hy0 : 0 ≤ y := by omega
  have hY0 : 0 ≤ Y := by omega
  have hxy : A ≤ 2*x*y := by have := Int.pow_nonneg hc0 (m:=2); have := Int.pow_nonneg hp0 (m:=2); omega
  have hXY : A ≤ 2*X*Y := by have := Int.pow_nonneg hC0 (m:=2); have := Int.pow_nonneg hP0 (m:=2); omega
  have hAssoc : 3*A*y=3*(A*y) := by grind
  change 3*A*y ≤ 128*S
  by_cases hslack : A ≤ 8*(x+X-c-C)*y
  · have hh := Int.mul_le_mul_of_nonneg_right hslack hy0
    have he : 8*(x+X-c-C)*y*y = 8*((x+X-c-C)*y^2) := by grind
    have hs : A*y ≤ 8*S := by omega
    have hAy := Int.mul_nonneg (show 0 ≤ A by omega) hy0
    omega
  have hsc : 8*(x-c)*y ≤ A := by
    have hh := Int.mul_le_mul_of_nonneg_right (show 8*(x-c) ≤ 8*(x+X-c-C) by omega) hy0
    grind
  have hsC : 8*(X-C)*y ≤ A := by
    have hh := Int.mul_le_mul_of_nonneg_right (show 8*(X-C) ≤ 8*(x+X-c-C) by omega) hy0
    grind
  have hcA : 3*A ≤ 8*c*y := by grind
  by_cases hsmallc : 2*c ≤ y
  · have hsq : y^2 ≤ 4*(y-c)^2 := by
      have hh := Int.mul_nonneg (show 0 ≤ y-2*c by omega) (show 0 ≤ 3*y-2*c by omega)
      grind
    have h1 := Int.mul_le_mul_of_nonneg_left hsq hc0
    have h2 := Int.mul_le_mul_of_nonneg_right (show c ≤ c+C by omega) (Int.pow_nonneg (show 0 ≤ y-c by omega) (m:=2))
    have h3 := Int.mul_le_mul_of_nonneg_right hcA hy0
    have he : 8*c*y*y = 8*(c*y^2) := by grind
    have he2 : c*(4*(y-c)^2) = 4*(c*(y-c)^2) := by grind
    have h4 : 3*A*y ≤ 32*S := by omega
    have hAy := Int.mul_nonneg (show 0 ≤ A by omega) hy0
    omega
  by_cases hsmallp : 4*p ≤ y
  · have hb : y ≤ 4*(x-p) := by omega
    have hs1 := Int.mul_le_mul_of_nonneg_left hle (show 0 ≤ 8*(X-C) by omega)
    have hscY : 8*(X-C)*Y ≤ A := by grind
    have hCY2 := Int.mul_le_mul_of_nonneg_right hCY hY0
    have he : Y*Y=Y^2 := by grind
    have hYA : 3*A ≤ 8*Y^2 := by grind
    have h1 := Int.mul_le_mul_of_nonneg_right hYA hy0
    have h2 := Int.mul_le_mul_of_nonneg_right hb (Int.pow_nonneg hY0 (m:=2))
    have h3 := Int.mul_le_mul_of_nonneg_right (show x-p ≤ x+X-p-P by omega) (Int.pow_nonneg hY0 (m:=2))
    have he1 : 8*Y^2*y=8*(y*Y^2) := by grind
    have he2 : 4*(x-p)*Y^2=4*((x-p)*Y^2) := by grind
    have h4 : 3*A*y ≤ 32*S := by omega
    have hAy := Int.mul_nonneg (show 0 ≤ A by omega) hy0
    omega
  · have hsq : y^2 ≤ 16*p^2 := by
      have hh := Int.mul_nonneg (show 0 ≤ 4*p-y by omega) (show 0 ≤ 4*p+y by omega)
      grind
    have hn := Int.pow_nonneg (show 0 ≤ y-c by omega) (m:=2)
    have hKp : 3*A ≤ 4*(y^2-p^2) := by grind
    have hdiff : y^2-p^2 ≤ 2*y*(y-p) := by
      have hh := Int.pow_nonneg (show 0 ≤ y-p by omega) (m:=2)
      grind
    have hyA : 3*A ≤ 8*y*(y-p) := by
      have he : 8*y*(y-p)=4*(2*y*(y-p)) := by grind
      omega
    have h1 := Int.mul_le_mul_of_nonneg_right hyA hy0
    have h2 := Int.mul_le_mul_of_nonneg_left hsq (show 0 ≤ y-p by omega)
    have h3 := Int.mul_le_mul_of_nonneg_right (show y-p ≤ y+Y-p-P by omega) (Int.pow_nonneg hp0 (m:=2))
    have he1 : 8*y*(y-p)*y=8*((y-p)*y^2) := by grind
    have he2 : (y-p)*(16*p^2)=16*((y-p)*p^2) := by grind
    omega

theorem energy2_both (x y c p X Y C P A : Int)
    (ha : 0 < A) (hy : 0 < y) (hY : 0 < Y)
    (hc0 : 0 ≤ c) (hp0 : 0 ≤ p) (hC0 : 0 ≤ C) (hP0 : 0 ≤ P)
    (hcx : c ≤ x) (hpx : p ≤ x) (hcy : c ≤ y) (hpy : p ≤ y)
    (hCX : C ≤ X) (hPX : P ≤ X) (hCY : C ≤ Y) (hPY : P ≤ Y)
    (hk : A ≤ 2*x*y-c^2-p^2) (hK : A ≤ 2*X*Y-C^2-P^2) :
    3*A*y ≤ 128*energy2 x y c p X Y C P ∧
    3*A*Y ≤ 128*energy2 x y c p X Y C P := by
  by_cases hh : Y ≤ y
  · have h1 := energy2_large x y c p X Y C P A ha hy hY hh hc0 hp0 hC0 hP0 hcx hpx hcy hpy hCX hPX hCY hPY hk hK
    have h2 := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ 3*A by omega)
    exact ⟨h1, Int.le_trans h2 h1⟩
  · have hh2 : y ≤ Y := by omega
    have h1 := energy2_large X Y P C x y p c A ha hY hy hh2 hP0 hC0 hp0 hc0 hPX hCX hPY hCY hpx hcx hpy hcy (by omega) (by omega)
    rw [← energy2_sym x y c p X Y C P] at h1
    have h2 := Int.mul_le_mul_of_nonneg_left hh2 (show 0 ≤ 3*A by omega)
    exact ⟨Int.le_trans h2 h1,h1⟩

-- Difference of neighboring row masses is exactly twice the averaged
-- six-neighbor operator applied to their cut-height coordinate.
theorem row_difference (x y c p X Y C P o e w n s ne sw : Int)
    (hx : x-X=e+w-2*o) (hy : y-Y=n+s-2*o)
    (hc : c-C=e+n-ne-o) (hp : p-P=w+s-sw-o) :
    (2*x*y-c^2-p^2)-(2*X*Y-C^2-P^2) =
      (y+Y-c-C)*(e-o)+(y+Y-p-P)*(w-o)+
      (x+X-c-C)*(n-o)+(x+X-p-P)*(s-o)+
      (c+C)*(ne-o)+(p+P)*(sw-o) := by grind

-- Exact local quadratic and product rules for each neighbor.
theorem quadratic_increment (H q v : Int) :
    v*(2*H-v)-q*(2*H-q) = 2*(H-q)*(v-q)-(v-q)^2 := by grind
theorem source_increment (H q v : Int) :
    v*(H-v)-q*(H-q) = (H-2*q)*(v-q)-(v-q)^2 := by grind
theorem product_increment (f g fp gp : Int) :
    fp*gp-f*g = g*(fp-f)+f*(gp-g)+(fp-f)*(gp-g) := by grind

#print axioms energy2_sym
#print axioms energy2_large
#print axioms energy2_both
#print axioms row_difference
#print axioms quadratic_increment
#print axioms source_increment
#print axioms product_increment
end ParallelEnergy136
