import Std

namespace SmallNumerator44

def S0 (q : Int) : Int := 1+q+q^2+q^3+q^4+q^5
def S1 (q : Int) : Int := 1+2*q+3*q^2+4*q^3+5*q^4+6*q^5

def Nc (t q : Int) : Int :=
  1 + t*(q^6+6*q^5+5*q^4+4*q^3+3*q^2+2*q) +
  t^2*(3*q^12+6*q^11+6*q^10+6*q^9+6*q^8+6*q^7+5*q^6) +
  t^3*(q^17+2*q^16+3*q^15+4*q^14+5*q^13+3*q^12)

def Ni (t q : Int) : Int :=
  t*(3*q^5+5*q^4+4*q^3+3*q^2+2*q+1) +
  t^2*(q^12+4*q^11+6*q^10+6*q^9+6*q^8+6*q^7+6*q^6+3*q^5) +
  t^3*(-q^18+q^17+2*q^16+3*q^15+4*q^14+5*q^13+5*q^12+2*q^11) + t^4*q^18

set_option maxHeartbeats 0 in
theorem closed_reduced (t q : Int) :
  let z := t*q^6
  let w := t^2*q^13
  (1-z)*Nc t q = t*(1-w)*(S1 q*(1-z)+6*z*S0 q)+(1-t)*(1+2*z^2+3*z^3) := by
  dsimp [Nc,S0,S1]; grind (ringSteps := 1000000)

set_option maxHeartbeats 0 in
theorem interior_reduced (t q : Int) :
  let z := t*q^6
  let w := t^2*q^13
  (1-z)*Ni t q = t*(1-w)*(S1 q*(1-z)+6*z*S0 q)+(1-t)*z^2*(1+z)*(1+2*z^2)
    -(1-t)*(1-w)*t*q^5*(5*(1-z)-2*(1-z)^2) := by
  dsimp [Ni,S0,S1]; grind (ringSteps := 1000000)

-- (dilation, degree, coefficient) in the exact reduced interior numerator.
def terms : List (Int × Int × Int) :=
  [(1,5,3),(1,4,5),(1,3,4),(1,2,3),(1,1,2),(1,0,1),
   (2,12,1),(2,11,4),(2,10,6),(2,9,6),(2,8,6),(2,7,6),(2,6,6),(2,5,3),
   (3,18,-1),(3,17,1),(3,16,2),(3,15,3),(3,14,4),(3,13,5),(3,12,5),(3,11,2),
   (4,18,1)]

set_option maxHeartbeats 0 in
theorem terms_poly (t q : Int) :
    (terms.map fun x => x.2.2 * t^x.1.toNat * q^x.2.1.toNat).sum = Ni t q := by
  simp [terms,Ni]
  grind (ringSteps := 1000000)

theorem face : ∀ x ∈ terms, x.2.1 - 6*x.1 ≤ 0 := by decide

theorem face_terms : terms.filter (fun x => x.2.1 - 6*x.1 == 0) = [(2,12,1),(3,18,-1)] := by decide

/-- For any three positive powers of the primitive binomial denominator,
    precisely the negative top-face term can contribute to the exposed
    last monomial. Variables i,j,k index the geometric multipliers in t,z,w. -/
theorem unique_negative (a b c i j k M K L : Int)
    (hx : (a,b,c) ∈ terms)
    (hi : 0 ≤ i ∧ i < M) (hj : 0 ≤ j ∧ j < K) (hk : 0 ≤ k ∧ k < L)
    (he : a+i+j+2*k=K+2+2*(L-1))
    (hf : b+6*j+13*k=6*(K+2)+13*(L-1)) :
    a=3 ∧ b=18 ∧ c= -1 ∧ i=0 ∧ j=K-1 ∧ k=L-1 := by
  have hw := face (a,b,c) hx
  simp at hw
  have h0 : b-6*a=0 ∧ i=0 ∧ k=L-1 := by omega
  have hmem : (a,b,c) ∈ terms.filter (fun x => x.2.1 - 6*x.1 == 0) := by
    simp [hx,h0.1]
  rw [face_terms] at hmem
  simp at hmem
  rcases hmem with h|h <;> omega

#print axioms closed_reduced
#print axioms interior_reduced
#print axioms terms_poly
#print axioms face
#print axioms face_terms
#print axioms unique_negative
end SmallNumerator44
