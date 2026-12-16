import Std

/-- In a high core with u>=3, small weights are all original low vertices.
    Here P is their total degree deficit, p their count, and m is the
    guaranteed v-deficit (min p (c-1)). -/
theorem low_large_small_count (c n e w P p G D : Nat)
    (hc : 3 <= c) (hs : 29*c+73 <= 21*n)
    (he : 5*w <= e) (hP : P <= 2*p)
    (hG : G+P+p <= 3*n+2+e+w)
    (hD : 3*n-c-1+e <= D+P) : 22*G <= 29*D := by omega

theorem low_large_many (c n e w P p G D : Nat)
    (hc : 3 <= c) (hn : 2*c+3 <= n) (hp : p+c+3 <= n)
    (he : 5*w <= e) (hP : P <= 2*p)
    (hG : G+P+c-1 <= 3*n+2+e+w)
    (hD : 3*n-c-1+e <= D+P) : 22*G <= 29*D := by omega

/-- Cap slack when s<c and the v-bound's baseline slack is negative.
    t=c-s.  The identity is over integers, avoiding truncated subtraction. -/
theorem low_small_factor (s t : Int) :
  (2*s+t-1)*(58*(s+t)-45*s-51)
  -(29*(2*s+t-1)-44*s)*2*(s-3)
  = -2*s*s+71*s*t+58*t*t+27*s+65*t-123 := by
  grind

theorem low_small_positive (s t : Int) (hs : 3 <= s) (ht : 1 <= t)
    (hsl : 13*s < 8*t+73) :
    0 <= -2*s*s+71*s*t+58*t*t+27*s+65*t-123 := by
  have hst : s <= 7*t := by omega
  have a : 2*s*s <= 14*s*t := by
    have h := Int.mul_le_mul_of_nonneg_left hst (show 0 <= 2*s by omega)
    calc
      2*s*s <= (2*s)*(7*t) := h
      _ = 14*s*t := by simp [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have b : 0 <= s*t := Int.mul_nonneg (by omega) (by omega)
  have d : 1 <= t*t := by
    have h := Int.mul_le_mul_of_nonneg_left ht (show 0 <= t by omega)
    simp at h
    omega
  have b' : 14*s*t <= 71*s*t := by
    have h := Int.mul_le_mul_of_nonneg_right (show (14:Int)<=71 by decide) b
    simpa [Int.mul_assoc] using h
  have a' : 58 <= 58*t*t := by
    have h := Int.mul_le_mul_of_nonneg_left d (show (0:Int)<=58 by decide)
    simpa [Int.mul_assoc] using h
  grind

/-- Two small diagonal exceptions where integrality matters. -/
theorem low_diagonal_four (X G D : Nat) (hx : 19 <= X)
    (hG : 7*G <= 8*X+7) (hD : X <= D+2) : 22*G <= 29*D := by
  by_cases h : 21 <= X
  · omega
  · have hs : X=19 ∨ X=20 := by omega
    rcases hs with rfl | rfl <;> omega

theorem low_diagonal_five (X G D : Nat) (hx : 23 <= X)
    (hG : 9*G <= 10*X+9) (hD : X <= D+3) : 22*G <= 29*D := by
  by_cases h : 24 <= X
  · omega
  · have hx' : X=23 := by omega
    subst X
    omega

/-- u=1, p<=c, t=c-p: either v-slack suffices, or both cap
    coefficients are nonnegative. -/
theorem low_one_split (s t : Nat) (hs : 3 <= s)
    (h : 21*s < 8*t+37) :
    15*s <= 29*t ∧ 45*s <= 58*t+7 := by omega

theorem low_one_v (s t G D : Nat) (h : 8*t+37 <= 21*s)
    (hG : G <= D+t+2) (hD : 2*t+3*s+1 <= D) : 22*G <= 29*D := by omega

/-- u=2, s>=4, p<=c, q high small weights. -/
theorem low_two_split (s t q : Nat) (hs : 4 <= s) (hq : 1 <= q)
    (h : 21*s+7*q < 8*t+66) :
    15*s <= 29*t ∧ 45*s <= 58*t+7 := by omega

theorem low_two_v (s t q G D : Nat) (h : 8*t+66 <= 21*s+7*q)
    (hG : G <= D+t+3) (hD : 2*t+3*s+q <= D) : 22*G <= 29*D := by omega

/-- Common factorization for the u=1 cap, and u=2 with q-1 excess. -/
theorem low_cap_factor (c s t : Int) :
  29*(c+s-1)*(3*s+2*t+1)-22*(2*s*(c+3*s+2*t-1)+(c+s-1))
  = (s+t)*(58*t+7-45*s)+(c-t-1)*(43*s+58*t+7) := by
  grind

/-- s=3, u=2, all vertices are high, q=p=c-t. -/
theorem low_two_s_three_factor (c t : Int) :
  29*(c+2)*(c+t+9)-22*(6*(2*c+t+7)+(c+2))
  = 29*c*c+33*c-446+(29*c-74)*t := by
  grind

theorem low_two_s_three_positive (c t : Int) (hc : 4 <= c) (ht : 0 <= t) :
    0 <= 29*c*c+33*c-446+(29*c-74)*t := by
  have h1 : 16 <= c*c := by
    have h := Int.mul_le_mul_of_nonneg_left hc (show 0 <= c by omega)
    omega
  have h2 : 0 <= (29*c-74)*t := Int.mul_nonneg (by omega) ht
  have h3 := Int.mul_le_mul_of_nonneg_left h1 (show (0:Int)<=29 by decide)
  grind

/-- The projective plane is still bounded by 19/14 with small weights. -/
theorem low_plane (X G D : Nat) (hx : 13 <= X)
    (hG : 5*G <= 6*X+5) (hD : X <= D+1) : 14*G <= 19*D := by
  by_cases h : 15 <= X
  · omega
  · have hs : X=13 ∨ X=14 := by omega
    rcases hs with rfl | rfl <;> omega

/-- Many small labels: the missing-face deficit is c. -/
theorem many_one (G D : Nat) (hd : 4 <= D) (hg : G <= D+1) : 22*G <= 29*D := by omega

theorem many_two (G D : Nat) (hd : 9 <= D) (hg : G <= D+2) : 22*G <= 29*D := by omega

#print axioms low_large_small_count
#print axioms low_large_many
#print axioms low_small_factor
#print axioms low_small_positive
#print axioms low_diagonal_four
#print axioms low_diagonal_five
#print axioms low_one_split
#print axioms low_one_v
#print axioms low_two_split
#print axioms low_two_v
#print axioms low_cap_factor
#print axioms low_two_s_three_factor
#print axioms low_two_s_three_positive
#print axioms low_plane
#print axioms many_one
#print axioms many_two
