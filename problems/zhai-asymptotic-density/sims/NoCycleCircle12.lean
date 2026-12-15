import Lean

namespace NoCycleCircle12

/-- Factor the normalized cubic margin at the trivial-bound crossing. -/
theorem crossingFactor (c Q : Rat) :
  let r := (4-c^2)/6
  let A := Q*(1-c)
  let K := 3-6*Q*r
  let C := 3*Q^2*(1-c)+3*Q*c-2-c^2
  2*r*C+K*(A+1) = (1-c)^2*(1+c)*(1+c-3*Q)/3 := by
  dsimp
  grind

/-- Factor the normalized cubic margin at diameter one. -/
theorem diameterOneFactor (c Q : Rat) :
  let r := (4-c^2)/6
  let K := 3-6*Q*r
  let C := 3*Q^2*(1-c)+3*Q*c-2-c^2
  C+K = (1-c)*(Q-1)*(3*Q-1-c) := by
  dsimp
  grind

/-- The subcritical unweighted nested-fragmentation scalar implication.
    c=1/q, Q=q*x. Assumptions are precisely the trivial mean bound and
    the cubic potential inequality after clearing denominators. -/
theorem nestedScalar (c Q D M : Rat)
    (hc : 0 < c) (hc2 : c <= 1/2) (hQ : 0 < Q) (hQ1 : Q <= 1)
    (hD : 1 <= D)
    (hT : M <= (Q*(1-c)+1)/2)
    (hC : 6*Q*M <= 3*Q^2*(1-c)+3*Q*c+3*D-2-c^2) :
    M <= ((4-c^2)/6)*D := by
  let r : Rat := (4-c^2)/6
  let A : Rat := Q*(1-c)
  let K : Rat := 3-6*Q*r
  let C : Rat := 3*Q^2*(1-c)+3*Q*c-2-c^2
  have hcc := Rat.mul_le_mul_of_nonneg_left hc2 (show 0 <= c by grind)
  have hcc' : c^2 <= 1/4 := by grind
  have hr : 0 < r := by dsimp [r]; grind
  have hrhalf : 1/2 <= r := by dsimp [r]; grind
  have htriv : M <= (A+1)/2 := hT
  have hcub : 6*Q*(M-r*D) <= C+K*D := by dsimp [C,K,r]; grind
  change M <= r*D
  by_cases hlow : 3*Q <= 1+c
  · have hp := Rat.mul_nonneg (a := 1+c-3*Q) (b := 1-c) (by grind) (by grind)
    have hb : (A+1)/2 <= r := by dsimp [A,r]; grind
    have hd := Rat.mul_le_mul_of_nonneg_left hD (show 0 <= r by grind)
    grind
  · have hhigh : 0 < 3*Q-1-c := by grind
    by_cases hlargeD : A+1 <= 2*r*D
    · grind
    · have hsmallD : 2*r*D <= A+1 := by grind
      by_cases hk : 0 <= K
      · have hkD := Rat.mul_le_mul_of_nonneg_left hsmallD hk
        have hs := Rat.mul_le_mul_of_nonneg_left hcub (show 0 <= 2*r by grind)
        have hfactor : 2*r*C+K*(A+1) = (1-c)^2*(1+c)*(1+c-3*Q)/3 := by
          exact crossingFactor c Q
        have hsq := Rat.mul_nonneg (a := 1-c) (b := 1-c) (by grind) (by grind)
        have hsq' : 0 <= (1-c)^2 := by grind
        have hpositive := Rat.mul_nonneg hsq' (show 0 <= 1+c by grind)
        have hneg := Rat.mul_nonneg hpositive (show 0 <= 3*Q-1-c by grind)
        have hm : 2*r*(6*Q*(M-r*D)) <= 0 := by grind
        by_cases hn : M <= r*D
        · exact hn
        · have hh := Rat.mul_pos (a := 6*Q) (b := M-r*D) (by grind) (by grind)
          have hp := Rat.mul_pos (a := 2*r) (by grind) hh
          grind
      · have hk' : 0 <= -K := by grind
        have hkD := Rat.mul_le_mul_of_nonneg_left hD hk'
        have hfactor : C+K = (1-c)*(Q-1)*(3*Q-1-c) := by exact diameterOneFactor c Q
        have hprod := Rat.mul_nonneg (a := 1-c) (b := 1-Q) (by grind) (by grind)
        have hneg := Rat.mul_nonneg hprod (show 0 <= 3*Q-1-c by grind)
        have hm : 6*Q*(M-r*D) <= 0 := by grind
        by_cases hn : M <= r*D
        · exact hn
        · have hp := Rat.mul_pos (a := 6*Q) (b := M-r*D) (by grind) (by grind)
          grind

/-- The terminal capped layer uses f<=min(z,H), giving gain <=1/8. -/
theorem terminalGain (H A : Rat) (h : A <= H-H^2/2) :
    (1-H)/2+A <= 5/8 := by
  by_cases hc : 1/2 <= H
  · have hs := Rat.mul_nonneg (a := H-1/2) (b := H-1/2) (by grind) (by grind)
    grind
  · have hs := Rat.mul_nonneg (a := 1/2-H) (b := 1/2-H) (by grind) (by grind)
    grind

/-- Monotonicity of the sharp constant in the number of layers. -/
theorem monotoneConstant (c b : Rat) (hc : 0 <= c) (hcb : c <= b) :
    (4-b^2)/6 <= (4-c^2)/6 := by
  have hprod := Rat.mul_nonneg (a := b-c) (b := b+c) (by grind) (by grind)
  grind

/-- q>=2 implies 5/8 is no larger than the sharp constant. -/
theorem terminalConstant (c : Rat) (hc : 0 <= c) (hc2 : c <= 1/2) :
    5/8 <= (4-c^2)/6 := by
  have h := monotoneConstant c (1/2) hc hc2
  grind

/-- The capped prefix and terminal block combine by a convex average. -/
theorem capConvex (A B r p : Rat) (hA : A <= r) (hB : B <= r)
    (hp : 0 <= p) (hp1 : p <= 1) : p*A+(1-p)*B <= r := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hA hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hB (show 0 <= 1-p by grind)
  grind

#print axioms crossingFactor
#print axioms diameterOneFactor
#print axioms nestedScalar
#print axioms terminalGain
#print axioms monotoneConstant
#print axioms terminalConstant
#print axioms capConvex

end NoCycleCircle12
