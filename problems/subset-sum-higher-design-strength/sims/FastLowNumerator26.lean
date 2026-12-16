import Std

namespace FastLowNumerator26

theorem unitary_identity (c J D delta k : Int)
  (h1 : c*J=delta*(2*D+delta)) (h2 : delta=2*k) :
  c*J=4*k*(D+k) := by grind

-- A common divisor of k and D+k would divide D and 2k. This is impossible
-- for any positive divisor >1 if D and 2k are Bezout-coprime.
theorem common_divisor_unit (q D k r s : Int)
  (hk : q ∣ k) (hDk : q ∣ D+k) (hcop : r*D+s*(2*k)=1) : q ∣ 1 := by
  rcases hk with ⟨x,hx⟩
  rcases hDk with ⟨y,hy⟩
  refine ⟨r*(y-x)+2*s*x, ?_⟩
  grind

theorem j_identity (D s K a Q j : Int)
  (h : D^2*s=(3*D-2)*K+a*Q)
  (hj : (3*D-2)*j=9*a*Q-4*s) (hd : 3*D-2 ≠ 0) :
  9*K=s*(3*D+2)-j := by
  have hh : (3*D-2)*(9*K-s*(3*D+2)+j)=0 := by grind
  have hz := (Int.mul_eq_zero.mp hh).resolve_left hd
  omega

theorem jzero_B (D a B s : Int) (hs : s ≠ 0)
  (h : (3*D-2)*(a*s)=a*(5*s)+4*B*s) :
  4*B=a*(3*D-7) := by
  have hh : s*(4*B-a*(3*D-7))=0 := by grind
  have hz := (Int.mul_eq_zero.mp hh).resolve_left hs
  omega

theorem jzero_K (D K s z : Int) (hs : s=9*z) (h : 9*K=s*(3*D+2)) :
  K=z*(3*D+2) := by grind

theorem jzero_c (D a c Q z : Int) (h1 : c*Q=(D-1)*(D-2))
  (h2 : a*Q=4*z) : 4*z*c=a*(D-1)*(D-2) := by grind

theorem jzero_M (D a B c K z : Int)
  (hb : 4*B=a*(3*D-7)) (hc : 4*z*c=a*(D-1)*(D-2))
  (hk : K=z*(3*D+2)) : c*K=a+D^2*B := by grind

theorem cutoff_cube (D s V : Int) (hD : 0<D) (hs : 0<s) (hV : 0<V)
  (h1 : D<8*s^2) (h2 : D*s<3*V) : D^3<72*V^2 := by
  have hD2 : 0<D^2 := Int.pow_pos hD
  have hA := Int.mul_lt_mul_of_pos_left h1 hD2
  have hB : 0<3*V+D*s := by
    have h := Int.mul_pos hD hs
    grind
  have hC : 0<3*V-D*s := by omega
  have hP := Int.mul_pos hB hC
  grind

#print axioms unitary_identity
#print axioms common_divisor_unit
#print axioms j_identity
#print axioms jzero_B
#print axioms jzero_K
#print axioms jzero_c
#print axioms jzero_M
#print axioms cutoff_cube
end FastLowNumerator26
