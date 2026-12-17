import Std

/-! Scalar core of the rational equal-perimeter cone construction.
The Euclidean cone decomposition, real-analytic finite avoidance, rational
point density and global covering argument are proved in the manuscript,
not asserted as formalized by these declarations. -/
namespace RationalCone110

/-- Crosscut equation after moving one endpoint distance t along a ray
whose angle to the old base has cosine x. -/
theorem cut_squared (b x t c : Rat)
    (hc : c = 1-b-t)
    (ht : t * (1-b*(1+x)) = 1/2-b) :
    c*c = b*b + t*t - 2*b*t*x := by
  grind

/-- The denominator of the rational ray-intersection formula is positive. -/
theorem denominator (b x : Rat) (hb : 0 < b) (hb2 : b < 1/2)
    (hx : -1 < x) (hx2 : x < 1) :
    0 < 1-b*(1+x) ∧ 1-b*(1+x) < 1 ∧
      2*(1/2-b) < 1-b*(1+x) := by
  have h := Rat.mul_pos hb (show 0 < 1+x by grind)
  have h2 := Rat.mul_pos hb (show 0 < 1-x by grind)
  grind

/-- Assuming the linear equation defining the cut, all three sides are
strictly positive and below one half. -/
theorem cut_nondegenerate (b x t c : Rat) (hb : 0 < b) (hb2 : b < 1/2)
    (hx : -1 < x) (hx2 : x < 1)
    (hc : c = 1-b-t)
    (ht : t*(1-b*(1+x)) = 1/2-b) :
    0 < t ∧ t < 1/2 ∧ 0 < c ∧ c < 1/2 ∧ b+t+c=1 := by
  obtain ⟨hd, hd1, hd2⟩ := denominator b x hb hb2 hx hx2
  have htp : 0 < t := by
    by_cases hp : 0 < t
    · exact hp
    · have hh := Rat.mul_nonneg (show 0 <= -t by grind) (show 0 <= 1-b*(1+x) by grind)
      grind
  have hh1 := Rat.mul_pos htp (show 0 < 1-(1-b*(1+x)) by grind)
  have hlt : t < 1/2 := by
    by_cases hp : t < 1/2
    · exact hp
    · have hh := Rat.mul_nonneg (show 0 <= t-1/2 by grind) (show 0 <= 1-b*(1+x) by grind)
      grind
  grind

/-- The new slack is exactly the old slack times the gap multiplier,
written without division. -/
theorem gap_identity (b x t c : Rat) (hc : c = 1-b-t)
    (ht : t*(1-b*(1+x)) = 1/2-b) :
    (1/2-c)*(1-b*(1+x)) = (1/2-b)*b*(1+x) := by
  grind

/-- Small-base regime gives a uniform gap from degeneracy. -/
theorem small_base_gap (b x c : Rat)
    (hb : 1/10 <= b) (hb2 : b <= 1/3)
    (hx : -(3/4 : Rat) <= x) (_hx2 : x < 1)
    (hc : 0 < 1/2-c)
    (hgap : (1/2-c)*(1-b*(1+x)) = (1/2-b)*b*(1+x)) :
    1/240 <= 1/2-c := by
  have hbpos : 0 < b := by grind
  have hbdelta : 1/6 <= 1/2-b := by grind
  have hxpos : 1/4 <= 1+x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hbdelta (show 0 <= b by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb (show 0 <= (1/6:Rat) by grind)
  have h3 : 1/60 <= (1/2-b)*b := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 (show 0 <= 1+x by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left hxpos (show 0 <= (1/60:Rat) by grind)
  have h6 := Rat.mul_pos (Rat.mul_pos hc hbpos) (show 0 < 1+x by grind)
  grind

/-- If the width is small and the old base large, the small-angle
cosine bound forces the next base to shrink. -/
theorem large_base_shrinks (b x c : Rat) (hb : 1/3 <= b) (hb2 : b < 1/2)
    (hx : 4/5 <= x) (hx2 : x < 1)
    (_hc : 0 < 1/2-c)
    (hgap : (1/2-c)*(1-b*(1+x)) = (1/2-b)*b*(1+x)) : c < b := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hb (show 0 <= 1+x by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show 9/5 <= 1+x by grind) (show 0 <= (1/3:Rat) by grind)
  have h3 : 3/5 <= b*(1+x) := by grind
  have h4 := Rat.mul_pos (show 0 < 1/2-b by grind) (show 0 < 2*(b*(1+x))-1 by grind)
  have hd : 0 < 1-b*(1+x) := (denominator b x (by grind) hb2 (by grind) hx2).1
  by_cases hp : c < b
  · exact hp
  · have h5 := Rat.mul_nonneg (show 0 <= c-b by grind) (show 0 <= 1-b*(1+x) by grind)
    grind

/-- Lower bound for every allowed cut length. -/
theorem step_lower (b x t : Rat) (hb : 0 < b) (hb2 : b <= 119/240)
    (hx : -1 < x) (hx2 : x < 1)
    (ht : t*(1-b*(1+x)) = 1/2-b) : 1/240 <= t := by
  have hd := denominator b x hb (by grind) hx hx2
  have htp : 0 < t := by
    by_cases hp : 0 < t
    · exact hp
    · have hh := Rat.mul_nonneg (show 0 <= -t by grind) (show 0 <= 1-b*(1+x) by grind)
      grind
  have hh := Rat.mul_pos htp (show 0 < b*(1+x) by exact Rat.mul_pos hb (by grind))
  grind

/-- Uniform strictly positive area from base, ray-step and sine bounds. -/
theorem area_lower (b t s : Rat) (hb : 1/10 <= b) (ht : 1/240 <= t)
    (hs : 1/5 <= s) : 1/24000 <= b*t*s/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hb (show 0 <= t by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left ht (show 0 <= (1/10:Rat) by grind)
  have h3 : 1/2400 <= b*t := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 (show 0 <= s by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left hs (show 0 <= (1/2400:Rat) by grind)
  grind

/-- Exact initial right triangles: unit perimeter, distinct minimum sides,
base below B and above the mandatory splitting threshold. -/
def seeds : List (Nat × Nat × Nat) :=
  [(9,40,41),(7,24,25),(5,12,13),(8,15,17)]

theorem initial_seeds : seeds.all (fun (a,b,c) =>
    let p := a+b+c
    decide (0<a ∧ a<b ∧ b<c ∧ a*a+b*b=c*c ∧
      p<5*c ∧ 240*c<=119*p)) = true := by decide

theorem initial_min_distinct : seeds.Pairwise (fun (a,b,c) (d,e,f) =>
    a*(d+e+f) ≠ d*(a+b+c)) := by decide

/-- The four seed triangles have distinct areas after perimeter normalization. -/
theorem initial_area_distinct : seeds.Pairwise (fun (a,b,c) (d,e,f) =>
    a*b*(d+e+f)^2 ≠ d*e*(a+b+c)^2) := by decide

end RationalCone110

#print axioms RationalCone110.cut_squared
#print axioms RationalCone110.denominator
#print axioms RationalCone110.cut_nondegenerate
#print axioms RationalCone110.gap_identity
#print axioms RationalCone110.small_base_gap
#print axioms RationalCone110.large_base_shrinks
#print axioms RationalCone110.step_lower
#print axioms RationalCone110.area_lower
#print axioms RationalCone110.initial_seeds
#print axioms RationalCone110.initial_min_distinct
#print axioms RationalCone110.initial_area_distinct
