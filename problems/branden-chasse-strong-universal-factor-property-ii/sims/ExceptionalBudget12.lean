import Std

namespace ExceptionalBudget12

/-- Squared norm of a rational pair. -/
def n2 (v : Rat × Rat) : Rat := v.1 * v.1 + v.2 * v.2

def norms (vs : List (Rat × Rat)) : Rat := (vs.map n2).sum

def mass (vs : List (Rat × Rat)) : Rat := (vs.map (fun v => -v.2)).sum

theorem factor_norm (x y : Rat) :
    (1+y)*(1+y)+x*x = 1+2*y+(x*x+y*y) := by
  grind

theorem norm_budget (b B : Rat) (vs : List (Rat × Rat))
    (h : ∀ v ∈ vs, b * n2 v ≤ B * (-v.2)) :
    b * norms vs ≤ B * mass vs := by
  induction vs with
  | nil => simp [norms,mass]
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    simp [norms,mass,List.sum_cons] at ht ⊢
    grind

/-- If all listed upper zeros are at height at least d above the chosen
boundary, their summed height dominates their count times d. -/
theorem count_height (d : Rat) (zs : List Rat)
    (h : ∀ z ∈ zs, d ≤ z) : d * (zs.length : Rat) ≤ zs.sum := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    simp [List.sum_cons] at *
    grind

/-- Eliminate the boundary height at the symmetric choice b = delta/2.
The analytic input is 4*b*L <= B*S; every counted zero has height >=delta-b. -/
theorem midpoint_budget (delta B S L N : Rat) (hd : 0 < delta)
    (hL : 4*(delta/2)*L ≤ B*S)
    (hN : N*(delta-delta/2) ≤ L) :
    N*delta*delta ≤ B*S := by
  have hpos : 0 ≤ 4*(delta/2) := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left hN hpos
  have heq : 4*(delta/2)*(N*(delta-delta/2)) = N*delta*delta := by grind
  exact heq ▸ Rat.le_trans hh hL

/-- Real-part output has at most twice the count of upper zeros. -/
theorem real_output_budget (delta B S N M : Rat) (hd : 0 < delta)
    (hN : N*delta*delta ≤ B*S) (hM : M ≤ 2*N) :
    M*delta*delta ≤ 2*B*S := by
  have hd0 := Rat.le_of_lt hd
  have h1 := Rat.mul_le_mul_of_nonneg_right hM hd0
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 hd0
  have h3 := Rat.mul_le_mul_of_nonneg_left hN (by decide : (0:Rat) ≤ 2)
  grind

/-- A root shifted vertically to height at most -delta remains strictly
below the evaluation line whenever the deformation parameter satisfies
B * t > -(y + delta). This is the scalar geometric input to stability. -/
theorem deformation_height (delta B b y t : Rat)
    (hb : 0 ≤ b) (hbB : b ≤ B) (hy : -delta < y)
    (ht : -(y+delta) < B*t) : -delta-b*t < y := by
  by_cases h : 0 ≤ t
  · have hn := Rat.mul_nonneg hb h
    grind
  · have hn : 0 ≤ -t := by grind
    have hl := Rat.mul_le_mul_of_nonneg_right hbB hn
    grind

/-- The sparse-cluster curvature estimate for each length L >= 2. -/
theorem cluster_curvature (L : Rat) (hL : 2 ≤ L) :
    4*(L+1)*(L+1) ≤ 9*L*L := by
  have h1 : 0 ≤ L-2 := by grind
  have h2 : 0 ≤ 5*L+2 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

#print axioms deformation_height
#print axioms cluster_curvature
#print axioms factor_norm
#print axioms norm_budget
#print axioms count_height
#print axioms midpoint_budget
#print axioms real_output_budget
end ExceptionalBudget12
