import Std
namespace FiskShiftFour103

-- The two-colour deletion multiplier, with denominators cleared.
theorem deletion_multiplier (i j b : Int) :
    2*(2*i+1)*(b-i*(i+1)) + 2*(2*j+1)*(b-j*(j+1)) =
    (i+j+1)*(4*b-4*(i+j)^2-2*(i+j)+12*i*j) := by
  grind

-- Uniform deletion of one labelled item preserves the normalized
-- two-colour cross-pair count. This is the numerator identity.
theorem deletion_pair_count (i j : Int) :
    i*(i-1)*j+j*i*(j-1)=i*j*(i+j-2) := by
  grind

def W (l : List (Int × Int)) : Int :=
  (l.map Prod.fst).sum
def M (l : List (Int × Int)) : Int :=
  (l.map fun a => a.1*a.2).sum
def Q (l : List (Int × Int)) : Int :=
  (l.map fun a => a.1*a.2^2).sum
def D (l : List (Int × Int)) (z : Int) : Int :=
  (l.map fun a => a.1*(a.2-z)^2).sum

theorem D_expansion (l : List (Int × Int)) (z : Int) :
    D l z = Q l - 2*z*M l + z^2*W l := by
  induction l with
  | nil => simp [D,Q,M,W]
  | cons a l ih =>
    simp only [D,Q,M,W,List.map_cons,List.sum_cons] at *
    grind

theorem D_nonneg (l : List (Int × Int))
    (h : ∀ a ∈ l, 0 ≤ a.1) (z : Int) : 0 ≤ D l z := by
  induction l with
  | nil => simp [D]
  | cons a l ih =>
    have ha : 0 ≤ a.1 := h a (by simp)
    have hl : ∀ b ∈ l, 0 ≤ b.1 := by
      intro b hb
      exact h b (by simp [hb])
    have hd := ih hl
    have hs : 0 ≤ (a.2-z)*(a.2-z) := by
      by_cases hsg : 0 ≤ a.2-z
      · exact Int.mul_nonneg hsg hsg
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have hsq : (a.2-z)^2 = (a.2-z)*(a.2-z) := by grind
    have hh : 0 ≤ a.1*(a.2-z)^2 := by
      rw [hsq]
      exact Int.mul_nonneg ha hs
    simp only [D,List.map_cons,List.sum_cons] at *
    omega

theorem moment_cauchy (l : List (Int × Int))
    (h : ∀ a ∈ l, 0 ≤ a.1) : 0 ≤ W l*Q l - (M l)^2 := by
  induction l with
  | nil => simp [W,M,Q]
  | cons a l ih =>
    have ha : 0 ≤ a.1 := h a (by simp)
    have hl : ∀ b ∈ l, 0 ≤ b.1 := by
      intro b hb
      exact h b (by simp [hb])
    have hc := ih hl
    have hd := D_nonneg l hl a.2
    have hex := D_expansion l a.2
    have hp : 0 ≤ a.1*D l a.2 := Int.mul_nonneg ha hd
    have eq : W (a::l)*Q (a::l) - (M (a::l))^2 =
        W l*Q l - (M l)^2 + a.1*D l a.2 := by
      rw [hex]
      simp only [W,Q,M,List.map_cons,List.sum_cons]
      grind
    rw [eq]
    omega

-- When deletion tilts by c+d*v, its normalized cross-pair expectation
-- increases. The variables are the total weight and first two moments.
theorem tilt_increases (A B C c d : Int) (h : 0 ≤ A*C-B^2)
    (hd : 0 ≤ d) :
    0 ≤ A*(c*B+d*C)-B*(c*A+d*B) := by
  have hp := Int.mul_nonneg hd h
  have eq : A*(c*B+d*C)-B*(c*A+d*B)=d*(A*C-B^2) := by grind
  rw [eq]
  exact hp

-- Monotonic normalized pair moment + decreasing threshold implies strict
-- propagation of a nonnegative coefficient. No division in the statement.
theorem sign_propagation (k A A1 B B1 : Int)
    (hk : 2 ≤ k) (hA : 0 < A) (hA1 : 0 < A1)
    (hmon : (k-1)*B1*A ≥ (k+1)*B*A1)
    (hpos : 12*B ≥ k*(2*k-1)*A) :
    12*B1 > (k+1)*(2*k+1)*A1 := by
  have h1 : 12*((k-1)*B1*A) ≥ 12*((k+1)*B*A1) := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right hpos (Int.mul_nonneg (show 0 ≤ k+1 by omega) (Int.le_of_lt hA1))
  have gap : 0 < (k+1)*A*A1 := Int.mul_pos (Int.mul_pos (show 0 < k+1 by omega) hA) hA1
  have eq : k*(2*k-1)*A*((k+1)*A1) -
      ((k+1)*(2*k+1)*A1)*((k-1)*A) = (k+1)*A*A1 := by grind
  apply Int.lt_of_not_ge
  intro hn
  have h3 := Int.mul_le_mul_of_nonneg_right (show 12*B1 ≤ (k+1)*(2*k+1)*A1 by omega)
    (Int.mul_nonneg (show 0 ≤ k-1 by omega) (Int.le_of_lt hA))
  have e1 : 12*((k-1)*B1*A)=12*B1*((k-1)*A) := by grind
  have e2 : 12*((k+1)*B*A1)=12*B*((k+1)*A1) := by grind
  rw [e1,e2] at h1
  omega

#print axioms deletion_multiplier
#print axioms deletion_pair_count
#print axioms D_expansion
#print axioms D_nonneg
#print axioms moment_cauchy
#print axioms tilt_increases
#print axioms sign_propagation
end FiskShiftFour103
