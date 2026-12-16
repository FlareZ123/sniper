import Lean
set_option linter.unusedVariables false
namespace ForestEndpointPrimeScale74

-- Coprime cancellation turns equality of small labels into literal equality.
theorem small_label_injective (ell t j k : Nat)
    (hell : 0<ell) (hj : j<ell) (hk : k<ell) (hjk : k<=j)
    (hc : ell.Coprime t) (hd : ell ∣ (j-k)*t) : j=k := by
  have hdiv : ell ∣ j-k := hc.dvd_of_dvd_mul_right hd
  by_cases h : j=k
  · exact h
  · have hp : 0<j-k := by omega
    have hl := Nat.le_of_dvd hp hdiv
    omega

-- The high prime scales cannot support even one proper equality block:
-- the two masses c*L and c*F have lcm c*F*L when F,L are coprime.
theorem no_proper_block (c F L w : Nat)
    (hc : 0<c) (hw : 0<w) (hsmall : w<c*(F*L))
    (hcop : F.Coprime L) (heta : c*L ∣ w) (hs : c*F ∣ w) : False := by
  have hcw : c ∣ w := Nat.dvd_trans (Nat.dvd_mul_right c L) heta
  obtain ⟨k,hk⟩ := hcw
  rw [hk] at heta hs
  have hL : L ∣ k := Nat.dvd_of_mul_dvd_mul_left hc heta
  have hF : F ∣ k := Nat.dvd_of_mul_dvd_mul_left hc hs
  have hd : F*L ∣ k := hcop.mul_dvd_of_dvd_of_dvd hF hL
  have hM : c*(F*L) ∣ w := by
    rw [hk]
    exact Nat.mul_dvd_mul_left c hd
  have hh := Nat.le_of_dvd hw hM
  omega

-- Witness labels j_C+j_k are strictly smaller than a primitive prime.
theorem label_range (f ell jc j : Nat)
    (h1 : jc<f) (h2 : j<f) (hell : 2*f<ell) : jc+j<ell := by omega

-- A positive class j with j*A<M and A>m*n*eta has j*n<f.
theorem witness_bound (j A m n eta f M : Nat)
    (hm : 0<m) (heta : 0<eta) (hA : m*n*eta<A)
    (hM : M=f*m*eta) (hj : j*A<M) : j*n<f := by
  have hle : j*(m*n*eta) <= j*A := Nat.mul_le_mul_left j (Nat.le_of_lt hA)
  have hh : (j*n)*(m*eta) < f*(m*eta) := by
    calc
      (j*n)*(m*eta) = j*(m*n*eta) := by ac_rfl
      _ <= j*A := hle
      _ < M := hj
      _ = f*(m*eta) := by rw [hM,Nat.mul_assoc]
  by_cases hf : j*n<f
  · exact hf
  · have hnot : f<=j*n := by omega
    have := Nat.mul_le_mul_right (m*eta) hnot
    omega

-- For f=qn+r, q>=2, the triangular count is bounded by 3f^2/(4n).
theorem triangle_difference_nonnegative (n q r : Nat) (hq : 2<=q) :
    2*n*n*q+4*n*r <= n*n*q*q+2*n*r*q+3*r*r := by
  have h1 : 2*(n*n*q) <= q*(n*n*q) := Nat.mul_le_mul_right (n*n*q) hq
  have h2 : 2*(2*n*r) <= q*(2*n*r) := Nat.mul_le_mul_right (2*n*r) hq
  have e1 : 2*(n*n*q)=2*n*n*q := by ac_rfl
  have e2 : q*(n*n*q)=n*n*q*q := by ac_rfl
  have e3 : 2*(2*n*r)=4*n*r := by
    calc
      2*(2*n*r) = (2*2)*n*r := by ac_rfl
      _ = 4*n*r := rfl
  have e4 : q*(2*n*r)=2*n*r*q := by ac_rfl
  rw [e1,e2] at h1
  rw [e3,e4] at h2
  omega

-- Scaled hull count for all m<=5n.
theorem hull_budget (n m f I : Nat) (hn : 0<n) (hf : 0<f)
    (hm : m<=5*n) (hI : 4*n*I<=3*m*f*f) : I<=4*f*f := by
  have h := Nat.mul_le_mul_right (f*f) (Nat.mul_le_mul_left 3 hm)
  have e1 : (3*m)*(f*f)=3*m*f*f := by ac_rfl
  have e2 : (3*(5*n))*(f*f)=15*n*f*f := by
    calc
      (3*(5*n))*(f*f) = (3*5)*n*f*f := by ac_rfl
      _ = 15*n*f*f := rfl
  rw [e1,e2] at h
  by_cases hi : I<=4*f*f
  · exact hi
  · have hgt : 4*f*f<I := by omega
    have hgt2 := Nat.mul_lt_mul_of_pos_left hgt (show 0<4*n by omega)
    have e3 : (4*n)*(4*f*f)=16*n*f*f := by
      calc
        (4*n)*(4*f*f) = (4*4)*n*f*f := by ac_rfl
        _ = 16*n*f*f := rfl
    rw [e3] at hgt2
    have hle : 15*n*f*f<=16*n*f*f := by
      exact Nat.mul_le_mul_right f (Nat.mul_le_mul_right f (Nat.mul_le_mul_right n (by decide : 15<=16)))
    omega

-- The small n, Q=2 families are within the 4f hull bound.
theorem q_two_n_one (f m u R I : Nat)
    (hf : 3<=f) (hm : m<=5) (hu : 2*u<f*m)
    (hR : 2*R=u+m+2) (hI : I=R+4) : I<=4*f := by
  have hm' := Nat.mul_le_mul_left f hm
  have e : f*5=5*f := Nat.mul_comm f 5
  rw [e] at hm'
  omega

theorem q_two_n_two (f m u R I : Nat)
    (hf : 5<=f) (hm : m<=9) (hu : 2*u<f*m)
    (hR : 4*R=2*u+m+5) (hI : I=R+4) : I<=4*f := by
  have hm' := Nat.mul_le_mul_left f hm
  have e : f*9=9*f := Nat.mul_comm f 9
  rw [e] at hm'
  omega

-- Exceptional v=2g: all mixed corrections involving C are later than C+2g.
theorem exception_window (g beta t S v C D E M f : Nat)
    (hg : 0<g) (hb : 0<beta) (hbt : beta<t) (ht : t<g)
    (hf : 3<=f) (hM : M=2*f*g) (hC : C+g+beta=M)
    (hS : S+t=2*g) (hD : D=3*g) (hE : C+3*g<E) :
    C+2*g<C+S+g ∧ C+2*g<C+2*S ∧ C+2*g<2*C-g ∧
    C+2*g<C+D ∧ C+2*g<E := by
  have hmul := Nat.mul_le_mul_right g (show 6<=2*f by omega)
  omega

-- At the exceptional collision, the two identical first corrections
-- combine to a single unit one d=2g step later.
theorem exceptional_shift (x V : Int) : -(x*V*V)-(x*V*V)= -(2*x*V*V) := by
  have h : 2*x*V*V=2*(x*V*V) := by ac_rfl
  rw [h]
  omega

end ForestEndpointPrimeScale74
#print axioms ForestEndpointPrimeScale74.small_label_injective
#print axioms ForestEndpointPrimeScale74.no_proper_block
#print axioms ForestEndpointPrimeScale74.label_range
#print axioms ForestEndpointPrimeScale74.witness_bound
#print axioms ForestEndpointPrimeScale74.triangle_difference_nonnegative
#print axioms ForestEndpointPrimeScale74.hull_budget
#print axioms ForestEndpointPrimeScale74.q_two_n_one
#print axioms ForestEndpointPrimeScale74.q_two_n_two
#print axioms ForestEndpointPrimeScale74.exception_window
#print axioms ForestEndpointPrimeScale74.exceptional_shift
