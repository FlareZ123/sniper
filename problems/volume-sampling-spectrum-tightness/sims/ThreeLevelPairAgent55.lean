import Lean

-- Algebra shadows; the analytic Gram-rank and covariance arguments are separate.
theorem block_switch_numerator (a w N k : Rat) :
    (N-k+1)*a*w*(a+k*w)-(N-k)*a*w*(a+(k-1)*w) =
      a*w*(a+N*w) := by grind

theorem inverse_repeated_pair (a eta w : Rat)
    (he : 2*a*eta-a^2=2*(a-eta)*w) :
    eta*(2*a+2*w)=a^2+2*a*w := by grind

theorem rank_two_triple_sum (a S wi wj Dij Ri Rj n : Rat) :
    (n-2)*(a^3+a^2*(wi+wj)+a*Dij)+a^2*(S-wi-wj)
      +a*(Ri+Rj-2*Dij) =
    (n-2)*a^3+a^2*((n-3)*(wi+wj)+S)+a*((n-4)*Dij+Ri+Rj) := by grind

theorem direct_additive_minor (a S wi wj Dij Ri Rj n u : Rat)
    (he : (n-2)*a^3+a^2*((n-3)*(wi+wj)+S)+a*((n-4)*Dij+Ri+Rj)
       = ((n-2)*a+u)*(a^2+a*(wi+wj)+Dij)) :
    (2*a+u)*Dij=a^2*(S-u)+a*(Ri+Rj-(a+u)*(wi+wj)) := by grind

theorem row_sum_affine (a S w C c n u : Rat)
    (he : (2*a+u)*c = a^2*(S-u)/2+a*((n-2)*c+C-(a+u)*w)) :
    a*(a+u)*w + (u-(n-4)*a)*c = a^2*(S-u)/2+a*C := by grind

theorem gram_schur_shadow (w0 wi wj ci cj : Rat) :
    w0^2*(wi*wj-ci-cj)-(w0*wi-ci)*(w0*wj-cj)
       = w0*(wi-w0)*cj+w0*(wj-w0)*ci-ci*cj := by grind

theorem slope_pair_shadow (Bi Bj C H : Rat)
    (he : Bi+Bj-2*H=(Bi+C)+(Bj+C)) : H = -C := by grind

theorem compression_trace (n w0 tau M : Rat) :
    (n-1)*w0+(w0-tau*w0*M)=n*w0-tau*w0*M := by grind

theorem covariance_completion_shadow (A B T d S : Rat) :
    (A*S*d)^2-(B*T+A*S*d)^2 = -2*A*B*S*T*d-B^2*T^2 := by grind

#print axioms block_switch_numerator
#print axioms inverse_repeated_pair
#print axioms rank_two_triple_sum
#print axioms direct_additive_minor
#print axioms row_sum_affine
#print axioms gram_schur_shadow
#print axioms slope_pair_shadow
#print axioms compression_trace
#print axioms covariance_completion_shadow

theorem general_subset_sum (a S W D R n k : Rat) :
    (n-k)*(a^3+a^2*W+a*D)+a^2*(S-W)+a*(R-2*D) =
    (n-k)*a^3+a^2*((n-k-1)*W+S)+a*((n-k-2)*D+R) := by grind

theorem general_direct_additive (a S W D R n k u : Rat)
    (he : (n-k)*a^3+a^2*((n-k-1)*W+S)+a*((n-k-2)*D+R)
       = ((n-k)*a+u)*(a^2+a*W+D)) :
    (2*a+u)*D=a^2*(S-u)+a*(R-(a+u)*W) := by grind

theorem general_affine (a S w C c n k u t : Rat)
    (he : (k-1)*(2*a+u)*c = a^2*t+a*((n-2)*c+C-(a+u)*w)) :
    a*(a+u)*w+((k-1)*(2*a+u)-a*(n-2))*c = a^2*t+a*C := by grind

theorem general_inverse_additive (a y W D l z : Rat)
    (hz : z=l-a*y)
    (he : y*(a^3+a^2*W+a*D)=l*a^2+(l-1)*a*W+(l-2)*D) :
    (2-z)*D=a^2*z+a*(z-1)*W := by grind

#print axioms general_subset_sum
#print axioms general_direct_additive
#print axioms general_affine
#print axioms general_inverse_additive
