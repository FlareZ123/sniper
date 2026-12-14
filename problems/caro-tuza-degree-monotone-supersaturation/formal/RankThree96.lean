import Lean
namespace RankThree96

-- The cubic estimate in the neighborhood stability inequality.
theorem degreeCubic (n d : Int) (hd : 0 <= d) :
    12*n*d*d - 9*d*d*d <= 4*n*n*d := by
  have hs := Int.sq_nonneg (3*d-2*n)
  have hp := Int.mul_nonneg hd hs
  have he : d*((3*d-2*n)^2) = 4*n*n*d - 12*n*d*d + 9*d*d*d := by grind
  rw [he] at hp
  omega

-- Each missing cross edge is charged to its actual doubled-color incidence.
theorem oneDeletionLoss (D wi wj wl ai aj : Int)
    (hD : 1 <= D) (hi : ai <= wi) (hj : aj <= wj) (hl : 0 <= wl) :
    D*ai + D*aj + wl <= D*(wi+wj+wl) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hi (show 0 <= D by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hj (show 0 <= D by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hD hl
  simp at h3
  have he : D*(wi+wj+wl) = D*wi + D*wj + D*wl := by grind
  rw [he]
  omega

-- For fixed largest offset z, the product-minus-deletions expression
-- increases with L; with balanced other offsets it increases after the
-- first exceptional step (the latter has increment exactly -d).
def offsetValue (M u d z L c : Int) : Int :=
  M*M+(u-z-d+L)*M+z*z-(u+d)*z+L*(z-1)+c

theorem offsetMonotoneL (M u d z L L' c : Int)
    (h : L <= L') (hM : 0 <= M+z-1) :
    offsetValue M u d z L c <= offsetValue M u d z L' c := by
  have hp := Int.mul_nonneg (show 0 <= L'-L by omega) hM
  have he : offsetValue M u d z L' c - offsetValue M u d z L c =
      (L'-L)*(M+z-1) := by unfold offsetValue; grind
  omega

theorem offsetBalancedStep (M u d z L ell c : Int)
    (hMd : d <= M) (hd : 0 <= d) (hu : 0 <= u ∧ u <= 2)
    (hz : 1 <= z) (hL : -2 <= L) (hell : 2 <= ell) :
    offsetValue M u d z L c < offsetValue M u d (z+1) (L+ell) c := by
  have h1 := Int.mul_nonneg (show 0 <= ell-2 by omega) (show 0 <= M by omega)
  have h2 := Int.mul_nonneg (show 0 <= ell-2 by omega) (show 0 <= z by omega)
  have he : offsetValue M u d (z+1) (L+ell) c - offsetValue M u d z L c =
      (ell-2)*M+(M-d)+4*z+1-u+L+(ell-2)*z := by unfold offsetValue; grind
  omega

theorem exceptionalOffsetSteps (M d : Int) :
    offsetValue M 0 d 1 0 (-1) - offsetValue M 0 d 0 (-1) (-1) = -d ∧
    offsetValue M 2 d 2 (-1) (-1) - offsetValue M 2 d 1 (-2) (-1) = -d := by
  unfold offsetValue; grind

-- Endpoint bounds, avoiding division entirely.
theorem surplusCoefficientBounds (k d : Int) (_hk : 2 <= k)
    (hd : 2 <= d) (hD : d <= 2*k+4) :
    d*(k+d+2)+4*k < d*(3*k+8) ∧
    d*(k+d+2)+2*k < d*(3*k+7) := by
  have hp := Int.mul_nonneg (show 0 <= d-2 by omega) (show 0 <= 2*k+4-d by omega)
  have he : (d-2)*(2*k+4-d) = d*(2*k+6-d)-4*k-8 := by grind
  rw [he] at hp
  have h1 : d*(3*k+8)-(d*(k+d+2)+4*k) = d*(2*k+6-d)-4*k := by grind
  have h2 : d*(3*k+7)-(d*(k+d+2)+2*k) = d*(2*k+6-d)-d-2*k := by grind
  omega

-- The three residue-specific, exact product lower bounds all rule out
-- t = k+d with d >= 2. These are the scalar inequalities used in the proof.
theorem surplusExcluded (k d M : Int) (hk : 2 <= k) (hd : 2 <= d)
    (hD : d <= 2*k+4) (hM : 3*k+9 <= M) :
    k*(M*M+M) < (k+d)*(M*M-(d+1)*M-d) ∧
    k*(M*M+2*M) < (k+d)*(M*M-(d+2)*M-(d+2)) ∧
    k*(M*M+3*M+2) < (k+d)*(M*M-(d+1)*M-2*(d+1)) := by
  obtain ⟨hb1,hb2⟩ := surplusCoefficientBounds k d hk hd hD
  let a := d*(k+d+2)+4*k
  let b := d*(k+d+2)+2*k
  have hM0 : 0 <= M := by omega
  have hd0 : 0 <= d := by omega
  have h1 := Int.mul_nonneg (show 0 <= d*(3*k+8)-a by dsimp [a]; omega) hM0
  have h2 := Int.mul_nonneg hd0 (show 0 <= M-(3*k+9) by omega)
  have h3 := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= 2*M-(6*k+18) by omega)
  have h4 := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= M-(3*k+7) by omega)
  have h5 := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= M-(k+d) by omega)
  have h6 := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= M-(3*k+8) by omega)
  have hb2' : b < d*(3*k+7) := hb2
  have ha1 : a < d*(3*k+8) := hb1
  have he1 : (k+d)*(M*M-(d+1)*M-d)-k*(M*M+M) =
      d*M*(M-(3*k+8)) + (d*(3*k+8)-a)*M + (d+2*k)*M-d*(k+d) := by dsimp [a]; grind
  have he2 : (k+d)*(M*M-(d+2)*M-(d+2))-k*(M*M+2*M) =
      d*M*(M-(3*k+9)) + (d*(3*k+8)-a)*M + d*M-b := by dsimp [a,b]; grind
  have he3 : (k+d)*(M*M-(d+1)*M-2*(d+1))-k*(M*M+3*M+2) =
      d*M*(M-(3*k+9)) + (d*(3*k+8)-a)*M + 2*d*M-2*b+2*d := by dsimp [a,b]; grind
  have h7 := Int.mul_nonneg h2 hM0
  have h8 : d*M*(M-(3*k+9)) = d*(M-(3*k+9))*M := by grind
  have h9 := Int.mul_nonneg h6 hM0
  have h10 : d*M*(M-(3*k+8)) = d*(M-(3*k+8))*M := by grind
  have h11 := Int.mul_nonneg (show 0 <= 2*k by omega) hM0
  have h12 : (d+2*k)*M-d*(k+d)=d*(M-(k+d))+2*k*M := by grind
  have h13 : 0 < 2*k*M := by
    exact Int.mul_pos (by omega) (by omega)
  have h14 : d*M-b > 0 := by
    have he : d*M-b = d*(M-(3*k+7))+(d*(3*k+7)-b) := by grind
    omega
  have h15 : 2*d*M-2*b+2*d > 0 := by
    have he : 2*d*M-2*b+2*d = 2*(d*M-b)+2*d := by grind
    omega
  rw [← h8] at h7
  rw [← h10] at h9
  constructor
  · omega
  constructor <;> omega

-- The actual weighted clique loss after strict degree confinement.
theorem defectCharge (k m E W : Int) (hk : 2 <= k)
    (hm : 0 <= m ∧ m <= 1) (hE : 0 <= E) (hW : W <= 3*m+2*E) :
    (k+m+E)*m+3*W <= (k+10)*(m+E) := by
  have hm' : m = 0 ∨ m = 1 := by omega
  rcases hm' with rfl | rfl
  · have h := Int.mul_nonneg (show 0 <= k+4 by omega) hE
    have he : (k+10)*E = (k+4)*E+6*E := by grind
    simp at hW ⊢
    rw [he]
    omega
  · have h := Int.mul_nonneg (show 0 <= k+3 by omega) hE
    have he : (k+10)*(1+E) = k+10+7*E+(k+3)*E := by grind
    rw [he]
    omega

-- Product bound for the untouched vertices in the three colors.
theorem untouchedProduct (M a b c : Int) (hM : 0 <= M)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (hs : a+b+c <= M) :
    M*M*(M-a-b-c) <= (M-a)*(M-b)*(M-c) := by
  have h1 := Int.mul_nonneg ha hb
  have h2 := Int.mul_nonneg h1 (show 0 <= M-c by omega)
  have h3 := Int.mul_nonneg (show 0 <= a+b by omega) hc
  have h4 := Int.mul_nonneg hM h3
  have he : (M-a)*(M-b)*(M-c)-M*M*(M-a-b-c) = a*b*(M-c)+M*((a+b)*c) := by grind
  omega

#print axioms degreeCubic
#print axioms oneDeletionLoss
#print axioms offsetMonotoneL
#print axioms offsetBalancedStep
#print axioms exceptionalOffsetSteps
#print axioms surplusCoefficientBounds
#print axioms surplusExcluded
#print axioms defectCharge
#print axioms untouchedProduct
end RankThree96
