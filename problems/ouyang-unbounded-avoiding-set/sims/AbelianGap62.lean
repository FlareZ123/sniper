import Std.Tactic

/- Scalar checks for the collective private-support collision bound.
The matching-map injectivity and counting proof is in the companion note. -/
namespace AbelianGap62
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem squareIdentity (K h : Rat) :
    (K-5*h)^2+(h-K/6)*(K+2+4*h) =
      29*(h-K/6)^2+K*(K-12)/36+2*h := by grind

theorem linearGap (K l h : Rat) (hK : 12 <= K) (_hl : 0 <= l) (hh : 0 <= h)
    (hsmall : h < K/6) (hb : (K-5*h)^2 <= l*(K+2+4*h)) :
    K/6 <= l+h := by
  have h1 := Rat.mul_nonneg (show 0 <= K by grind) (show 0 <= K-12 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= K/6-h by grind) (show 0 <= K/6-h by grind)
  have h3 := squareIdentity K h
  have h4 : 0 <= (K-5*h)^2+(h-K/6)*(K+2+4*h) := by grind
  have h5 : 0 <= (l+h-K/6)*(K+2+4*h) := by grind
  have h6 : 0 < K+2+4*h := by grind
  have h7 : 0*(K+2+4*h) <= (l+h-K/6)*(K+2+4*h) := by grind
  have h8 : 0 <= l+h-K/6 := Rat.le_of_mul_le_mul_right h7 h6
  grind

theorem densityBound (k a b N delta : Rat)
    (ha : (7*k-2)*delta <= 6*a) (hb : (7*k-2)*delta <= 6*b)
    (hs : a+b=N+delta) : (7*k-5)*delta <= 3*N := by grind

#print axioms squareIdentity
#print axioms linearGap
#print axioms densityBound
theorem strongerIdentity (K h : Rat) :
    (K-2*h)^2+(h-K/3)*(K+2+4*h) =
      8*(h-13*K/48)^2+K*(23*K-192)/288+2*h := by grind

theorem strongerGap (K l h : Rat) (hK : 9 <= K) (hh : 0 <= h)
    (_hsmall : h < K/3) (hb : (K-2*h)^2 <= l*(K+2+4*h)) :
    K/3 <= l+h := by
  have h1 := Rat.mul_nonneg (show 0 <= K by grind) (show 0 <= 23*K-192 by grind)
  have h2 : 0 <= (h-13*K/48)^2 := by
    by_cases hp : 0 <= h-13*K/48
    · have hp2 := Rat.mul_nonneg hp hp
      grind
    · have hn : 0 <= -(h-13*K/48) := by grind
      have hn2 := Rat.mul_nonneg hn hn
      grind
  have h3 := strongerIdentity K h
  have h4 : 0 <= (K-2*h)^2+(h-K/3)*(K+2+4*h) := by grind
  have h5 : 0 <= (l+h-K/3)*(K+2+4*h) := by grind
  have h6 : 0 < K+2+4*h := by grind
  have h7 : 0*(K+2+4*h) <= (l+h-K/3)*(K+2+4*h) := by grind
  have h8 : 0 <= l+h-K/3 := Rat.le_of_mul_le_mul_right h7 h6
  grind

theorem strongerDensity (k a b N delta : Rat)
    (ha : (4*k-2)*delta <= 3*a) (hb : (4*k-2)*delta <= 3*b)
    (hs : a+b=N+delta) : (8*k-7)*delta <= 3*N := by grind

#print axioms strongerIdentity
#print axioms strongerGap
#print axioms strongerDensity
end AbelianGap62
