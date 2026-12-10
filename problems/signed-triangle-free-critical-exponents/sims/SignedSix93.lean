import Std
namespace SignedSix93

-- Multiplying the integer matrix below by 1/14 gives an orthogonal matrix.
def row : Fin 6 → Fin 6 → Int := fun i j =>
  if i.val / 2 == j.val / 2 then
    if i == j then 13 else -1
  else if (i.val / 2 + 1) % 3 == j.val / 2 then 3 else -2

def dot (i j : Fin 6) : Int := (List.ofFn (fun k : Fin 6 => row i k * row j k)).sum

theorem orthogonal : ∀ i j : Fin 6, dot i j = if i = j then 196 else 0 := by decide

theorem row_sum : ∀ i : Fin 6, (List.ofFn (row i)).sum = 14 := by decide

def count (i : Fin 6) (a : Int) : Nat := ((List.ofFn (row i)).filter (· == a)).length

theorem counts : ∀ i : Fin 6, count i 13 = 1 ∧ count i (-1) = 1 ∧ count i 3 = 2 ∧ count i (-2) = 2 := by decide

-- Exact rational isolating intervals for the positive 17th roots of n^18.
theorem root13 : (15117132 : Nat)^17 < 13^18 * 1000000^17 ∧ 13^18 * 1000000^17 < 15117133^17 := by decide

theorem root3 : (3200274 : Nat)^17 < 3^18 * 1000000^17 ∧ 3^18 * 1000000^17 < 3200275^17 := by decide

theorem root2 : (2083232 : Nat)^17 < 2^18 * 1000000^17 ∧ 2^18 * 1000000^17 < 2083233^17 := by decide

theorem root14 : (16351113 : Nat)^17 < 14^18 * 1000000^17 ∧ 14^18 * 1000000^17 < 16351114^17 := by decide

theorem strict_margin : (15117132 : Nat) + 2*3200274 > 2*2083233 + 1000000 + 16351114 := by decide

-- An independent integer certificate for the derivative at p=1.
theorem derivative_integer : (13 : Nat)^13 * 3^6 > 2^4 * 14^14 := by decide

-- Orthogonal block-circulant family: rational arithmetic of all dot products.
theorem dot_family (a b c d : Rat) (h1 : a+d=1) (h2 : b-c=d)
    (h3 : 2*b*c=d*(1-2*d)) :
    a*a+d*d+2*b*b+2*c*c=1 ∧
    -2*a*d+2*b*b+2*c*c=0 ∧
    (a-d)*(b-c)-2*b*c=0 ∧ a-d+2*b-2*c=1 := by
  grind

-- Reusable signed-square residual gap: the analytic proof supplies the
-- positive/negative edge masses, normalized ||x||^2=1, and Cauchy bound.
theorem residual_gap (η n Q P₁ P₂ N₁ N₂ : Rat)
    (hη : 0 < η) (hη1 : η ≤ 1) (hn : 1 ≤ n)
    (hP₁ : 0 ≤ P₁) (hP₂ : 0 ≤ P₂)
    (hQ : Q=1-N₂+P₂) (hbudget : P₂+N₂ ≤ 1)
    (hpsd : N₁ ≤ 1+P₁) (hneg : N₂ ≤ (1-η)*N₁)
    (hcs : P₁*P₁ ≤ (n-1)*P₂) : η*η ≤ 2*n*Q := by
  have hQ2 : 2*P₂ ≤ Q := by grind
  have hQ0 : 0 ≤ Q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hpsd (show 0 ≤ 1-η by grind)
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hη) hP₁
  have hlow : η-P₁ ≤ Q := by grind
  by_cases hgood : η*η ≤ 2*n*Q
  · exact hgood
  have hbad : 2*n*Q < η*η := by grind
  have hn0 : 0 ≤ n := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left hQ2 hn0
  have h4 := Rat.mul_nonneg hP₂ (show 0 ≤ (1 : Rat) by decide)
  have hPsmall : 4*P₁*P₁ < η*η := by grind
  have hsum : 0 < η+2*P₁ := by grind
  have hPlt : 2*P₁ < η := by
    by_cases hgood : 2*P₁ < η
    · exact hgood
    have hge : η ≤ 2*P₁ := by grind
    have h5 := Rat.mul_nonneg (show 0 ≤ 2*P₁-η by grind) (Rat.le_of_lt hsum)
    grind
  have h6 := Rat.mul_le_mul_of_nonneg_right hn hQ0
  have h7 := Rat.mul_le_mul_of_nonneg_left hη1 (Rat.le_of_lt hη)
  grind

-- Cross-block Cauchy estimate, in squared coordinates.  This is the
-- arithmetic core of the near-unit-edge congruence induction.
theorem block_lower (X Y A D C c : Rat) (hX : 0 ≤ X) (hY : 0 ≤ Y)
    (hc : 0 ≤ c) (hA : X ≤ A) (hD : c*Y ≤ D) (hC : 4*C*C ≤ c*X*Y) :
    X+c*Y ≤ 2*(A+D+2*C) := by
  have hcy := Rat.mul_nonneg hc hY
  have hsq : 0 ≤ (X-c*Y)*(X-c*Y) := by
    by_cases h : 0 ≤ X-c*Y
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(X-c*Y) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have hsum : 0 ≤ X+c*Y := by grind
  have hcross : 0 ≤ X+c*Y+4*C := by
    by_cases h : 0 ≤ X+c*Y+4*C
    · exact h
    have hlt : 0 < -(X+c*Y+4*C) := by grind
    have hlt2 : 0 < X+c*Y-4*C := by grind
    have hprod := Rat.mul_pos hlt hlt2
    grind
  grind

-- Constants in the explicit threshold induction, without real roots.
-- q is c_previous, h = q/(128 n), eta=h^2, c_new=eta^2/(4n).
theorem induction_constants (n q h eta c eps : Rat)
    (hn : 2 ≤ n) (hq : 0 < q) (hq1 : q ≤ 1) (hh : 0 < h)
    (hhdef : 128*n*h=q) (he : eta=h*h) (hcdef : 4*n*c=eta*eta)
    (heps : n*eps=c) : 0 < c ∧ c ≤ q/2 ∧ eta ≤ 1/2 ∧ 0 < eps ∧ eps ≤ 1/2 := by
  have hn0 : 0 ≤ n := by grind
  have hnpos : 0 < n := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hn (Rat.le_of_lt hh)
  have hle : h ≤ 1/2 := by grind
  have hepos : 0 < eta := by
    rw [he]; exact Rat.mul_pos hh hh
  have h2 := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hh)
  have heh : eta ≤ h := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt hepos)
  have h4 := Rat.mul_le_mul_of_nonneg_right hn (Rat.le_of_lt hh)
  have hcpos : 0 < c := by
    by_cases hc : 0 < c
    · exact hc
    have hc' : 0 ≤ -c := by grind
    have h5 := Rat.mul_nonneg hn0 hc'
    have h6 := Rat.mul_pos hepos hepos
    grind
  have hc0 := Rat.le_of_lt hcpos
  have h5 := Rat.mul_le_mul_of_nonneg_right hn hc0
  have h6 := Rat.mul_le_mul_of_nonneg_left (show eta ≤ 1 by grind) (Rat.le_of_lt hepos)
  have h7 : 0 < eps := by
    by_cases h : 0 < eps
    · exact h
    have h' : 0 ≤ -eps := by grind
    have := Rat.mul_nonneg hn0 h'
    grind
  have h8 := Rat.mul_le_mul_of_nonneg_right hn (Rat.le_of_lt h7)
  grind

#print axioms orthogonal
#print axioms row_sum
#print axioms counts
#print axioms root13
#print axioms root3
#print axioms root2
#print axioms root14
#print axioms strict_margin
#print axioms derivative_integer
#print axioms dot_family
#print axioms residual_gap
#print axioms block_lower
#print axioms induction_constants
end SignedSix93
