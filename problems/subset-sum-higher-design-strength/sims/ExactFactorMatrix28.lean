import Std

set_option maxHeartbeats 3000000
set_option linter.unusedVariables false

theorem matrixProduct (D J J' b1 b2 g g' c1 p P P' : Int)
    (h1 : b1*g + D*J'*g' = 2*c1*p*P)
    (h2 : D*J*g + b2*g' = c1*P') :
    D*J*b1*g*g + (D*D*J*J'+b1*b2)*g*g' + D*J'*b2*g'*g'
      = 2*c1*c1*p*P*P' := by
  grind

theorem complementMatrix (D J J' b1 b2 g g' c1 p P P' l L l' L' : Int)
    (hl : l=D*J*g*P) (hL : L=D*J'*g'*P')
    (hl' : l'=b2*g'*P) (hL' : L'=b1*g*P')
    (h1 : b1*g + D*J'*g' = 2*c1*p*P)
    (h2 : D*J*g + b2*g' = c1*P') :
    l+l'=c1*P*P' ∧ L+L'=2*p*c1*P*P' := by
  constructor <;> grind

theorem exactScalarConverse (D J J' b1 b2 g g' c1 c2 c p P P' m u A B l L : Int)
    (hc : c=c1*c2) (hM : c2*g*g'=m-2) (hN : c1*P*P'=m-1)
    (hA : A=D*D*J*J') (hB : B=b1*b2)
    (hDiff : A-B=c*(2*u-p))
    (hl : l=D*J*g*P) (hL : L=D*J'*g'*P')
    (h1 : b1*g + D*J'*g' = 2*c1*p*P)
    (h2 : D*J*g + b2*g' = c1*P')
    (hnc : c1 ≠ 0) :
    c*l*L=A*(m-2)*(m-1) ∧ L=(p+2*u)*m-4*u-2*p*l := by
  constructor
  · calc
      c*l*L = (D*D*J*J')*(c2*g*g')*(c1*P*P') := by
        rw [hc, hl, hL]
        grind
      _ = A*(m-2)*(m-1) := by rw [← hA, hM, hN]
  · have hProduct := matrixProduct D J J' b1 b2 g g' c1 p P P' h1 h2
    have hScaled :
        c1*(L + 2*p*l) = c1*((p+2*u)*m-4*u) := by
      calc
        c1*(L+2*p*l) =
            D*J*g*(2*c1*p*P)+D*J'*g'*(c1*P') := by
          rw [hl,hL]
          grind
        _ = D*J*b1*g*g+2*D*D*J*J'*g*g'+D*J'*b2*g'*g' := by
          rw [← h1, ← h2]
          grind
        _ = 2*c1*c1*p*P*P'+(A-B)*g*g' := by
          have hp : D*J*b1*g*g+(A+B)*g*g'+D*J'*b2*g'*g'=2*c1*c1*p*P*P' := by
            rw [hA,hB]
            exact hProduct
          clear hProduct h1 h2 hl hL hDiff hc hM hN hnc
          grind
        _ = c1*(2*p*(c1*P*P')+(2*u-p)*(c2*g*g')) := by
          rw [hDiff,hc]
          grind
        _ = c1*((p+2*u)*m-4*u) := by
          rw [hM,hN]
          grind
    have hz : c1*(L+2*p*l-((p+2*u)*m-4*u))=0 := by
      clear hProduct h1 h2 hl hL hDiff hc hM hN hA hB
      grind
    rcases Int.mul_eq_zero.mp hz with h | h
    · exact False.elim (hnc h)
    · omega

theorem pairedNormNumerators (c p D l L A B M N : Int)
    (h : c*l*L=A*M*N)
    (hSum : 2*p*l+L=2*p*N+(A-B)/c*M)
    (hDiff : (A-B)/c*c=A-B) :
    (2*c*p*l-A*M)*(c*L-A*M)=A*B*M*M := by
  grind

theorem matrixSharpNumerators (D J J' b1 b2 g g' c1 c2 c p P P' A l L m : Int)
    (hc : c=c1*c2) (hM : c2*g*g'=m-2) (hA : A=D*D*J*J')
    (hl : l=D*J*g*P) (hL : L=D*J'*g'*P')
    (h1 : b1*g + D*J'*g' = 2*c1*p*P)
    (h2 : D*J*g + b2*g' = c1*P') :
    2*c*p*l-A*(m-2)=D*c2*J*b1*g*g ∧
    c*L-A*(m-2)=D*c2*J'*b2*g'*g' := by
  constructor
  · calc
      2*c*p*l-A*(m-2) = c2*D*J*g*(2*c1*p*P-D*J'*g') := by
        rw [hc,hl,hA,← hM]
        grind
      _ = D*c2*J*b1*g*g := by
        rw [← h1]
        grind
  · calc
      c*L-A*(m-2) = c2*D*J'*g'*(c1*P'-D*J*g) := by
        rw [hc,hL,hA,← hM]
        grind
      _ = D*c2*J'*b2*g'*g' := by
        rw [← h2]
        grind

theorem primitiveBezout (D J b2 g g' c1 c2 P P' m : Int)
    (hM : c2*g*g'=m-2) (hN : c1*P*P'=m-1)
    (h2 : D*J*g + b2*g' = c1*P') :
    D*J*g*P+b2*g'*P-c2*g*g'=1 := by grind

#print axioms matrixProduct
#print axioms complementMatrix
#print axioms exactScalarConverse
#print axioms pairedNormNumerators
#print axioms matrixSharpNumerators
#print axioms primitiveBezout
