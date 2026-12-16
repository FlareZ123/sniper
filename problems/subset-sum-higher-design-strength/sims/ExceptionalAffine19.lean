import Std

/- Second-order norm-coordinate congruence, expressed with integer witnesses.
   The power congruences are derived in the accompanying proof. -/
theorem affineCongruence
    (a n k M K d r z A B V Y v q i j l : Int)
    (hm : M ≠ 0)
    (han : a*n = v-1) (hak : a*k = 2) (hv : v = K*q)
    (hA : A = 1-r*M*(n+k)+M*K*i)
    (hB : B = -r*k+K*j)
    (hV : V = 4-3*d-d*M*n*(3*r-2)+M*K*l)
    (hY : Y = 3*d-4)
    (hinv : V = d*M*B*z-A*Y) :
    ∃ w : Int, 2*(r*(d*z+2)-d) = K*w := by
  have h0 : M * (-d*n*(3*r-2) + K*l + d*r*k*z - d*K*j*z - r*(n+k)*Y + K*i*Y) = 0 := by
    calc
      _ = (4-3*d-d*M*n*(3*r-2)+M*K*l) -
          (d*M*(-r*k+K*j)*z - (1-r*M*(n+k)+M*K*i)*Y) := by
        rw [hY]; grind
      _ = V - (d*M*B*z-A*Y) := by rw [hV, hA, hB]
      _ = 0 := by rw [hinv]; omega
  have h1 := (Int.mul_eq_zero.mp h0).resolve_left hm
  have h2 : 2*(r*(d*z+2)-d) -
      K*(a*(d*j*z-i*Y-l) + q*(d*(3*r-2)+r*Y)) = 0 := by
    calc
      _ = -d*(v-1)*(3*r-2) + a*K*l + d*r*2*z - a*d*K*j*z - r*(v+1)*Y + a*K*i*Y := by
        rw [hY, hv]; grind
      _ = a*(-d*n*(3*r-2) + K*l + d*r*k*z - d*K*j*z - r*(n+k)*Y + K*i*Y) := by
        have hv1 : v+1 = a*(n+k) := by grind
        rw [← han, ← hak, hv1]; grind
      _ = 0 := by rw [h1]; simp
  exact ⟨a*(d*j*z-i*Y-l) + q*(d*(3*r-2)+r*Y), by omega⟩

-- The exceptional divisor 3d+2 is odd. The explicit witness proves
-- the cancellation of 4 without assuming any primality of that divisor.
theorem exceptionalCongruence (d r z K w j : Int)
    (hK : K = 3*d+2) (hOdd : K = 2*j+1)
    (h : 2*(r*(d*z+2)-d) = K*w) : K ∣ r*(z-3)-1 := by
  have h1 : 4*(r*(z-3)-1) = K*(2*r*z-2-3*w) := by grind
  have h2 : r*(z-3)-1 = K*((1-2*j)*(r*(z-3)-1)+j*j*(2*r*z-2-3*w)) := by
    grind
  exact ⟨(1-2*j)*(r*(z-3)-1)+j*j*(2*r*z-2-3*w), h2⟩

-- The norm becomes a triangular-number identity when delta=2(d-2).
theorem triangularNorm (c t d z Q : Int) (hc : c ≠ 0)
    (h : c*(z*z-1) = t*(2*(d-2))*(2*d+2*(d-2)))
    (hQ : c*Q = (d-1)*(d-2)) : z*z = 1+8*t*Q := by
  have he : c*(z*z-(1+8*t*Q)) = 0 := by grind
  have he' := (Int.mul_eq_zero.mp he).resolve_left hc
  omega

#print axioms affineCongruence
#print axioms exceptionalCongruence
#print axioms triangularNorm
