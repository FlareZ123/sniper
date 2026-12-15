import Lean

namespace JointInteraction15

-- Independent elementary cross-pair orientation for the additive lemma.
theorem orientation (A B : Rat) (h : A+B=1) (hz : A*B=0) :
    (A=0 ∧ B=1) ∨ (A=1 ∧ B=0) := by
  by_cases ha : A=0
  · left; constructor <;> grind
  · right; constructor <;> grind

-- A top interaction carrying the simple-prime orbit already pays the
-- extra top-simple cost; otherwise a separate orbit pays it.
theorem mixed_top_extra (r k A : Int) (hr : 3 ≤ r) (hk : 2 ≤ k) (hA : 0 ≤ A) :
    (r-1)*A ≤ (r-2)*(A*k) := by
  have h1 := Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ k-2 by omega)
  have he : (r-2)*k-(r-1) = (r-2)*(k-2)+(r-3) := by grind
  have h2 := Int.mul_nonneg (show 0 ≤ (r-2)*k-(r-1) by omega) hA
  have he2 : ((r-2)*k-(r-1))*A = (r-2)*(A*k)-(r-1)*A := by grind
  omega

-- Two possibly overlapping interaction witnesses. A and B are the
-- totients of the maximal conductors H,K; t=q-1 and s=p-2.
def payment (A B t s : Int) : Int := min ((A-1)*B) ((A-1)*t+s*B)

theorem payment_dominates (A B t s : Int) (hA : s+1 ≤ A)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hB : t ≤ B) :
    (A-1)*t ≤ payment A B t s ∧ s*B ≤ payment A B t s := by
  have h0 : 0 ≤ A-1 := by omega
  have hB0 : 0 ≤ B := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hB h0
  have h2 := Int.mul_le_mul_of_nonneg_right (show s ≤ A-1 by omega) hB0
  have h3 := Int.mul_nonneg hs hB0
  have h4 := Int.mul_nonneg h0 ht
  unfold payment
  constructor
  · exact Int.le_min.mpr ⟨h1, by omega⟩
  · exact Int.le_min.mpr ⟨h2, by omega⟩

-- Grouping two disjoint witnesses with a shared projected pair does not
-- spend the one-per-pair baseline twice.
theorem two_fibres (x y active : Int) (ha : active ≤ 1) : x+y-active ≥ (x-1)+(y-1) := by omega

-- Explicit infinite 7*3^a*5^b family. E=3^a,F=5^b, A=phi(E),B=phi(F).
theorem family_common_top (E F A B : Int) (hE : 9 ≤ E) (hF : 3*E ≤ F)
    (hA : 3*A=2*E) (hB : 5*B=4*F) : 7*E+F-1 ≤ A*B := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 6 ≤ A by omega) (show 0 ≤ B by omega)
  omega

theorem family_separate_top (E F A B : Int) (hE : 9 ≤ E) (hF : 3*E ≤ F)
    (hA : 3*A=2*E) (hB : 5*B=4*F) : 7*E+F-1 ≤ 4*A+2*B+6*min A B := by
  have hab : A ≤ B := by omega
  rw [Int.min_eq_left hab]
  omega

-- No F-top: payment of K-1 suffices for all three allocation alternatives.
theorem family_no_f_top (E F K payment : Int) (hE : 9 ≤ E) (hF : 3*E ≤ F)
    (hk : 5*K ≤ F) (hp : K-1 ≤ payment) :
    7*E+F-1 ≤ (F-K)+7*(E-1)+7+payment ∧
    7*E+F-1 ≤ 7*(F-K)+(E-1)+7+payment ∧
    7*E+F-1 ≤ 6*(F-K)+6*(E-1)+1+payment := by omega

-- No E-top with F-top: the opposite top pays up to seven copies of each
-- collapsed E frequency, since the rank of the F-top orbit is large.
theorem family_opposite_payment (E F H B : Int) (hE : 9 ≤ E)
    (hF : 3*E ≤ F) (hH : 3*H ≤ E) (hB : 5*B=4*F) :
    7*(H-1) ≤ B := by omega

theorem family_no_e_top (E F H payment : Int) (hE : 9 ≤ E) (hF : 3*E ≤ F)
    (hH : 1 ≤ H) (hp : 7*(H-1) ≤ payment) :
    7*E+F-1 ≤ (E-H)+7*(F-1)+7+payment ∧
    7*E+F-1 ≤ 7*(E-H)+(F-1)+7+payment ∧
    7*E+F-1 ≤ 6*(E-H)+6*(F-1)+1+payment := by omega

-- Both earlier directed tests and the older joint bound are strict below T
-- in the stated comparison interval (not needed to prove exactness).
theorem family_old_bounds (E F A B M : Int) (hE : 81 ≤ E) (hF : 3*E ≤ F)
    (hF' : F < 9*E) (hA : 3*A=2*E) (hB : 5*B=4*F) (hM : 9*M=E) :
    4*A < 7*E+F-1 ∧ 2*B < 7*E+F-1 ∧
    7*E+F-1-(13*M-3) < 7*E+F-1 ∧
    F+4*A+12 < 7*E+F-1 ∧ E+2*B+26 < 7*E+F-1 := by omega

#print axioms orientation
#print axioms mixed_top_extra
#print axioms payment_dominates
#print axioms two_fibres
#print axioms family_common_top
#print axioms family_separate_top
#print axioms family_no_f_top
#print axioms family_opposite_payment
#print axioms family_no_e_top
#print axioms family_old_bounds

end JointInteraction15
