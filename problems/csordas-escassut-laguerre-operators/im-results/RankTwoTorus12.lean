import Std

namespace RankTwoTorus12

/-- The second elementary symmetric function, defined by an explicit
finite-list recurrence, rather than assuming a polynomial factorization. -/
def sumR : List Rat → Rat
  | [] => 0
  | a::xs => a + sumR xs

def sumSq : List Rat → Rat
  | [] => 0
  | a::xs => a*a + sumSq xs

def pairSum : List Rat → Rat
  | [] => 0
  | a::xs => a*sumR xs + pairSum xs

theorem sum_square (xs : List Rat) :
    sumR xs * sumR xs = sumSq xs + 2*pairSum xs := by
  induction xs with
  | nil => simp [sumR,sumSq,pairSum] <;> grind
  | cons a xs ih =>
    simp only [sumR,sumSq,pairSum]
    grind

theorem sumSq_nonneg (xs : List Rat) : 0 ≤ sumSq xs := by
  induction xs with
  | nil => simp [sumSq]
  | cons a xs ih =>
    simp only [sumSq]
    have h : 0 ≤ a*a := by
      by_cases ha : 0 ≤ a
      · exact Rat.mul_nonneg ha ha
      · have hb : 0 ≤ -a := by grind
        have hc := Rat.mul_nonneg hb hb
        grind
    grind

/-- A monic polynomial with real roots and zero next-to-leading
coefficient cannot have positive second elementary coefficient. -/
theorem zero_sum_pair_nonpos (xs : List Rat) (h : sumR xs=0) :
    pairSum xs ≤ 0 := by
  have h₁ := sum_square xs
  have h₂ := sumSq_nonneg xs
  grind

def prodR : List Rat → Rat
  | [] => 1
  | a::xs => a*prodR xs

theorem root_product_bounds (xs : List Rat)
    (h : ∀ a ∈ xs, 0 ≤ a ∧ a < 1) : 0 ≤ prodR xs ∧ prodR xs ≤ 1 := by
  induction xs with
  | nil => simp [prodR] <;> grind
  | cons a xs ih =>
    obtain ⟨ha,ha1⟩ := h a (by simp)
    have ht : ∀ b ∈ xs, 0 ≤ b ∧ b < 1 := by
      intro b hb
      exact h b (by simp [hb])
    obtain ⟨hp,hp1⟩ := ih ht
    simp only [prodR]
    have hz := Rat.mul_nonneg ha hp
    have hb := Rat.mul_nonneg ha (show 0 ≤ 1-prodR xs by grind)
    grind

theorem root_product_strict (a : Rat) (xs : List Rat)
    (h : ∀ b ∈ a::xs, 0 ≤ b ∧ b < 1) : prodR (a::xs) < 1 := by
  obtain ⟨ha,ha1⟩ := h a (by simp)
  have ht : ∀ b ∈ xs, 0 ≤ b ∧ b < 1 := by
    intro b hb
    exact h b (by simp [hb])
  obtain ⟨_,hp1⟩ := root_product_bounds xs ht
  have hb := Rat.mul_nonneg ha (show 0 ≤ 1-prodR xs by grind)
  simp only [prodR]
  grind

/-- Algebra for the bad-block bound. There are at most B+1 good runs,
with bounded endpoint error C, and B bad blocks with bounded error D. -/
theorem block_error (B G C D E : Rat)
    (hG : G ≤ B+1) (hC : 0 ≤ C)
    (hE : E ≤ G*C+B*D) : E ≤ B*(C+D)+C := by
  have h := Rat.mul_nonneg hC (show 0 ≤ B+1-G by grind)
  grind

/-- Preservation of a strict directional gap under two bounded
coordinate perturbations. The hypotheses are exact scalar bounds on
both absolute products. -/
theorem direction_gap (g e₁ e₂ M₁ M₂ : Rat)
    (he₁ : -M₁ ≤ e₁) (he₂ : -M₂ ≤ e₂) (hgap : M₁+M₂<g) :
    0 < g+e₁+e₂ := by
  grind

#print axioms sum_square
#print axioms sumSq_nonneg
#print axioms zero_sum_pair_nonpos
#print axioms root_product_bounds
#print axioms root_product_strict
#print axioms block_error
#print axioms direction_gap

end RankTwoTorus12
