import Std

/-! Scalar arithmetic for the log-concavity of a binomial row plus
nonnegative shift-one rows, and its application to Z/(p^h q).
The uniform-subset deletion identity is modeled by its exact rational
linear equations.  Counting subsets, the divisor-class decomposition,
and interval coverage are justified in the accompanying manuscript. -/
namespace ShiftOne17

-- Delete a uniform subset of size 0,1,2 from a uniform k-subset.
-- P_j is the probability that the original k-subset contains j marked positions.
-- g0,g1,g2 are D times the normalized adjacent coefficients of a shifted row.
theorem deletionCurvature (k p0 p1 p2 g0 g1 g2 : Rat)
    (h0 : k*g0 = k*(k-1)*p0+2*(k-1)*p1+2*p2)
    (h1 : g1 = k*p0+p1) (h2 : g2 = (k+1)*p0) :
    k*(g0+g2-2*g1) = 2*(p2-p1) := by grind

-- For z>=3, k>=3, B>=k-1 use a=z-1,b=k-1,c=B-k+3.
-- The product of the hypergeometric probability ratios P1/P2 and P3/P2
-- is 2(a-1)(b-1)(c-1)/(3abc), which is at least 1/12.
theorem ratioProduct (a b c : Rat) (ha : 2 <= a) (hb : 2 <= b) (hc : 2 <= c) :
    a*b*c <= 8*(a-1)*(b-1)*(c-1) := by
  have ha0 : 0 <= a := by grind
  have hb0 : 0 <= b := by grind
  have hc0 : 0 <= c := by grind
  have h1 : a <= 2*(a-1) := by grind
  have h2 : b <= 2*(b-1) := by grind
  have h3 : c <= 2*(c-1) := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 hb0
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= 2*(a-1) by grind)
  have h6 : a*b <= 4*(a-1)*(b-1) := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_right h6 hc0
  have h8 := Rat.mul_le_mul_of_nonneg_left h3 (show 0 <= 4*(a-1)*(b-1) by
    have := Rat.mul_nonneg (show 0 <= 4*(a-1) by grind) (show 0 <= b-1 by grind)
    grind)
  grind

theorem oneRatioLarge (r1 r3 : Rat) (h1 : 0 <= r1) (h3 : 0 <= r3)
    (hp : (1:Rat)/12 <= r1*r3) : (1:Rat)/4 <= r1 ∨ (1:Rat)/4 <= r3 := by
  by_cases hn : (1:Rat)/4 <= r1
  · exact Or.inl hn
  · by_cases hm : (1:Rat)/4 <= r3
    · exact Or.inr hm
    · have h4 : r1 <= (1:Rat)/4 := by grind
      have h5 : r3 <= (1:Rat)/4 := by grind
      have h6 := Rat.mul_le_mul_of_nonneg_right h4 h3
      have h7 := Rat.mul_le_mul_of_nonneg_left h5 (show 0 <= (1:Rat)/4 by grind)
      grind

theorem probTwoUpper (p1 p2 p3 : Rat) (h1 : 0 <= p1) (h3 : 0 <= p3)
    (hs : p1+p2+p3 <= 1) (hr : p2/4 <= p1 ∨ p2/4 <= p3) :
    p2 <= (4:Rat)/5 := by grind

-- Boundary: only two marked positions; probability of selecting both is
-- k(k-1)/(M(M-1)), at most 1/4 for M>=2k.
theorem twoMarked (M k : Rat) (hk : 1 <= k) (hm : 2*k <= M) :
    4*k*(k-1) <= M*(M-1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hm (show 0 <= M-1 by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show 2*(k-1) <= M-1 by grind)
    (show 0 <= 2*k by grind)
  grind

-- Boundary: B=k-2, z>=k+2; P3/P2=(z-2)(k-2)/3 >= 1.
theorem allUnmarkedUsed (z k : Rat) (hk : 3 <= k) (hz : k+2 <= z) :
    3 <= (z-2)*(k-2) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right (show 3 <= z-2 by grind) (show 0 <= k-2 by grind)
  grind

-- The coefficient test at k=2: f_1=1+w, f_2=1+2wu, f_3=1+3wv.
theorem secondIndex (w u v : Rat) (hw : 0 <= w) (hW : 2*w <= 1)
    (hu : 0 <= u) (hv : v <= u) :
    2*(1+w)*(1+3*w*v) <= 3*(1+2*w*u)*(1+2*w*u) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hv (show 0 <= 3*w by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show 1+3*w*v <= 1+3*w*u by grind)
    (show 0 <= 2*(1+w) by grind)
  have h3 := Rat.mul_nonneg hw hu
  have h4 := Rat.mul_nonneg (show 0 <= w*u by grind) (show 0 <= 1-w by grind)
  have h5 := Rat.mul_nonneg (show 0 <= w*u by grind) (show 0 <= w*u by grind)
  grind

-- At k=1 the graph-free coefficient bound is sufficient.
theorem firstIndex (D C i2 : Rat) (hD : 1 <= D) (hC : 0 <= C)
    (hi : 2*i2 <= D*(D-1)+2*C*(D-1)) : i2 < (D+C)*(D+C) := by
  have h1 := Rat.mul_nonneg (show 0 <= D by grind) (show 0 <= D by grind)
  have h2 := Rat.mul_nonneg (show 0 <= D by grind) hC
  have h3 := Rat.mul_nonneg hC hC
  grind

-- AM-GM in division-free form.
theorem meanSquare (a b : Rat) : 4*a*b <= (a+b)*(a+b) := by
  by_cases h : a <= b
  · have := Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= b-a by grind)
    grind
  · have := Rat.mul_nonneg (show 0 <= a-b by grind) (show 0 <= a-b by grind)
    grind

-- For k>=3 and M>=2k the factor (1+2/(5k))^2 * k/(k+1) is <1.
theorem largePopulationMargin (k : Rat) (hk : 1 <= k) :
    (5*k+2)*(5*k+2) < 25*k*(k+1) := by grind

-- For M<2k we have h<=k; (1+1/(2k))^2 times the binomial margin is <1.
theorem smallPopulationMargin (k h : Rat) (hk : 1 <= k) (hh : h <= k) :
    h*(2*k+1)*(2*k+1) < 4*k*(k+1)*(h+1) := by
  have hp := Rat.mul_nonneg (show 0 <= k by grind) (show 0 <= k by grind)
  grind

-- Linear averaging of the rowwise curvature bound.
theorem weightedCurvature (rows : List (Rat × Rat)) (B : Rat)
    (h : ∀ q ∈ rows, 0 <= q.1 ∧ q.2 <= B) :
    (rows.map (fun q => q.1*q.2)).sum <= B*(rows.map Prod.fst).sum := by
  induction rows with
  | nil => simp
  | cons q qs ih =>
    have hq := h q (by simp)
    have hqs : ∀ r ∈ qs, 0 <= r.1 ∧ r.2 <= B := by
      intro r hr
      exact h r (by simp [hr])
    have ht := ih hqs
    have hq' := Rat.mul_le_mul_of_nonneg_left hq.2 hq.1
    simp only [List.map_cons, List.sum_cons]
    grind

-- The mass gate 2(N-D)<=D for p^h q.  P is p^(h-1), L=S-D.
theorem massGateOddRepeated (p q P L : Rat) (hp : 3 <= p) (hq : 2 <= q)
    (hP : p <= P) (hL : L <= P+q-1) :
    3*L <= P*(p+q-1)+2 := by
  have h1 := Rat.mul_nonneg (show 0 <= P by grind) (show 0 <= p-3 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= P-3 by grind) (show 0 <= q-1 by grind)
  grind

theorem massGateEvenRepeated (q P L : Rat) (hq : 3 <= q) (hP : 4 <= P)
    (hL : L <= P+q-1) : 3*L <= P*(q+1)+2 := by
  have h1 := Rat.mul_nonneg (show 0 <= P-4 by grind) (show 0 <= q-2 by grind)
  grind

theorem massGateEvenSquare (q L : Rat) (hq : 5 <= q) (hL : L <= 4) :
    3*L <= 2*(q+1)+2 := by grind

-- Maximum high branch cannot exceed the last low branch (even h, then odd h).
theorem highBelowLowEven (p q P : Rat) (hp : 2 <= p) (hq : 2 <= q) (hP : 1 <= P) :
    1 <= (q-1)*(p-1)*P := by
  have h1 := Rat.mul_le_mul_of_nonneg_right (show 1 <= q-1 by grind) (show 0 <= p-1 by grind)
  have h2 : 1 <= (q-1)*(p-1) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 <= P by grind)
  grind

theorem highBelowLowOdd (p q P : Rat) (hp : 2 <= p) (hq : 2 <= q) (hP : 1 <= P) :
    1 <= q*(p-1)*P := by
  have h1 := Rat.mul_le_mul_of_nonneg_right (show 1 <= q by grind) (show 0 <= p-1 by grind)
  have h2 : 1 <= q*(p-1) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 <= P by grind)
  grind

-- Sharp asymptotic mass threshold: t^D+C*x fails at index two exactly
-- when D(D+1) < 2C(D-2), for D>=3 (division-free identity).
theorem sharpThresholdIdentity (D C : Rat) :
    3*D*(D-1)-2*(D+C)*(D-2) = D*(D+1)-2*C*(D-2) := by grind

#print axioms deletionCurvature
#print axioms ratioProduct
#print axioms oneRatioLarge
#print axioms probTwoUpper
#print axioms twoMarked
#print axioms allUnmarkedUsed
#print axioms secondIndex
#print axioms firstIndex
#print axioms meanSquare
#print axioms largePopulationMargin
#print axioms smallPopulationMargin
#print axioms weightedCurvature
#print axioms massGateOddRepeated
#print axioms massGateEvenRepeated
#print axioms massGateEvenSquare
#print axioms highBelowLowEven
#print axioms highBelowLowOdd
#print axioms sharpThresholdIdentity
end ShiftOne17
