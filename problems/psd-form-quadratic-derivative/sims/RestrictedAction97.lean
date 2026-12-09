import Std

/-! Finite rational support-reduction and pair-sum core. The finite-dimensional
real cone and algebraic-curve arguments are proved in the accompanying manuscript. -/
namespace RestrictedAction97
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dot {ι : Type} (xs : List ι) (w v : ι → Rat) : Rat :=
  (xs.map (fun i => w i * v i)).sum

theorem dot_sub (xs : List ι) (w h v : ι → Rat) (t : Rat) :
    dot xs (fun i => w i - t*h i) v = dot xs w v - t*dot xs h v := by
  induction xs with
  | nil => simp [dot]; grind
  | cons i xs ih =>
    simp only [dot, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem dot_preserve (xs : List ι) (w h v : ι → Rat) (t : Rat)
    (hz : dot xs h v = 0) : dot xs (fun i => w i-t*h i) v = dot xs w v := by
  rw [dot_sub, hz]
  grind

theorem nonneg_dot (xs : List ι) (w v : ι → Rat)
    (hw : ∀ i ∈ xs, 0 ≤ w i) (hv : ∀ i ∈ xs, 0 ≤ v i) : 0 ≤ dot xs w v := by
  induction xs with
  | nil => simp [dot]
  | cons i xs ih =>
    simp only [List.mem_cons] at hw hv
    have hi := hw i (Or.inl rfl)
    have hj := hv i (Or.inl rfl)
    have htail := ih (fun j hj => hw j (Or.inr hj)) (fun j hj => hv j (Or.inr hj))
    simp only [dot, List.map_cons, List.sum_cons] at htail ⊢
    have hp : 0 ≤ w i * v i := by exact Rat.mul_nonneg hi hj
    grind

theorem eliminated_weight (w h t : Rat) (hw : 0 ≤ w) (ht : 0 ≤ t)
    (hc : 0 < h → t ≤ w/h) : 0 ≤ w-t*h := by
  by_cases hh : 0 < h
  · have hh0 : h ≠ 0 := by grind
    have hh1 : w/h*h = w := Rat.div_mul_cancel hh0
    have hh2 := Rat.mul_le_mul_of_nonneg_right (hc hh) (show 0 ≤ h by grind)
    grind
  · have hh1 : h ≤ 0 := by grind
    have hh2 := Rat.mul_le_mul_of_nonneg_left hh1 ht
    grind

theorem active_weight_zero (w h : Rat) (hh : h ≠ 0) : w-(w/h)*h = 0 := by
  rw [Rat.div_mul_cancel hh]
  grind

def ratios (xs : List ι) (w h : ι → Rat) : List Rat :=
  xs.filterMap (fun i => if 0 < h i then some (w i/h i) else none)

theorem ratio_mem (xs : List ι) (w h : ι → Rat) (i : ι)
    (hi : i ∈ xs) (hp : 0 < h i) : w i/h i ∈ ratios xs w h := by
  apply List.mem_filterMap.mpr
  exact ⟨i,hi,by simp [hp]⟩

theorem ratio_origin (xs : List ι) (w h : ι → Rat) (t : Rat)
    (ht : t ∈ ratios xs w h) : ∃ i ∈ xs, 0 < h i ∧ w i/h i=t := by
  obtain ⟨i,hi,he⟩ := List.mem_filterMap.mp ht
  by_cases hp : 0 < h i
  · exact ⟨i,hi,hp,by simpa [hp] using he⟩
  · simp [hp] at he

theorem finite_elimination (xs : List ι) (w h : ι → Rat)
    (hw : ∀ i ∈ xs, 0 < w i) (hh : ∃ i ∈ xs, 0 < h i) :
    ∃ t : Rat, 0 < t ∧ (∀ i ∈ xs, 0 ≤ w i-t*h i) ∧
      (∃ i ∈ xs, w i-t*h i=0) ∧
      (∀ v : ι → Rat, dot xs h v=0 → dot xs (fun i => w i-t*h i) v=dot xs w v) := by
  obtain ⟨j,hj,hjp⟩ := hh
  have hmem := ratio_mem xs w h j hj hjp
  have hn : ratios xs w h ≠ [] := by intro hnil; rw [hnil] at hmem; simp at hmem
  let t := (ratios xs w h).min hn
  have hm : (ratios xs w h).min? = some t := List.min?_eq_some_min hn
  obtain ⟨htm,htle⟩ := List.min?_eq_some_iff.mp hm
  obtain ⟨k,hk,hkp,hkt⟩ := ratio_origin xs w h t htm
  have htp : 0 < t := by
    have hh0 : h k ≠ 0 := by grind
    have he := Rat.div_mul_cancel (a := w k) hh0
    have hwp := hw k hk
    by_cases ht : 0 < t
    · exact ht
    · have htn : t ≤ 0 := by grind
      have hmul := Rat.mul_le_mul_of_nonneg_right htn (show 0 ≤ h k by grind)
      rw [hkt] at he
      rw [he] at hmul
      grind
  refine ⟨t,htp,?_,?_,?_⟩
  · intro i hi
    apply eliminated_weight (w i) (h i) t (by have := hw i hi; grind) (by grind)
    intro hp
    exact htle _ (ratio_mem xs w h i hi hp)
  · exact ⟨k,hk,by rw [← hkt]; exact active_weight_zero _ _ (by grind)⟩
  · exact fun v hz => dot_preserve xs w h v t hz

-- Degree and finite-real-locus rank budget.
theorem finite_curve_rank (r e : Nat) (he : e ≤ 8) (hr : 2*(r-1) ≤ e)
    (he0 : 1 ≤ e) : r*(r+1)/2 ≤ 2*e := by
  have hr5 : r ≤ 5 := by omega
  have hcases : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
  rcases hcases with h|h|h|h|h|h <;> subst r <;> omega

theorem conjugate_curve_budget (e : Nat) (he : e ≤ 4) : e*e ≤ 4*e := by
  have hcases : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 := by omega
  rcases hcases with h|h|h|h|h <;> subst e <;> decide

-- Exact radial derivative coefficients for the strictification P-epsilon*R^3.
-- R(x+t v)=a+2bt+ct^2, so the t^4 coefficient is 3 a c^2+12 b^2 c.
theorem radial_coeff (a b c t : Rat) :
  (a+2*b*t+c*t^2)^3 = a^3+6*a^2*b*t+(3*a^2*c+12*a*b^2)*t^2+
  (12*a*b*c+8*b^3)*t^3+(3*a*c^2+12*b^2*c)*t^4+6*b*c^2*t^5+c^3*t^6 := by grind

theorem radial_positive (a b c : Rat) (ha : 0 < a) (hc : 0 < c) :
    0 < 3*a*c^2+12*b^2*c := by
  have hcc : 0 < c*c := Rat.mul_pos hc hc
  have h1 : 0 < a*(c*c) := Rat.mul_pos ha hcc
  have hbb : 0 ≤ b*b := by
    by_cases hb : 0 ≤ b
    · exact Rat.mul_nonneg hb hb
    · have hneg : 0 ≤ -b := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have h2 : 0 ≤ (b*b)*c := Rat.mul_nonneg hbb (by grind)
  grind

-- The literal binary pair polarization coefficients of the sparse certificate.
theorem pair_binomial (a b : Rat) :
  (a+b)^6+(a-b)^6 = 2*a^6+30*a^4*b^2+30*a^2*b^4+2*b^6 := by grind

theorem pair_budget (n : Rat) (hn : n ≤ 16) : 0 ≤ 16 - n := by grind

#print axioms dot_sub
#print axioms dot_preserve
#print axioms nonneg_dot
#print axioms eliminated_weight
#print axioms active_weight_zero
#print axioms ratio_mem
#print axioms ratio_origin
#print axioms finite_elimination
#print axioms finite_curve_rank
#print axioms conjugate_curve_budget
#print axioms radial_coeff
#print axioms radial_positive
#print axioms pair_binomial
#print axioms pair_budget
end RestrictedAction97
