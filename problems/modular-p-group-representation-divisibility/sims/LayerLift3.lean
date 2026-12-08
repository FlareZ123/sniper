import Std
namespace LayerLift3

private theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · have hn : 0 <= -x := by omega
    have hp := Int.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    omega

/-- Endpoint inequality from the top and the first socle-layer bound. -/
theorem rankEndpoint (g c m u L : Int)
    (hg : 2 <= g) (hc : 2 <= c) (hm : 0 <= m)
    (hTop : g*(m-u) <= L)
    (hSoc : (c+g-1)*m-g*u <= c*L) :
    g*g*(m*m-u*u) <= (2*g-1)*m*L := by
  let v := g*u-(g-1)*m
  let z := g*g*(u*u-m*m)+(2*g-1)*m*L
  have hz : z = v*v+2*(g-1)*m*v+(2*g-1)*m*(L-m) := by
    dsimp [z,v]
    grind
  have hs := sq_nonneg v
  have hgm : 0 <= (2*g-1)*m := Int.mul_nonneg (by omega) hm
  have hzt : 0 <= z := by
    by_cases hv : v <= 0
    · have hLM : 0 <= L-m+v := by
        dsimp [v]
        have h : L-m+(g*u-(g-1)*m) = L-g*(m-u) := by grind
        omega
      have hp := Int.mul_nonneg hgm hLM
      have hq := Int.mul_nonneg hm (show 0 <= -v by omega)
      have he : z = v*v+(2*g-1)*m*(L-m+v)+m*(-v) := by grind
      omega
    · have hv' : 0 <= v := by omega
      have hLM : 0 <= c*(L-m)+v := by
        dsimp [v]
        have h : c*(L-m)+(g*u-(g-1)*m) = c*L-((c+g-1)*m-g*u) := by grind
        omega
      have hcgm : 0 <= 2*c*(g-1)-(2*g-1) := by
        have hp := Int.mul_nonneg (show 0 <= c-2 by omega) (show 0 <= g-1 by omega)
        have he : 2*c*(g-1)-(2*g-1) = 2*((c-2)*(g-1))+2*g-3 := by grind
        omega
      have hp := Int.mul_nonneg hgm hLM
      have hq := Int.mul_nonneg (Int.mul_nonneg hcgm hm) hv'
      have hs' := Int.mul_nonneg (show 0 <= c by omega) hs
      have he : c*z = c*(v*v)+(2*g-1)*m*(c*(L-m)+v)+(2*c*(g-1)-(2*g-1))*m*v := by grind
      have hcz : 0 <= c*z := by omega
      by_cases hn : 0 <= z
      · exact hn
      · have hneg : c*z < 0 := Int.mul_neg_of_pos_of_neg (by omega) (by omega)
        omega
  dsimp [z] at hzt
  have he : g*g*(u*u-m*m) = -(g*g*(m*m-u*u)) := by grind
  omega

/-- The extra layer for a rank-two algebra with radical dimensions 6,3. -/
theorem rankTwoEndpoint (m u L : Int) (hm : 0 <= m)
    (hL : 5*m-3*u <= 3*L) :
    3*(m*m-u*u) <= 2*m*L := by
  have hs := sq_nonneg (3*u-m)
  have hp := Int.mul_nonneg (show 0 <= 2*m by omega) (show 0 <= 3*L-5*m+3*u by omega)
  have he : 3*(2*m*L-3*(m*m-u*u)) = (3*u-m)*(3*u-m)+2*m*(3*L-5*m+3*u) := by grind
  omega

/-- Interpolation between a real-valued threshold (scaled to integers)
and the all-fixed endpoint. The actual fraction u/m need not be formed. -/
theorem endpointInterpolate (N R K M U L : Int)
    (hN : N = K+M) (hR : R <= K) (hM : 0 <= M)
    (hpos : 0 < N-R)
    (h0 : (N-R)*(M*M-U*U) <= 2*R*M*L)
    (h1 : (N-R)*M <= N*L) :
    (N-R)*(N-R) <= (K-R)*(K-R)+2*K*L+U*U := by
  let z := (K-R)*(K-R)+2*K*L+U*U-(N-R)*(N-R)
  have hp := Int.mul_nonneg (show 0 <= 2*(K-R) by omega) (show 0 <= N*L-(N-R)*M by omega)
  have he : (N-R)*z = 2*R*M*L-(N-R)*(M*M-U*U)+2*(K-R)*(N*L-(N-R)*M) := by
    dsimp [z]
    subst N
    grind
  have hz : 0 <= (N-R)*z := by omega
  by_cases hn : 0 <= z
  · dsimp [z] at hn
    omega
  · have hneg : z < 0 := by omega
    have hp' := Int.mul_neg_of_pos_of_neg hpos hneg
    omega

/-- Replacing the exact real threshold by its ceiling and the squares
by the integral triangular/binomial terms costs at most n/2+1/2. -/
theorem rounded (D R n r k u L E : Int)
    (hD : 1 <= D) (hn : 0 <= n) (hr : 0 <= r)
    (hk : r <= k) (hu : 0 <= u) (hku : k+u <= n)
    (hb0 : R*n <= D*r) (hb1 : D*r <= R*n+D-1)
    (hq : ((D-R)*n)*((D-R)*n) <= (D*k-R*n)*(D*k-R*n)+D*D*(2*k*L+u*u))
    (hE : (k-r)*(k-r+1)+2*k*L+u*(u-1) <= 2*E) :
    ((D-R)*n)*((D-R)*n) <= 2*D*D*E+D*D*n+(D-1)*(D-1) := by
  let a := k-r
  let b := D*r-R*n
  have ha0 : 0 <= a := by dsimp [a]; omega
  have hab : a+u <= n := by dsimp [a]; omega
  have hb : 0 <= b := by dsimp [b]; omega
  have hbD : b <= D-1 := by dsimp [b]; omega
  have hD0 : 0 <= D := by omega
  have hDsq := Int.mul_nonneg hD0 hD0
  have hp := Int.mul_nonneg (Int.mul_nonneg hD0 ha0) (show 0 <= D-b by omega)
  have hpb := Int.mul_nonneg (show 0 <= D-1-b by omega) (show 0 <= D-1+b by omega)
  have hs := Int.mul_nonneg hDsq (show 0 <= n-a-u by omega)
  have he : (D*k-R*n)*(D*k-R*n)+D*D*(2*k*L+u*u) =
      D*D*((k-r)*(k-r+1)+2*k*L+u*(u-1))+D*D*(a+u)+b*b-2*D*a*(D-b) := by
    dsimp [a,b]
    grind
  have he' : (D-1-b)*(D-1+b) = (D-1)*(D-1)-b*b := by grind
  have hpE := Int.mul_nonneg hDsq (show 0 <= 2*E-((k-r)*(k-r+1)+2*k*L+u*(u-1)) by omega)
  have hpE' : D*D*(2*E-((k-r)*(k-r+1)+2*k*L+u*(u-1))) = 2*D*D*E-D*D*((k-r)*(k-r+1)+2*k*L+u*(u-1)) := by grind
  have heS : D*D*(n-a-u)=D*D*n-D*D*(a+u) := by grind
  have heP : 2*D*a*(D-b) = 2*((D*a)*(D-b)) := by grind
  omega

#print axioms rankEndpoint
#print axioms rankTwoEndpoint
#print axioms endpointInterpolate
#print axioms rounded
end LayerLift3
