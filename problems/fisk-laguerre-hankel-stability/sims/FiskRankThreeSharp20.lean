import Std

namespace FiskRankThreeSharp20
set_option maxHeartbeats 1500000

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

private theorem cancel_pos (a b : Rat) (ha : 0 < a) (h : 0 < a*b) : 0 < b := by
  by_cases hb : 0 < b
  · exact hb
  · have hle : b ≤ 0 := by grind
    have := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt ha)
    grind

private theorem cancel_nonneg (a b : Rat) (ha : 0 < a) (h : 0 ≤ a*b) : 0 ≤ b := by
  by_cases hb : 0 ≤ b
  · exact hb
  · have hlt : b < 0 := by grind
    have := Rat.mul_lt_mul_of_pos_left hlt ha
    grind

def D (u L X : Rat) := u*(L+X)
def R (u X : Rat) := u+X*X
def Q (u L X : Rat) := R u X-2*D u L X
def H (v u L X : Rat) := D u L X*(2+2*v*X)-R u X*(1+L+v*u)
def K (v u L X : Rat) := D u L X*(2+(2/3:Rat)*v*X)-R u X*(1+L)

/-- The factorized combination is the key at u <= 1 and at the K endpoint. -/
theorem hk_identity (v u L X : Rat) (hL : 2*L=2-v*(1+u)) :
    (3-u)*H v u L X-3*(1-u)*K v u L X = 4*u*(X-v)*(u-L*X) := by
  unfold H K D R
  have hm := congrArg (fun w : Rat => u*(X-v)*X*w) hL
  grind

/-- H <= 0 <= K forces u-LX positive, with no division by L. -/
theorem hk_force (v u L X : Rat) (hv : 0 < v) (hu : 0 < u) (hx : 0 < X)
    (hh : H v u L X ≤ 0) (hk : 0 ≤ K v u L X) : 0 < u-L*X := by
  have hdiff : 0 ≤ 3*(K v u L X-H v u L X) := by grind
  have hid : 3*(K v u L X-H v u L X) = v*u*(3*u-X*X-4*L*X) := by
    unfold H K D R
    grind
  have hp := Rat.mul_pos hv hu
  have hbound := cancel_nonneg _ _ hp (show 0 ≤ v*u*(3*u-X*X-4*L*X) by grind)
  have hx2 := Rat.mul_pos hx hx
  by_cases hL : 0 ≤ L
  · have hLx := Rat.mul_nonneg hL (Rat.le_of_lt hx)
    grind
  · have hLx := Rat.mul_nonneg (show 0 ≤ -L by grind) (Rat.le_of_lt hx)
    grind

/-- Complete small-u algebraic exclusion. -/
theorem small_u (v u L X : Rat) (hv : 0 < v) (hu : 0 < u) (hu1 : u ≤ 1)
    (hx : v ≤ X) (hcov : u*(1+v) ≤ 3-v) (hL : 2*L=2-v*(1+u))
    (hh : H v u L X ≤ 0) (hk : 0 < K v u L X) (hq : 0 < Q u L X) : False := by
  have hforce := hk_force v u L X hv hu (by grind) hh (Rat.le_of_lt hk)
  have hid := hk_identity v u L X hL
  have hleft := Rat.mul_le_mul_of_nonneg_left hh (show 0 ≤ 3-u by grind)
  have hright := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ 4*u by grind) (show 0 ≤ X-v by grind)) (Rat.le_of_lt hforce)
  by_cases h : u < 1
  · have hK := Rat.mul_pos (show 0 < 3*(1-u) by grind) hk
    grind
  · have hu_eq : u=1 := by grind
    subst u
    by_cases hX : v<X
    · have hR := Rat.mul_pos (Rat.mul_pos (show (0:Rat)<4 by decide) (show 0 < X-v by grind)) hforce
      grind
    · have hXeq : X=v := by grind
      subst X
      have hv1 : v ≤ 1 := by grind
      have hv2 := Rat.mul_nonneg (show 0 ≤ 1-v by grind) (show 0 ≤ 1+v by grind)
      unfold Q R D at hq
      grind

/-- H is positive at the upper t=2 root if K is positive there. -/
theorem upper_Q_endpoint (v u L X : Rat) (hv : 0 < v) (hu : 1 < u) (hL0 : 0 < L)
    (hx : u < X) (hL : 2*L=2-v*(1+u)) (hq : Q u L X=0)
    (hk : 0 < K v u L X) : 0 < H v u L X := by
  have hu0 : 0 < u := by grind
  have hx0 : 0 < X := by grind
  have hd : 0 < D u L X := Rat.mul_pos hu0 (by grind)
  have hr : R u X=2*D u L X := by unfold Q at hq; grind
  have hK : 3*K v u L X = 2*D u L X*(v*X-3*L) := by
    unfold K
    have h := congrArg (fun w : Rat => (1+L)*w) hr
    grind
  have hKp : 0 < v*X-3*L := cancel_pos _ _ (show 0 < 2*D u L X by grind) (by grind)
  have hdiff : 0 < X-u := by grind
  have hsquare : (X-u)*(X-u)=u*(u-1+2*L) := by unfold Q R D at hq; grind
  have htarget : 0 < v*(X-u)-L := by
    by_cases h : 3*u ≤ 2*X
    · have h1 := Rat.mul_nonneg (show 0 ≤ 2*X-3*u by grind) (Rat.le_of_lt hv)
      grind
    · have hsum : 0 < u/2+(X-u) := by grind
      have h1 := Rat.mul_pos (show 0 < u/2-(X-u) by grind) hsum
      have h2 : 0 < u*(1-3*u/4-2*L) := by grind
      have h3 := cancel_pos _ _ hu0 h2
      have hL8 : L < 1/8 := by grind
      have hu43 : u < 4/3 := by grind
      have hv75 : 3/4 < v := by
        have hvu := Rat.mul_lt_mul_of_pos_left (show 1+u < 7/3 by grind) hv
        grind
      have hsq2 : 2*L < (X-u)*(X-u) := by
        have h1 := Rat.mul_pos (show 0 < u-1 by grind) (show 0 < u+2*L by grind)
        grind
      have hv2 : 9/16 < v*v := by
        have h1 := Rat.mul_pos (show 0 < v-3/4 by grind) (show 0 < v+3/4 by grind)
        grind
      have hmul1 := Rat.mul_lt_mul_of_pos_left hsq2 (show 0 < v*v by exact Rat.mul_pos hv hv)
      have hmul2 := Rat.mul_lt_mul_of_pos_right hv2 (show 0 < 2*L by grind)
      have hLsq := Rat.mul_lt_mul_of_pos_right (show L < 9/8 by grind) hL0
      have hstrict : L*L < (v*(X-u))*(v*(X-u)) := by grind
      by_cases hh : v*(X-u) ≤ L
      · have hnon := Rat.mul_nonneg (show 0 ≤ L-v*(X-u) by grind) (show 0 ≤ L+v*(X-u) by
          have := Rat.mul_pos hv hdiff
          grind)
        grind
      · grind
  have hH : H v u L X=2*D u L X*(v*(X-u)-L) := by
    unfold H
    have h := congrArg (fun w : Rat => (1+L+v*u)*w) hr
    grind
  have hp := Rat.mul_pos (show 0 < 2*D u L X by grind) htarget
  grind

/-- H is positive at the upper K root. -/
theorem upper_K_endpoint (v u L X : Rat) (hv : 0 < v) (hu : 0 < u) (hu3 : u < 3)
    (hx : v < X) (hL : 2*L=2-v*(1+u)) (hk : K v u L X=0) : 0 < H v u L X := by
  by_cases h : 0 < H v u L X
  · exact h
  · have hh : H v u L X ≤ 0 := by grind
    have hforce := hk_force v u L X hv hu (by grind) hh (by grind)
    have hid := hk_identity v u L X hL
    have hleft := Rat.mul_le_mul_of_nonneg_left hh (show 0 ≤ 3-u by grind)
    have hright := Rat.mul_pos (Rat.mul_pos (show 0 < 4*u by grind) (show 0 < X-v by grind)) hforce
    grind

/-- The K and H quadratic chord identities (strictly concave if vu <= 1,L > 0). -/
theorem H_chord (v u L a b X : Rat) :
    (b-a)*H v u L X = (b-X)*H v u L a+(X-a)*H v u L b+
      (1+L-v*u)*(b-a)*(X-a)*(b-X) := by
  unfold H D R
  grind
theorem K_chord (v u L a b X : Rat) :
    (b-a)*K v u L X = (b-X)*K v u L a+(X-a)*K v u L b+
      (1+L-(2/3:Rat)*v*u)*(b-a)*(X-a)*(b-X) := by
  unfold K D R
  grind

theorem K_at_v (v u L : Rat) (hL : 2*L=2-v*(1+u)) :
    6*K v u L v=v*(3-u)*(u*(2*v*v+3)+v*v-4*v) := by
  unfold K D R
  have h := congrArg (fun w : Rat => (3*u-u*u)*w) hL
  have h2 := congrArg (fun w : Rat => (u*v*v-3*v*v)*w) hL
  grind

#print axioms hk_identity
#print axioms hk_force
#print axioms small_u
#print axioms upper_Q_endpoint
#print axioms upper_K_endpoint
#print axioms H_chord
#print axioms K_chord
#print axioms K_at_v
end FiskRankThreeSharp20
