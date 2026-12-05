import Std

/-! Independent algebraic certificates for the extended sparse-overlap theorem.
No external data, no native_decide. Analytic orthogonality, eigenvalues and
integral asymptotics are in the manuscript, not asserted formal here. -/
namespace DesaiOddsAgent27

/-- The unequal-length coefficient after multiplying by m(m+1)(m+2). -/
theorem weight_partial (k l m : Rat) :
  m*m*(m+1) + ((k-m)*(k-m-1)+(l-m)*(l-m-1))*m
    + 2*(k*l-m*m)*(m+1)
    = m*(m+1)*(m+2) + k*l*(m+1)*(m+2)
      + (k*k+l*l+k+l)*m*(m+2)
      - (k*k+l*l+k*l+3*k+3*l+2)*m*(m+1) := by grind

/-- Leading coefficient of the P1 term, multiplied by 6. -/
theorem leading_p1 (k l : Rat) :
  6 + 6*k*l + 3*(k*k+l*l+k+l)
    - 2*(k*k+l*l+k*l+3*k+3*l+2)
    = k*k+l*l+4*k*l-3*k-3*l+2 := by grind

/-- Constant correction after evaluating the integrals of 1 and s, multiplied by 2. -/
theorem boundary_constant (k l : Rat) :
  -2*(k*k+l*l+k+l) + (k*k+l*l+k*l+3*k+3*l+2)-2
    = -k*k-l*l+k*l+k+l := by grind

/-- The two Jacobi subleading-coefficient differences agree after clearing denominators. -/
theorem jacobi_diag (a b j : Rat) :
  2*((j+1)*(b+j+1)*(a+b+2*j)-j*(b+j)*(a+b+2*j+2))
    = (a+b+2*j)*(a+b+2*j+2)+b*b-a*a := by grind

/-- Factorization of the squared Jacobi off-diagonal numerator. -/
theorem jacobi_offdiag (a b j : Rat) :
  16*j*(j+a)*(j+b)*(j+a+b)
    = ((a+b+2*j)^2-(a+b)^2)*((a+b+2*j)^2-(a-b)^2) := by grind

/-- After substituting a=n-k-l, b=l-k, the diagonal numerator is the stated density. -/
theorem density_diag (n k l : Rat) :
  n*n+(l-k)^2-(n-k-l)^2 = 2*(n*k+n*l-2*k*l) := by grind

theorem density_offdiag (n k l : Rat) :
  (n*n-(n-2*k)^2)*(n*n-(n-2*l)^2)=16*k*(n-k)*l*(n-l) := by grind

/-- Signed product: factors may be negative but belong to [-1,1].
The product remains in [-1,1] and its defect is at most the sum of
factor defects. This is the extension beyond the positivity-only bound. -/
theorem signed_product (qs : List Rat) (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) :
    -1 ≤ (qs.map (fun q => 1-q)).prod ∧
    (qs.map (fun q => 1-q)).prod ≤ 1 ∧
    1-qs.sum ≤ (qs.map (fun q => 1-q)).prod := by
  induction qs with
  | nil => simp; decide +kernel
  | cons q qs ih =>
    have hp := hq q (by simp)
    obtain ⟨hl,hu,hlo⟩ := ih (fun q h => hq q (by simp [h]))
    simp only [List.map_cons,List.prod_cons,List.sum_cons]
    let t := (qs.map (fun q => 1-q)).prod
    have hl' : -1 ≤ t := hl
    have hu' : t ≤ 1 := hu
    have hlo' : 1-qs.sum ≤ t := hlo
    have hqlo : -1 ≤ 1-q := by grind
    have hqhi : 1-q ≤ 1 := by grind
    have hprodlo : -1 ≤ (1-q)*t := by
      by_cases h : 0 ≤ 1-q
      · have hh := Rat.mul_le_mul_of_nonneg_left hl' h
        grind
      · have hn : 0 ≤ -(1-q) := by grind
        have hh := Rat.mul_le_mul_of_nonneg_left hu' hn
        grind
    have hprodhi : (1-q)*t ≤ 1 := by
      by_cases h : 0 ≤ 1-q
      · have hh := Rat.mul_le_mul_of_nonneg_left hu' h
        grind
      · have hn : 0 ≤ -(1-q) := by grind
        have hh := Rat.mul_le_mul_of_nonneg_left hl' hn
        grind
    have hqt := Rat.mul_nonneg hp.1 (show 0 ≤ 1-t by grind)
    change -1 ≤ (1-q)*t ∧ (1-q)*t ≤ 1 ∧ 1-(q+qs.sum) ≤ (1-q)*t
    exact ⟨hprodlo,hprodhi,by grind⟩

/-- Remainder remains nonnegative even with some odds greater than 1. -/
theorem signed_remainder (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) :
    0 ≤ (qs.map (fun q => 1-s*q)).prod-1+s*qs.sum ∧
    (qs.map (fun q => 1-s*q)).prod-1+s*qs.sum ≤ s*qs.sum := by
  have hsums : ((qs.map (fun q => s*q)).sum) = s*qs.sum := by
    induction qs with
    | nil => simp
    | cons q qs ih =>
      simp only [List.map_cons,List.sum_cons]
      rw [ih (fun q h => hq q (by simp [h]))]
      grind
  have hq' : ∀ z ∈ qs.map (fun q => s*q), 0 ≤ z ∧ z ≤ 2 := by
    intro z hz
    obtain ⟨q,hqmem,rfl⟩ := List.mem_map.mp hz
    have hp := hq q hqmem
    exact ⟨Rat.mul_nonneg hs hp.1,
      Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hs' hp.1) (by grind)⟩
  obtain ⟨_,hu,hl⟩ := signed_product _ hq'
  simp only [List.map_map,Function.comp_def,hsums] at hu hl
  constructor <;> grind

#print axioms weight_partial
#print axioms leading_p1
#print axioms jacobi_diag
#print axioms jacobi_offdiag
#print axioms signed_product
#print axioms signed_remainder
end DesaiOddsAgent27
