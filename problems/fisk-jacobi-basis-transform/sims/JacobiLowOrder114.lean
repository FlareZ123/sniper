import Std

namespace JacobiLowOrder114

-- Numerators after removal of strictly positive analytic factors from
-- the mixed confluent determinants of orders 2 and 3.
def q2 (a b X Y : Rat) : Rat := 2+a*X+b*Y

def q3 (a b X Y : Rat) : Rat := (3+a*X+b*Y)^3-3-a*X^3-b*Y^3

theorem q3_expansion (a b X Y : Rat) :
    let w := a*X+b*Y
    (w+6)*(w+2)^2-w^2-w-a*X^3-b*Y^3 = q3 a b X Y := by
  dsimp [q3]
  grind

theorem q2_positive (a b X Y : Rat) (ha : 0<=a) (hb : 0<=b)
    (hx : 0<X) (hy : 0<Y) : 0<q2 a b X Y := by
  unfold q2
  have h1 := Rat.mul_nonneg ha (Rat.le_of_lt hx)
  have h2 := Rat.mul_nonneg hb (Rat.le_of_lt hy)
  grind

theorem q2_negative (A B X Y : Rat) (ha : 2<=A) (hb : 2<=B)
    (hx : 1<=X) (hy : 0<Y) : q2 (-A) (-B) X Y < 0 := by
  unfold q2
  have h1 := Rat.mul_nonneg (show 0<=A-2 by grind) (show 0<=X-1 by grind)
  have h2 := Rat.mul_pos (show 0<B by grind) hy
  grind

theorem cube_parameter (a : Rat) (h : a=0 ∨ 1<=a) : a<=a^3 := by
  rcases h with h|h
  · subst a; decide
  · have h1 := Rat.mul_nonneg (show 0<=a-1 by grind) (show 0<=a+1 by grind)
    have h2 := Rat.mul_nonneg (show 0<=a^2-1 by grind) (show 0<=a by grind)
    grind

theorem q3_positive (a b X Y : Rat) (ha : a=0 ∨ 1<=a) (hb : b=0 ∨ 1<=b)
    (hx : 0<X) (hy : 0<Y) : 0<q3 a b X Y := by
  have ha0 : 0<=a := by grind
  have hb0 : 0<=b := by grind
  have h1 := cube_parameter a ha
  have h2 := cube_parameter b hb
  have h3 := Rat.mul_nonneg (show 0<=a^3-a by grind) (Rat.pow_nonneg (Rat.le_of_lt hx) : 0<=X^3)
  have h4 := Rat.mul_nonneg (show 0<=b^3-b by grind) (Rat.pow_nonneg (Rat.le_of_lt hy) : 0<=Y^3)
  have hu := Rat.mul_nonneg ha0 (Rat.le_of_lt hx)
  have hv := Rat.mul_nonneg hb0 (Rat.le_of_lt hy)
  have huv := Rat.mul_nonneg hu hv
  have hu2 := Rat.mul_nonneg huv hu
  have hv2 := Rat.mul_nonneg huv hv
  have hw : 0<=a*X+b*Y := by grind
  have hw2 := Rat.mul_nonneg hw hw
  unfold q3
  grind

theorem negative_q3_witness (A X : Rat) (hA : 2<=A) (hA' : A<4)
    (hx : X*(A-1)=3) : 1<X ∧ q3 (-A) 0 X 0 > 0 := by
  have h : 0<A-1 := by grind
  have hX : 1<X := by
    by_cases hle : X<=1
    · have hl := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt h)
      grind
    · grind
  refine ⟨hX, ?_⟩
  have hx2 := Rat.mul_pos (show 0<X-1 by grind) (show 0<X+1 by grind)
  have he : q3 (-A) 0 X 0 = 3*(X^2-1) := by
    unfold q3
    have hxx : A*X = 3+X := by grind
    have hx3 : (A-1)*X^3 = 3*X^2 := by
      calc
        _ = (X*(A-1))*X^2 := by grind
        _ = _ := by rw [hx]
    grind
  rw [he]
  grind

-- Negative branch: an explicit expansion around X=1, Y=0, A=4, B=4.
-- q3(-A,-B,X,Y) is the negative of a polynomial with nonnegative
-- coefficients on the half-domain X>=1,Y>=0.
theorem q3_negative (A B X Y : Rat) (hA : 4<=A) (hB : 4<=B)
    (hX : 1<=X) (hY : 0<Y) : q3 (-A) (-B) X Y < 0 := by
  let W := A*X+B*Y
  have hX0 : 0<X := by grind
  have hA0 : 0<A := by grind
  have hB0 : 0<B := by grind
  have hU := Rat.mul_nonneg (show 0<=A-4 by grind) (show 0<=X-1 by grind)
  have hV := Rat.mul_pos hB0 hY
  have hw : 4*X < W := by
    dsimp [W]
    have h' := Rat.mul_nonneg (show 0<=A-4 by grind) (Rat.le_of_lt hX0)
    grind
  have h1 : X < W-3 := by grind
  have h2 : Y < W-3 := by
    dsimp [W]
    have h' := Rat.mul_nonneg (show 0<=A-4 by grind) (Rat.le_of_lt hX0)
    have h'' := Rat.mul_pos (show 0<B-1 by grind) hY
    grind
  -- A direct monotonicity bound in X,Y avoids checking a long polynomial.
  -- Let U=AX and V=BY; A X^3 <= U^3/16, B Y^3 <= V^3/16.
  -- For U>=4, V>0, (U+V-3)^3+3 > (U^3+V^3)/16.
  have hu : 4<=A*X := by grind
  have hv : 0<B*Y := hV
  have hx3 : 16*A*X^3 <= (A*X)^3 := by
    have h' := Rat.mul_nonneg (show 0<=A-4 by grind) (show 0<=A+4 by grind)
    have h'' := Rat.mul_nonneg (show 0<=A^2-16 by grind) (Rat.mul_nonneg (Rat.le_of_lt hA0) (Rat.pow_nonneg (Rat.le_of_lt hX0) : 0<=X^3))
    grind
  have hy3 : 16*B*Y^3 <= (B*Y)^3 := by
    have h' := Rat.mul_nonneg (show 0<=B-4 by grind) (show 0<=B+4 by grind)
    have h'' := Rat.mul_nonneg (show 0<=B^2-16 by grind) (Rat.mul_nonneg (Rat.le_of_lt hB0) (Rat.pow_nonneg (Rat.le_of_lt hY) : 0<=Y^3))
    grind
  let u := A*X-4
  let v := B*Y
  have hu0 : 0<=u := by dsimp [u]; grind
  have hv0 : 0<v := hv
  have hsum : 0<=u+v := by grind
  have hu2 := Rat.mul_nonneg hu0 hu0
  have hv2 := Rat.mul_nonneg (Rat.le_of_lt hv0) (Rat.le_of_lt hv0)
  have huv := Rat.mul_nonneg hu0 (Rat.le_of_lt hv0)
  have hu3 := Rat.mul_nonneg hu2 hu0
  have hv3 := Rat.mul_nonneg hv2 (Rat.le_of_lt hv0)
  have hu2v := Rat.mul_nonneg hu2 (Rat.le_of_lt hv0)
  have huv2 := Rat.mul_nonneg hu0 hv2
  have hg : 0 < 16*(u+v+1)^3+48-(u+4)^3-v^3 := by grind
  have hUeq : A*X=u+4 := by dsimp [u]; grind
  have hVeq : B*Y=v := rfl
  have hWeq : W-3=u+v+1 := by dsimp [W,u,v]; grind
  have hg' : 0<16*(W-3)^3+48-(A*X)^3-(B*Y)^3 := by
    rw [hWeq,hUeq,hVeq]; exact hg
  unfold q3
  dsimp [W] at hg'
  grind

#print axioms q3_expansion
#print axioms q2_positive
#print axioms q2_negative
#print axioms cube_parameter
#print axioms q3_positive
#print axioms negative_q3_witness
#print axioms q3_negative
end JacobiLowOrder114
