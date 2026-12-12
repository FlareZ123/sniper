import Std

namespace QuadraticNineBounds34

-- All variables are integral. The real conjugate bounds used to derive these
-- hypotheses (a' > 17/5 or 13/5) are proved in the manuscript.
theorem traceFourExcluded (N P K M : Int)
    (hn : 1 <= N) (hp : 1 <= P) (hs : N + P = 7)
    (hprod : 9 < N * P) (hk : 2 <= K) (hm : 1 <= M)
    (h1 : 17*M < 5*((N-1)*K+2))
    (h2 : 17*K < 5*P*M) : False := by
  have casesN : N=1 ∨ N=2 ∨ N=3 ∨ N=4 ∨ N=5 ∨ N=6 := by omega
  rcases casesN with h | h | h | h | h | h
  · subst N
    have hP : P=6 := by omega
    subst P
    omega
  · subst N
    have hP : P=5 := by omega
    subst P
    omega
  · subst N
    have hP : P=4 := by omega
    subst P
    omega
  · subst N
    have hP : P=3 := by omega
    subst P
    omega
  · subst N
    have hP : P=2 := by omega
    subst P
    omega
  · subst N
    have hP : P=1 := by omega
    subst P
    omega

-- In the positive-norm trace-three case the second boundary is negative.
theorem traceThreeNegativeBoundary (N P K M : Int)
    (hn : 2 <= N) (hp : 1 <= P) (hs : N+P=7)
    (hk : 3 <= K) (hm : 1 <= M)
    (h1 : 13*M < 5*((N-2)*K+4))
    (h2 : 13*K < 5*P*M) :
    (N=3 ∨ N=4 ∨ N=5) ∧ K<=15 ∧ M<=13 := by
  have casesN : N=2 ∨ N=3 ∨ N=4 ∨ N=5 ∨ N=6 := by omega
  rcases casesN with h | h | h | h | h
  · subst N
    have hP : P=5 := by omega
    subst P
    omega
  · subst N
    have hP : P=4 := by omega
    subst P
    omega
  · subst N
    have hP : P=3 := by omega
    subst P
    omega
  · subst N
    have hP : P=2 := by omega
    subst P
    omega
  · subst N
    have hP : P=1 := by omega
    subst P
    omega

-- Or the second boundary is a positive source with quotient coefficient 1.
theorem traceThreePositiveBoundary (N P K M : Int)
    (hn : 2 <= N) (hp : 1 <= P) (hs : N+P=7)
    (hk : 3 <= K) (hm : 1 <= M)
    (h1 : 13*M < 5*((N-1)*K+2))
    (h2 : 13*K < 5*((P-1)*M+1)) :
    (N=3 ∨ N=4 ∨ N=5) ∧ K<=15 ∧ M<=13 := by
  have casesN : N=2 ∨ N=3 ∨ N=4 ∨ N=5 ∨ N=6 := by omega
  rcases casesN with h | h | h | h | h
  · subst N
    have hP : P=5 := by omega
    subst P
    omega
  · subst N
    have hP : P=4 := by omega
    subst P
    omega
  · subst N
    have hP : P=3 := by omega
    subst P
    omega
  · subst N
    have hP : P=2 := by omega
    subst P
    omega
  · subst N
    have hP : P=1 := by omega
    subst P
    omega

-- Golden ratio: two low negative boundary values, and 1-a > 19/50.
theorem goldenFourNegativeBound (K X Y : Int)
    (hk : 3*K < 15) (hY : Y <= 2*K+2)
    (hx : 19*X < 50*(3*Y+3)) : K<=4 ∧ X<=86 := by omega

-- Golden ratio: two low positive sources, and a > 5/9.
theorem goldenThreeNegativeBound (M : Int) (h : 5*M < 45) : M<=8 := by omega

#print axioms traceFourExcluded
#print axioms traceThreeNegativeBoundary
#print axioms traceThreePositiveBoundary
#print axioms goldenFourNegativeBound
#print axioms goldenThreeNegativeBound
end QuadraticNineBounds34
