import Std
open Lean.Grind
namespace R6Singleton94
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- A two-by-two symmetric pencil which is identically singular has a
    common radical. The determinant coefficients are the three hypotheses.
    We state the conclusion as an explicit nonzero vector. -/
theorem two_by_two_common_radical {K : Type u} [Field K]
    (a b c d e f : K)
    (h0 : a*c-b*b=0) (h1 : a*f+c*d-2*b*e=0) (h2c : d*f-e*e=0) :
    ∃ x y : K, (x≠0 ∨ y≠0) ∧ a*x+b*y=0 ∧ b*x+c*y=0 ∧
      d*x+e*y=0 ∧ e*x+f*y=0 := by
  by_cases ha : a=0
  . have hb : b=0 := by
      have hh : b*b=0 := by grind
      rcases Field.of_mul_eq_zero hh with h | h <;> exact h
    by_cases hc : c=0
    . by_cases hd : d=0
      . have he : e=0 := by
          have hh : e*e=0 := by grind
          rcases Field.of_mul_eq_zero hh with h | h <;> exact h
        refine ⟨1,0,?_,?_,?_,?_,?_⟩ <;> grind
      . refine ⟨-e,d,Or.inr hd,?_,?_,?_,?_⟩ <;> grind
    . have hd : d=0 := by
        have hh : c*d=0 := by grind
        rcases Field.of_mul_eq_zero hh with h | h
        . exact False.elim (hc h)
        . exact h
      have he : e=0 := by
        have hh : e*e=0 := by grind
        rcases Field.of_mul_eq_zero hh with h | h <;> exact h
      refine ⟨1,0,?_,?_,?_,?_,?_⟩ <;> grind
  . have hsq : (a*e-b*d)*(a*e-b*d)=0 := by grind
    have he : a*e-b*d=0 := by
      rcases Field.of_mul_eq_zero hsq with h | h <;> exact h
    have hh : a*(a*f-b*e)=0 := by grind
    have hf : a*f-b*e=0 := by
      rcases Field.of_mul_eq_zero hh with h | h
      . exact False.elim (ha h)
      . exact h
    refine ⟨-b,a,Or.inr ha,?_,?_,?_,?_⟩ <;> grind

/-- Coefficient equations of f=p+xq, f=u(a+xb)=v(c+xd),
    uvf=0 in the square-zero x extension. If UV is injective on the
    appropriate lower-degree piece, q=-a-alpha*c. -/
theorem singleton_coefficient_reduction {K : Type u} [CommRing K]
    (U V alpha p q a b c d : K)
    (hpa : p=U*a) (hpc : p=V*c)
    (hqa : q=a+U*b) (hqc : q=alpha*c+V*d)
    (hk : U*V*q+(alpha*U+V)*p=0) :
    U*V*(q+a+alpha*c)=0 ∧ U*b=q-a ∧ V*d=q-alpha*c := by
  constructor
  . grind
  constructor <;> grind

/-- Once q=-a-alpha*c and p=UVh, the two image conditions force
    U|2Vh and V|2alpha Uh. Divisibility by relatively prime binary
    linear factors is the analytic bridge. -/
theorem singleton_divisibility {K : Type u} [CommRing K]
    (U V alpha q a b c d h : K)
    (ha : a=V*h) (hc : c=U*h)
    (hqa : q=a+U*b) (hqc : q=alpha*c+V*d)
    (hq : q= -a-alpha*c) :
    U*(b+alpha*h)= -2*V*h ∧ V*(d+h)= -2*alpha*U*h := by
  constructor <;> grind

/-- A nonzero field linear polynomial cannot vanish at two distinct roots. -/
theorem distinct_linear_roots {K : Type u} [Field K]
    (a b r s : K) (hrs : r≠s) (hr : a*r+b=0) (hs : a*s+b=0) : a=0 ∧ b=0 := by
  have h : a*(r-s)=0 := by grind
  have ha : a=0 := by
    rcases Field.of_mul_eq_zero h with h | h
    . exact h
    . exact False.elim (hrs (by grind))
  exact ⟨ha,by grind⟩

/-- In the root-of-unity case, if r^N=s^N=c then a sparse polynomial
    (A*T+B)T^N+C*T+D vanishing at both roots factors by T^N-c.
    This proves the exact coefficient consequence; the polynomial
    multiplicity step is the analytic argument. -/
theorem sparse_root_of_unity {K : Type u} [Field K]
    (A B C D r s c : K) (N : Nat) (hrs : r≠s)
    (hr : r^N=c) (hs : s^N=c)
    (h1 : (A*r+B)*r^N+C*r+D=0)
    (h2 : (A*s+B)*s^N+C*s+D=0) : C= -A*c ∧ D= -B*c := by
  have h1' : (A*c+C)*r+(B*c+D)=0 := by grind
  have h2' : (A*c+C)*s+(B*c+D)=0 := by grind
  have h := distinct_linear_roots (A*c+C) (B*c+D) r s hrs h1' h2'
  exact ⟨by grind,by grind⟩

/-- Vanishing of the normalized second derivative of the four-term sparse
    polynomial at two nonzero distinct points forces its high coefficients
    to be zero. The normalizing factors N*t^(N-2) are nonzero in char zero. -/
theorem sparse_triple_roots {K : Type u} [Field K]
    (A B r s N : K) (hrs : r≠s)
    (hplus : N+1≠0) (hminus : N-1≠0)
    (h1 : (N+1)*A*r+(N-1)*B=0)
    (h2 : (N+1)*A*s+(N-1)*B=0) : A=0 ∧ B=0 := by
  have h := distinct_linear_roots ((N+1)*A) ((N-1)*B) r s hrs (by grind) (by grind)
  constructor
  . rcases Field.of_mul_eq_zero h.1 with h | h
    . exact False.elim (hplus h)
    . exact h
  . rcases Field.of_mul_eq_zero h.2 with h | h
    . exact False.elim (hminus h)
    . exact h

#print axioms two_by_two_common_radical
#print axioms singleton_coefficient_reduction
#print axioms singleton_divisibility
#print axioms distinct_linear_roots
#print axioms sparse_root_of_unity
#print axioms sparse_triple_roots
end R6Singleton94
