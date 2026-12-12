import Std
namespace StrictNef21

-- h=F.H, a=F.A, b=A.H, q=H^2, s=A^2, z=length(Z).
-- Hodge's inequality is supplied after clearing h^2; the Chern-class
-- equation and the putative destabilizing slope force a contradiction.
theorem no_positive_degree_destabilizer (h a b q n s z : Int)
    (hh : 0 < h) (ha : 0 < a) (hq : 0 < q) (hz : 0 ≤ z)
    (hslope : 2*b ≤ n*h) (hc : s=n*a+z)
    (hHodge : s*h*h ≤ 2*a*b*h-a*a*q) : False := by
  have hz' : 0 ≤ z*h*h := Int.mul_nonneg (Int.mul_nonneg hz (Int.le_of_lt hh)) (Int.le_of_lt hh)
  have hs : s*h*h = n*a*h*h+z*h*h := by rw [hc, Int.add_mul, Int.add_mul]
  have hmult := Int.mul_le_mul_of_nonneg_right hslope (Int.mul_nonneg (Int.le_of_lt ha) (Int.le_of_lt hh))
  have hleft : 2*b*(a*h)=2*a*b*h := by ac_rfl
  have hright : n*h*(a*h)=n*a*h*h := by ac_rfl
  rw [hleft,hright] at hmult
  have hpos : 0 < a*a*q := Int.mul_pos (Int.mul_pos ha ha) hq
  omega

-- Absolute values cannot decrease an intersection quadratic form with
-- nonnegative off-diagonal entries; the diagonal contribution is unchanged.
def iabs (a : Int) : Int := (a.natAbs : Int)

theorem abs_mul (a b : Int) : a*b ≤ iabs a * iabs b := by
  have h : a*b ≤ ((a*b).natAbs : Int) := Int.le_natAbs
  simpa [iabs, Int.natAbs_mul, Int.natCast_mul] using h

theorem abs_square (a : Int) : iabs a*iabs a=a*a := by
  have h : 0 ≤ a*a := by
    by_cases h : 0 ≤ a
    · exact Int.mul_nonneg h h
    · have hp : 0 ≤ -a := by omega
      have hh := Int.mul_nonneg hp hp
      rw [Int.neg_mul, Int.mul_neg, Int.neg_neg] at hh
      exact hh
  have he := Int.natAbs_of_nonneg h
  rw [Int.natAbs_mul,Int.natCast_mul] at he
  exact he

theorem sum_map_le {A : Type} (l : List A) (f g : A → Int)
    (h : ∀ a ∈ l, f a ≤ g a) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons,List.sum_cons]
    omega

def quadratic {k : Nat} (M : Fin k → Fin k → Int) (v : Fin k → Int) : Int :=
  ((List.finRange k).map (fun i => ((List.finRange k).map (fun j => M i j*v i*v j)).sum)).sum

theorem quadratic_abs {k : Nat} (M : Fin k → Fin k → Int) (v : Fin k → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) :
    quadratic M v ≤ quadratic M (fun i => iabs (v i)) := by
  unfold quadratic
  apply sum_map_le
  intro i _
  apply sum_map_le
  intro j _
  by_cases h : i=j
  · subst j
    rw [Int.mul_assoc,Int.mul_assoc,abs_square]
    exact Int.le_refl _
  · have hh := Int.mul_le_mul_of_nonneg_left (abs_mul (v i) (v j)) (hoff i j h)
    simpa [Int.mul_assoc] using hh

-- Singular negative-semidefinite intersection matrix with a nonzero
-- rational kernel vector: absolute values preserve isotropy and effectivity.
theorem abs_kernel_isotropic {k : Nat} (M : Fin k → Fin k → Int) (v : Fin k → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) (hneg : ∀ x, quadratic M x ≤ 0)
    (hzero : quadratic M v=0) (hnonzero : ∃ i, v i ≠ 0) :
    quadratic M (fun i => iabs (v i))=0 ∧
      (∀ i, 0 ≤ iabs (v i)) ∧ ∃ i, 0 < iabs (v i) := by
  have h1 := quadratic_abs M v hoff
  have h2 := hneg (fun i => iabs (v i))
  refine ⟨by omega, fun i => by simp [iabs], ?_⟩
  obtain ⟨i,hi⟩ := hnonzero
  refine ⟨i,?_⟩
  have he : v i = (v i).natAbs ∨ v i = -(↑(v i).natAbs : Int) := Int.natAbs_eq_iff.mp rfl
  rcases he with he | he <;> unfold iabs <;> omega

-- A difference of critical divisors in a negative-definite null-curve span
-- cannot be a nonzero square-zero class. The exact numerical bridge is stated
-- without assuming positivity of the original divisor difference.
theorem null_difference_zero {k : Nat} (M : Fin k → Fin k → Int) (x y : Fin k → Int)
    (hdef : ∀ v, (∃ i, v i ≠ 0) → quadratic M v < 0)
    (hiso : quadratic M (fun i => x i-y i)=0) : x=y := by
  funext i
  by_cases h : x i = y i
  · exact h
  · have hh := hdef (fun j => x j-y j) ⟨i,by omega⟩
    omega

-- A simple arithmetic consequence of uniqueness of the determinant's
-- numerical degree (positive ample degree of F).
theorem unique_exponent (h n m : Int) (hh : 0 < h) (he : n*h=m*h) : n=m := by
  have h1 : (n-m)*h=0 := by rw [Int.sub_mul,he,Int.sub_self]
  rcases Int.mul_eq_zero.mp h1 with h0 | h0 <;> omega

#print axioms no_positive_degree_destabilizer
#print axioms abs_mul
#print axioms abs_square
#print axioms quadratic_abs
#print axioms abs_kernel_isotropic
#print axioms null_difference_zero
#print axioms unique_exponent
end StrictNef21
