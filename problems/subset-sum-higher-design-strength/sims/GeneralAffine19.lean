import Std

/- The two evaluations of the powered quadratic algebra, and the inverse
   norm-coordinate identity, imply the new congruence without cancellation
   of any nonunit modulo p. -/
theorem powerInverseCongruence
    (p b D M z Y A B w i j k : Int)
    (hp : A+b*B=w+p*i) (hm : A-b*B=p*j)
    (hV : D*M*B*z-A*Y=4+p*k) :
    p ∣ w*(D*M*z-b*Y)-8*b := by
  have hB : 2*b*B=w+p*(i-j) := by grind
  have hA : 2*A=w+p*(i+j) := by grind
  refine ⟨2*b*k-(i-j)*D*M*z+(i+j)*b*Y, ?_⟩
  calc
    w*(D*M*z-b*Y)-8*b =
        (2*b*B-p*(i-j))*D*M*z-(2*A-p*(i+j))*b*Y-8*b := by grind
    _ = p*(2*b*k-(i-j)*D*M*z+(i+j)*b*Y) := by grind

/- Algebra after canceling the common factor M in the inverse-coordinate
   equation. The accompanying proof derives the stated premise. -/
theorem generalAffineCongruenceReduced
    (a n k K d r z v q s J w : Int)
    (han : a*n=v-1) (hak : a*k=2) (hv : v=K*q)
    (h0 : -d*n*(3*r-2)+s*d*r*k*z+s*J-r*(n+k)*(3*d-4)=K*w) :
    K ∣ s*a*J+2*(r*(s*d*z+2)-d) := by
  refine ⟨a*w+q*(d*(3*r-2)+r*(3*d-4)), ?_⟩
  have hv1 : v+1=a*(n+k) := by grind
  calc
    s*a*J+2*(r*(s*d*z+2)-d) =
      -d*(v-1)*(3*r-2)+s*d*r*2*z+s*a*J-r*(v+1)*(3*d-4)+K*q*(d*(3*r-2)+r*(3*d-4)) := by rw [hv]; grind
    _ = a*(-d*n*(3*r-2)+s*d*r*k*z+s*J-r*(n+k)*(3*d-4))+K*q*(d*(3*r-2)+r*(3*d-4)) := by rw [← han, ← hak, hv1]; grind
    _ = K*(a*w+q*(d*(3*r-2)+r*(3*d-4))) := by rw [h0]; grind

#print axioms powerInverseCongruence
#print axioms generalAffineCongruenceReduced
