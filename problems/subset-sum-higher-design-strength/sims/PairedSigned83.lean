import Std

set_option maxHeartbeats 800000
set_option linter.unusedVariables false

-- Completing the square after extracting the common signed defect.
theorem signedCompletion (D t c H w y z r : Int)
    (hH : H=D*D*t-c) (hn : c*(z*z-w*w)=t*(y*y-D*D*w*w))
    (hs : D*z-y=H*r) (hHne : H ≠ 0) :
    (z-t*D*r)*(z-t*D*r)=w*w+t*c*r*r := by
  have h : H*((z-t*D*r)*(z-t*D*r)-w*w-t*c*r*r)=0 := by grind
  have h' := Int.mul_eq_zero.mp h
  grind

-- The integer product relation with the two completed coordinates.
-- This polynomial is the source of the large common-denominator modulus.
theorem pairModulusIdentity (M M' w w' r r' t c A H : Int)
    (hM : M*M=w*w+t*c*r*r)
    (hM' : M'*M'=w'*w'+t*c*r'*r')
    (hp : M*M'+t*c*r*r'=A*(H+2*c)) :
    4*c*c*A*(A-t*r*r') =
      w*w*w'*w'+t*c*(w*w*r'*r'+w'*w'*r*r)
      - A*A*H*(H+4*c)+2*A*H*t*c*r*r' := by
  grind

-- The paired linear coefficient gives the exact signed-square form.
theorem pairLinearSquare (M M' w w' r r' t c Q H D : Int)
    (hM : M*M=w*w+t*c*r*r)
    (hM' : M'*M'=w'*w'+t*c*r'*r')
    (hp : M*M'+t*c*r*r'=Q*(H+2*c))
    (hlin : M*r'+M'*r=2*D*Q) (hww : w*w'=H*Q) :
    (w*r'-w'*r)*(w*r'-w'*r)=4*D*D*Q*Q-4*Q*(H+c)*r*r' := by
  grind

-- Upper-digit gap after extracting the exact paired square factors.
theorem pairedGap (D e k Q U P Delta c : Int)
    (h : Q*U*Delta=D*(k-Q)*e-c*P) (he : c*P=e*(2*D*Q+e)) :
    Q*U*Delta=e*((k-3*Q)*D-e) := by grind

-- Fixed resulting factor in the only no-saturation resonance k=3.
theorem pairedResultant (D e : Int) :
    4*(D-1)*(D-2)-(e+2)*(e+4)=(2*D+e)*(2*D-e-6) := by grind

#print axioms signedCompletion
#print axioms pairModulusIdentity
#print axioms pairLinearSquare
#print axioms pairedGap
#print axioms pairedResultant
