namespace Kemeny11

theorem margin_coverage (r l j d : Int) (hd : 2 ≤ d) (hdr : d ≤ r)
    (hj : 0 ≤ j) (hjr : j < r) (hl : 1 ≤ l)
    (capacity : l = 1 → d-1 ≤ j → j = d-1) :
    if d-1 ≤ j then
      0 < margin6 r l j d r (j-d+1) ∨ (l=1 ∧ r=d ∧ j=d-1)
    else 0 < margin6 r l j d (r-1) (r-d+j) := by
  by_cases hA : d-1 ≤ j
  · simp only [if_pos hA]
    by_cases hL : l=1
    · have hJ := capacity hL hA
      by_cases hR : r=d
      · exact Or.inr ⟨hL,hR,hJ⟩
      · apply Or.inl
        have h := case_A2 0 (d-2) (r-d-1) 0 (by omega) (by omega) (by omega) (by omega)
        have e1 : 3+(d-2)+(r-d-1)=r := by omega
        have e2 : 1+(d-2)=j := by omega
        have e3 : 2+(d-2)=d := by omega
        have e4 : j-d+1=0 := by omega
        rw [e1,e2,e3] at h
        simpa [hL,e4] using h
    · apply Or.inl
      have h := case_A1 (j-d+1) (d-2) (r-j-1) (l-2) (by omega) (by omega) (by omega) (by omega)
      have e1 : 2+(d-2)+(j-d+1)+(r-j-1)=r := by omega
      have e2 : 2+(l-2)=l := by omega
      have e3 : 1+(d-2)+(j-d+1)=j := by omega
      have e4 : 2+(d-2)=d := by omega
      rwa [e1,e2,e3,e4] at h
  · simp only [if_neg hA]
    have h := case_B j (d-j-2) (r-d) (l-1) (by omega) (by omega) (by omega) (by omega)
    have e1 : 2+j+(d-j-2)+(r-d)=r := by omega
    have e2 : 1+(l-1)=l := by omega
    have e3 : 2+j+(d-j-2)=d := by omega
    have e4 : 1+j+(d-j-2)+(r-d)=r-1 := by omega
    have e5 : j+(r-d)=r-d+j := by omega
    rwa [e1,e2,e3,e4,e5] at h

def q (N r : Int) : Int := 2*N+r*(r-1)
def scoreNumerator (N r : Int) : Int :=
  6*(N-r-1)*(q N r)^2+(9-12*(N-r)^2)*q N r+2*(N-r)*(4*(N-r)^2-1)+6*r^3

def stepPoly (r l : Int) : Int :=
  16*l^4+(32*r^2+64*r)*l^3+(12*r^4+36*r^3-36*r^2-96*r-64)*l^2
  -(12*r^5+84*r^4+192*r^3+164*r^2+100*r)*l
  -(3*r^7+24*r^6+75*r^5+108*r^4+78*r^3+36*r^2)

theorem step_identity (r l : Int) :
  scoreNumerator (r+l) (r+1)*(q (r+l) r)^2-scoreNumerator (r+l) r*(q (r+l) (r+1))^2 = 2*r*stepPoly r l := by
  unfold scoreNumerator q stepPoly
  grind

theorem step_boundary (r : Int) : stepPoly r 2 = -3*r*(r^6+8*r^5+33*r^4+76*r^3+106*r^2+84*r+24) := by
  unfold stepPoly
  grind

def scoreNumeratorDerivative (N r : Int) : Int :=
  -6*(q N r)^2+12*(N-r-1)*q N r*(2*r-1)+24*(N-r)*q N r
  +(9-12*(N-r)^2)*(2*r-1)-2*(12*(N-r)^2-1)+18*r^2

def derivPoly (N x : Int) : Int :=
  -6*x^6-18*x^5-(60*N+4)*x^4+(24*N^2-240*N+22)*x^3
  +(36*N^2-336*N+21)*x^2+(16*N^3+12*N^2-220*N+7)*x+8*N^3-46*N

theorem derivative_identity (N r : Int) :
  scoreNumeratorDerivative N r * q N r - 2*scoreNumerator N r*(2*r-1) = derivPoly N (r-1) := by
  unfold scoreNumeratorDerivative scoreNumerator q derivPoly
  grind

theorem derivative_right (y : Int) : derivPoly (3+y) (1+y) =
  -(6*y^6+90*y^5+576*y^4+1962*y^3+3679*y^2+3569*y+1388) := by
  unfold derivPoly
  grind

end Kemeny11
#print axioms Kemeny11.margin_coverage
#print axioms Kemeny11.step_identity
#print axioms Kemeny11.step_boundary
#print axioms Kemeny11.derivative_identity
#print axioms Kemeny11.derivative_right
