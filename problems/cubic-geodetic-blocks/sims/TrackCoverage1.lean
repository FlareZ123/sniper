import Std

set_option warningAsError true

namespace TrackCoverage1

/-- A track visit contributes r or r+1 mixed-run incidences. -/
theorem windowCount (r t : Nat) (hr : 1 <= r) (ht : t = 1 \/ t = 2) :
    t + (r-1) = r + (t-1) := by omega

/-- Exact angle accounting and the visit cap give a one-angle bound.
    Here b counts bad visits, a all visits, T type10 mates, q all root visits. -/
theorem angleBound (r q a b T C W : Nat)
    (ha : 0 < a) (hb : b <= a)
    (hC : C = q + 2*b + T) (hW : W = r*a+b)
    (hcap : W <= C*a) : r+1 <= q+2*a+T := by
  by_cases hn : r+1 <= q+2*a+T
  · exact hn
  · have hlt : q+2*a+T <= r := by omega
    have hm : (q+2*a+T)*a <= r*a := Nat.mul_le_mul_right a hlt
    have hm2 : C <= q+2*a+T := by omega
    have hm3 : C*a <= (q+2*a+T)*a := Nat.mul_le_mul_right a hm2
    have hb0 : b = 0 := by omega
    have hlt2 : C < q+2*a+T := by omega
    have hm4 : C*a < (q+2*a+T)*a := Nat.mul_lt_mul_of_pos_right hlt2 ha
    omega

/-- Summing the angle bound over two positive angles. -/
theorem twoAngle (r q k a1 a2 T1 T2 : Nat)
    (hq : a1+a2=q) (hT : T1+T2<=2*k)
    (h1 : r+1<=q+2*a1+T1) (h2 : r+1<=q+2*a2+T2) :
    r <= 2*q+k-1 := by omega

/-- Summing the angle bound over all three positive angles. -/
theorem threeAngle (r q k a1 a2 a3 T1 T2 T3 : Nat)
    (hq : a1+a2+a3=q) (hT : T1+T2+T3=2*k)
    (h1 : r+1<=q+2*a1+T1) (h2 : r+1<=q+2*a2+T2)
    (h3 : r+1<=q+2*a3+T3) : 3*(r+1)<=5*q+2*k := by omega

/-- For odd k>=3 a low root with at least two occupied angles
    forces r<=3k-3. -/
theorem oddLow (r q k s : Nat) (hk : k>=3) (hkodd : k%2=1)
    (hq : q<=k) (hs : s=2 \/ s=3)
    (he : s=2 -> q%2=0)
    (h2 : s=2 -> r+1<=2*q+k)
    (h3 : s=3 -> 3*(r+1)<=5*q+2*k) : r<=3*k-3 := by
  rcases hs with h | h
  · have := he h; have := h2 h; omega
  · have := h3 h; omega

/-- At a positive one-angle root, zero-angle incidences are at least
    2q+2q' where q' is the zero-edge neighbor's visit count. -/
theorem zeroAngle (q k q' T C : Nat)
    (hT : T+2*q'<=2*k) (hC : C+T=2*q+2*k) : 2*q+2*q'<=C := by omega

/-- Core aggregate of the zero-angle incidence bound. -/
theorem zeroAggregate (N X kz Y C : Nat)
    (hY : Y+kz=X) (hC : 2*kz+2*X+2*Y<=C) (hN : C<=4*N) :
    X<=N /\ kz+X<=2*N := by omega

/-- Weighted F2 run-count inequality. K=2k-1, L=2r+3,
    Q2 is the number of mixed cycles, U the sum of their run counts. -/
theorem mixedRun (K Q2 U N1 : Nat)
    (h : U+(K-1)*N1<=K*Q2) :
    (K-1)*N1<=K*Q2-U := by omega

/-- The k=3 boundary follows from the odd-k bound and r>=8. -/
theorem noThree (r : Nat) (hr : 8<=r) (h : r<=3*3-3) : False := by omega

/-- At k=4,r>=14 a positive low root has one angle and q>=4. -/
theorem fourLow (r q : Nat) (hr : 14<=r) (hq : q<=4) (he : q%2=0)
    (h : r+1<=3*q+8) : q=4 := by omega

/-- At k=4,r=14 the exact global N1 bounds are incompatible:
    N1>=2n/5 and N1<=36n/93. -/
theorem noFourFourteen (n N1 : Nat) (hn : 0<n)
    (hlower : 2*n<=5*N1) (hupper : 93*N1<=36*n) : False := by omega

#print axioms windowCount
#print axioms angleBound
#print axioms twoAngle
#print axioms threeAngle
#print axioms oddLow
#print axioms zeroAngle
#print axioms zeroAggregate
#print axioms mixedRun
#print axioms noThree
#print axioms fourLow
#print axioms noFourFourteen

end TrackCoverage1
