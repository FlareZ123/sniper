import Std

/-! Arithmetic and finite aggregation certificates for the all-prime modular
line theorem. Geometry and finite-field interpolation are established in the
companion manuscript. No prime assumption is needed in these scalar lemmas. -/
namespace PrimeModular73

-- Use Int to make the nonnegative polynomial identity transparent.
theorem projection_gap_identity (p w t : Int) (hp : p = 2*w+t) :
  w*w + (p+1)*w*(p-w) + (p-w)*(p*w-p+w) - w*(p*p-p) =
  (w-1)*t*t + 2*t*w*w + 3*w*w := by
  subst p
  grind

theorem projection_gap (p w : Int) (hw : 1 ≤ w) (hp : 2*w ≤ p) :
    w*(p*p-p) <
      w*w+(p+1)*w*(p-w)+(p-w)*(p*w-p+w) := by
  let t := p-2*w
  have ht : 0 ≤ t := by omega
  have h : p = 2*w+t := by omega
  have hi := projection_gap_identity p w t h
  have h0 : 0 ≤ (w-1)*t*t := Int.mul_nonneg (Int.mul_nonneg (by omega) ht) ht
  have h1 : 0 ≤ 2*t*w*w := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) ht) (by omega)) (by omega)
  have h2 : 0 < 3*w*w := Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)
  omega

-- On each plane through a fixed line, B is other parallel weight,
-- q is total nonparallel weight divided by p. If q<w then B>=p-w.
theorem local_projection (p w B q : Int)
    (hw : 0 ≤ w) (hwp : w ≤ p) (hB : 0 ≤ B) (hq : 0 ≤ q)
    (h : q < w → p-w ≤ B) :
    w*(p-w) ≤ w*B+(p-w)*q := by
  by_cases hqw : q < w
  · have hb := Int.mul_le_mul_of_nonneg_left (h hqw) hw
    have hq' := Int.mul_nonneg (show 0 ≤ p-w by omega) hq
    omega
  · have hq' := Int.mul_le_mul_of_nonneg_left (show w ≤ q by omega) (show 0 ≤ p-w by omega)
    have hb := Int.mul_nonneg hw hB
    rw [Int.mul_comm (p-w) w] at hq'
    omega

theorem aggregate_projection (p w n Q B M : Int)
    (hw : 1 ≤ w) (hp : 2*w ≤ p)
    (hn : p+1 ≤ n) (hQ : p-w ≤ Q)
    (hM : w+B+p*Q ≤ M)
    (hB : n*w*(p-w) ≤ w*B+(p-w)*Q) :
    p*p-p < M := by
  have hw0 : 0 ≤ w := by omega
  have hpw0 : 0 ≤ p-w := by omega
  have hp0 : 0 ≤ p := by omega
  have hcoef : 0 ≤ p*w-p+w := by
    have h := Int.mul_nonneg hp0 (show 0 ≤ w-1 by omega)
    have he : p*(w-1) = p*w-p := by grind
    omega
  have hn' := Int.mul_le_mul_of_nonneg_right hn hw0
  have hn'' := Int.mul_le_mul_of_nonneg_right hn' hpw0
  have hQ' := Int.mul_le_mul_of_nonneg_right hQ hcoef
  have hM' := Int.mul_le_mul_of_nonneg_left hM hw0
  have hgap := projection_gap p w hw hp
  have hiden : w*(w+B+p*Q) = w*w+w*B+(p*w)*Q := by grind
  have hiden2 : Q*(p*w-p+w) = (p*w)*Q-(p-w)*Q := by grind
  rw [hiden] at hM'
  rw [hiden2] at hQ'
  have hlt : w*(p*p-p) < w*M := by omega
  by_cases h : p*p-p < M
  · exact h
  · have hh := Int.mul_le_mul_of_nonneg_left (show M ≤ p*p-p by omega) hw0
    omega

-- Sum the local inequalities over an arbitrary finite list. Entries are
-- the (B,q) pairs from the planes containing the distinguished line.
def sumB (xs : List (Int × Int)) : Int := (xs.map Prod.fst).sum
def sumQ (xs : List (Int × Int)) : Int := (xs.map Prod.snd).sum

theorem sum_projection (p w : Int) (xs : List (Int × Int))
    (h : ∀ a ∈ xs, w*(p-w) ≤ w*a.1+(p-w)*a.2) :
    (xs.length : Int)*w*(p-w) ≤ w*sumB xs+(p-w)*sumQ xs := by
  induction xs with
  | nil => simp [sumB, sumQ]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    simp [sumB, sumQ, Int.natCast_succ] at hs ⊢
    grind

theorem finite_projection (p w M : Int) (xs : List (Int × Int))
    (hw : 1 ≤ w) (hp : 2*w ≤ p)
    (hn : p+1 ≤ (xs.length : Int)) (hQ : p-w ≤ sumQ xs)
    (hM : w+sumB xs+p*sumQ xs ≤ M)
    (hB : ∀ a ∈ xs, 0 ≤ a.1)
    (hq : ∀ a ∈ xs, 0 ≤ a.2)
    (hlocal : ∀ a ∈ xs, a.2 < w → p-w ≤ a.1) :
    p*p-p < M := by
  apply aggregate_projection p w (xs.length : Int) (sumQ xs) (sumB xs) M hw hp hn hQ hM
  apply sum_projection p w xs
  intro a ha
  exact local_projection p w a.1 a.2 (by omega) (by omega) (hB a ha) (hq a ha) (hlocal a ha)

-- If every point on a line has modular weight >=2p, the usual fixed-line
-- bound contradicts M<=p²-p and line weight<=p-1.
theorem no_high_only (p w M : Int) (hp : 1 ≤ p) (hw : w ≤ p-1)
    (hM : M ≤ p*p-p) (hline : 2*p*p ≤ M+(p-1)*w) : False := by
  have h := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ p-1 by omega)
  have h' : (p-1)*(p-1) = p*p-2*p+1 := by grind
  have h2 : (p-1)*w ≤ p*p-2*p+1 := by rw [← h']; exact h
  have h3 : 2*p*p = 2*(p*p) := by grind
  rw [h3] at hline
  omega

-- Projective dual extension has mass below p^2; a nonempty p-divisible
-- point multiset with no empty projective line would violate double counting.
theorem dual_mass_gap (p M r : Int) (hp : 1 ≤ p)
    (hM : M ≤ p*p-p) (hr : r ≤ p-1) : M+r < p*p := by omega

theorem empty_projective_line (p M : Int) (hp : 1 ≤ p) (hM : M < p*p)
    (hcount : p*(p*p+p+1) ≤ (p+1)*M) : False := by
  have h := Int.mul_le_mul_of_nonneg_left (show M ≤ p*p by omega) (show 0 ≤ p+1 by omega)
  have he : p*(p*p+p+1) = (p+1)*(p*p)+p := by grind
  rw [he] at hcount
  omega

theorem empty_parallel_line (p M : Int) (hM : M < p*p) (hcount : p*p ≤ M) : False := by omega

-- The all-prime pure partition consequence. If the total count is below
-- 3p^2-3p+1, the quotient hole budget cannot support two regular components.
theorem two_regular_components (p ell N₁ N₂ : Int)
    (hp : 1 ≤ p) (he : ell ≤ 2*p-2)
    (h₁ : p*p-p+1 ≤ N₁) (h₂ : p*p-p+1 ≤ N₂)
    (hhole : N₁+N₂ ≤ p*ell) : False := by
  have h := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ p by omega)
  have hi : p*(2*p-2) = 2*(p*p)-2*p := by grind
  rw [hi] at h
  omega

theorem empty_slice (p A ell : Int)
    (hp : 1 ≤ p) (he : ell ≤ 2*p-2) (hA : A = p*p-ell)
    (h : A ≤ (p-1)*(p-1)) : False := by
  have hi : (p-1)*(p-1) = p*p-2*p+1 := by grind
  rw [hi] at h
  omega

#print axioms projection_gap_identity
#print axioms projection_gap
#print axioms local_projection
#print axioms aggregate_projection
#print axioms sum_projection
#print axioms finite_projection
#print axioms no_high_only
#print axioms dual_mass_gap
#print axioms empty_projective_line
#print axioms empty_parallel_line
#print axioms two_regular_components
#print axioms empty_slice
end PrimeModular73
