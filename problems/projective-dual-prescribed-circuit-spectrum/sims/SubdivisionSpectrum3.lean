import Std

namespace SubdivisionSpectrum3

def total (L : List α) (f : α → Int) : Int := (L.map f).sum

 theorem total_add (L : List α) (f g : α → Int) :
    total L (fun x => f x + g x) = total L f + total L g := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [total, List.map_cons, List.sum_cons] at *; rw [ih]; omega

 theorem total_scale (L : List α) (a : Int) (f : α → Int) :
    total L (fun x => a * f x) = a * total L f := by
  induction L with
  | nil => simp [total]
  | cons x L ih => simp only [total, List.map_cons, List.sum_cons] at *; rw [ih, Int.mul_add]

 theorem total_zero (L : List α) : total L (fun _ => 0) = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih => simpa [total] using ih

 theorem total_swap (L : List α) (K : List β) (f : α → β → Int) :
    total L (fun x => total K (f x)) = total K (fun y => total L (fun x => f x y)) := by
  induction L with
  | nil => change 0 = total K (fun _ => 0); rw [total_zero]
  | cons x L ih =>
    change total K (f x) + total L (fun z => total K (f z)) =
      total K (fun y => f x y + total L (fun z => f z y))
    rw [ih, total_add]

 theorem total_congr (L : List α) (f g : α → Int) (h : ∀ a ∈ L, f a = g a) :
    total L f = total L g := by
  unfold total
  rw [List.map_congr_left h]

 theorem total_delta [DecidableEq α] (L : List α) (a : α) (v : Int)
    (hn : L.Nodup) : total L (fun x => if x = a then v else 0) = if a ∈ L then v else 0 := by
  induction L with
  | nil => simp [total]
  | cons x L ih =>
    have hx : x ∉ L := (List.nodup_cons.mp hn).1
    have hl := (List.nodup_cons.mp hn).2
    change (if x = a then v else 0) + total L (fun y => if y = a then v else 0) = _
    rw [ih hl]
    by_cases h : x = a
    · subst x; simp [hx]
    · simp [h, Ne.symm h, List.mem_cons]

-- A finite incidence matrix and its scaled inverse, with arbitrary finite label lists.
-- The numerical identities for projective geometries are derived in the manuscript.
 theorem prescribed_lengths [DecidableEq α]
    (U : List α) (V : List β) (A : α → β → Int) (B : β → α → Int)
    (k b : Int) (t : α → Int) (u : α)
    (hn : U.Nodup) (hu : u ∈ U)
    (row : total V (A u) = k)
    (inverse : ∀ w ∈ U, total V (fun v => A u v * B v w) = if w = u then k else 0) :
    total V (fun v => A u v * (b + total U (fun w => B v w * t w))) = k * (b + t u) := by
  have h₁ : ∀ v ∈ V, A u v * (b + total U (fun w => B v w * t w)) =
      b * A u v + total U (fun w => A u v * B v w * t w) := by
    intro v hv
    rw [Int.mul_add, Int.mul_comm (A u v) b, ← total_scale]
    congr 1
    apply total_congr
    intro w hw
    rw [Int.mul_assoc]
  rw [total_congr _ _ _ h₁, total_add, total_scale, row, total_swap]
  have h₂ : ∀ w ∈ U, total V (fun v => A u v * B v w * t w) =
      if w = u then k * t u else 0 := by
    intro w hw
    have h₃ : ∀ v ∈ V, A u v * B v w * t w = t w * (A u v * B v w) := by
      intro v hv; exact Int.mul_comm _ _
    rw [total_congr _ _ _ h₃, total_scale, inverse w hw]
    by_cases he : w = u
    · subst w; simp [Int.mul_comm]
    · simp [he]
  rw [total_congr _ _ _ h₂, total_delta U u (k * t u) hn]
  simp [hu, Int.mul_add, Int.mul_comm b k]

 theorem positive_scaled_weight (h b : Int) (hh : h ≥ -b + 1) : b + h ≥ 1 := by omega

-- If c + delta*h is the scaled point weight, these are the elementary
-- necessary integrality and positivity constraints and the exact tight choice.
 theorem minimum_base (k delta hmin c x : Int)
    (h : k*x = c+delta*hmin) (hk : k > 0) (hx : x ≥ 1) :
    c ≥ k - delta*hmin := by
  have hm := Int.mul_le_mul_of_nonneg_left hx (by omega : 0 ≤ k)
  simp at hm
  omega

 theorem optimal_weights (k delta hmin h z : Int) (hk : k > 0)
    (hd : delta > 0) (hh : h ≥ hmin) (hz : k*z = delta*(h-hmin)) :
    1+z ≥ 1 ∧ k*(1+z) = (k-delta*hmin)+delta*h := by
  have hm : 0 ≤ delta*(h-hmin) := Int.mul_nonneg (by omega) (by omega)
  have hz0 : 0 ≤ z := by
    by_cases hn : 0 ≤ z
    · exact hn
    · have hn' : z < 0 := by omega
      have hneg := Int.mul_neg_of_pos_of_neg hk hn'
      omega
  constructor
  · omega
  · rw [Int.mul_add, Int.mul_one, hz, Int.mul_sub]
    omega

#print axioms prescribed_lengths
#print axioms minimum_base
#print axioms optimal_weights
end SubdivisionSpectrum3
