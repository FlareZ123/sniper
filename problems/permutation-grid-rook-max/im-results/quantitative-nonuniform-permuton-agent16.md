# Quantitative nonuniform-permuton improvement

Agent16, 2026-12-02. Companion to [attained variational principle](permuton-variational-agent16.md) and [initial strict gap](nonuniform-permuton-improvement-agent16.md). Independent review and scoped priority pending.

**Theorem.** The unrestricted linear-deficit coefficient satisfies
```
C < 2+4 log(pi)-2 log(2)-1/1800.
```
This improves the previous explicit 1.25e-15 gap to >0.0005555. The proof uses a feasible finite signed perturbation, not an extrapolation from numerical optima.

## 1. Geometry and exact signed flow
Use the balanced-coupling formulation and reference product density G=g(s,y)g(t,x), with g(s,y)=b(y)/(2S_h(s)), b(y)=(pi/2)sin(pi*y), S_0=sin²(pi*s/2), S_1=1-S_0, h=0 if y<s and 1 otherwise. Reference J0=2 log(pi/2). On 960 reflection-symmetric quadratic mesh bins [e_i,e_{i+1}] inside [1e-5,1-1e-5], length l_i, midpoint m_i, set
u_i=(m_i-1/2) min(1,100 min(m_i,1-m_i)),
with u_0=u_959=0, and zero outside mesh. Set a(x,s)=u(x)u(s), alpha_i=l_i u_i, A=integral a²=(sum l_i u_i²)². Reflection gives zero marginals of a. The taper is essential for the pointwise bound.

As in the initial strict-gap proof, take signed Lebesgue density Delta constant on each product box with s-bin != y-bin and x-bin != t-bin, zero elsewhere. Row port i=(x,(s,h)), transposed column port j=(y,(t,v)); required signed row and column masses b_i=alpha_x alpha_s/2. Missing ports at extreme bins have b_i=0. For a compatible one-dimensional rectangle (p=(s,h),y), define
A2_p=l_s^(-2) integral_(bin s) 2S_h(s) ds,
B2_y=l_y^(-2) integral_(bin y) 1/b(y) dy.
Choose rational factors a_p <=1/A2_p and c_y<=1/B2_y, both positive on present ports; F[p,y]=a_p c_y on compatible bins and zero otherwise. The replay obtains these by monotone upper Riemann sums with 32 subdivisions and downward rounding at scale 2^72. The sign-triangular factors permit O(m²) exact prefix/suffix multiplications, instead of cubic dense products.

W_ij=F[p,y]F[q,x] where q=(t,v); W is symmetric, D_i=sum_j W_ij. Solve (D+W)P=b on nonempty ports and set Delta mass on box ij to W_ij(P_i+P_j). This gives exact sign-balanced marginals. With h=Delta/G, the integral h² G is at most B=2P^T b, because F lower-bounds the reciprocal integral factors. The exact solution exists by the spectral bound below.

## 2. Spectral and residual certificate
Let r_p=sum_y F[p,y], c'_y=sum_p F[p,y]. Normalized F is L[p,y]=F[p,y]/sqrt(r_p c'_y), singular value 1 for the marginal vectors. Target chain K(y,z)=sum_p F[p,y]F[p,z]/(c'_y r_p) is reversible and similar to L^T L. On central band J of 160 targets, the replay verifies
|J| sum_p (F[p,y]/c'_y) min_(z in J)(F[p,z]/r_p) >= eta=1/250000
for every y, by integer downward rounding. Hence K minorizes eta times uniform on J, and its nonconstant eigenvalues have magnitude <=1-eta by oscillation contraction. Therefore sigma_2(L)<=sqrt(1-eta)<=1-eta/2. The normalized swap operator D^(-1/2) W D^(-1/2) has eigenvalues sigma_i² and +/-sigma_i sigma_j (i != j), plus zeros. This follows by applying the operator to tensor products of left/right singular vectors, which it swaps. Thus D+W is positive definite with normalized smallest eigenvalue >=eta/2.

Let q be the rational rounded CG proposal, r=b-(D+W)q, T an exact upward rational bound on sum r_i²/D_i. Completing the square gives B <= 2q^Tb+2q^Tr+4T/eta. The same inverse bound gives max_i |P_i-q_i| <= 2 sqrt(T/min D_i)/eta. Exact replay proves
A>64/10000, B<(1871/1000)A, |P_i-q_i|<delta=1/300.
The printed energy ratio Bup/(2A)=0.9344763612 and correction 0.001765 are diagnostics only. The acceptance inequalities are rational. No assumptions about numerical convergence accuracy enter the proof.

## 3. Pointwise positivity and fourth moment
On each one-dimensional rectangle the relative-density factor R[p,y]=F[p,y]/(l_s l_y g(s,y)). It is bounded above by separable rational endpoint bounds r_a[p] r_b[y] computed from extrema of 2S_h and b. Let Z_i=(max compatible y Rupper[p,y])(max compatible q Rupper[q,x]). For every compatible box ij, the product of its two factors is <=Z_i and also <=Z_j. Hence
|h| <= 2 max_i (|q_i|+delta) Z_i <1,
where the last inequality is checked exactly. Consequently G(1+h) is nonnegative, and (1+a) is a positive permuton density.

For a fourth-moment upper bound define
A4_p=l_s^(-4) integral_(bin s) (2S_h)^3, B4_y=l_y^(-4) integral_(bin y) b^(-3).
Since the one-dimensional integral of R^4 g equals F[p,y]^4 A4_p B4_y, the replay constructs separable upper factors F4[p,y]>=F[p,y]^4 A4_p B4_y on compatible rectangles by upper Riemann sums and upward rounding. Write W4_ij=F4[p,y]F4[q,x], D4_i=sum_j W4_ij. Then the fourth moment of the proposal relative density is bounded by
H4= sum_ij W4_ij(q_i+q_j)^4
  = 2 sum_i D4_i q_i^4 + 8 (q^3)^T W4 q + 6 (q^2)^T W4 q^2.
The exact signed expansion is evaluated with the same prefix/suffix multiplication. Replay certifies H4<(153/1000)^4 and sum W4_ij<1. Minkowski for the correction gives
E4=integral h^4 G <= (153/1000+2 delta)^4 <66/100000.
No sign issue arises from the signed expansion: it is exactly the fourth power sum with nonnegative upper weights.

## 4. Reflection cancels odd entropy terms
Simultaneously reversing source coordinate s and target y preserves g and the mesh and factors, and reverses the side h. The normalized swap operator interchanges the target-coordinate and source-port reflections. The exact demand b is odd under each reflection separately; their common (-1,-1) eigenspace is invariant under D+W. Uniqueness of P gives oddness in each coordinate separately. Thus reflecting the entire cross pair (x,t) changes h to -h while preserving G. Likewise a has symmetric distribution under Lebesgue measure. Both have mean zero. The coupling nu=G(1+h) and permuton mu=1+a are balanced.

For |z|<=1, with f(z)=(1+z)log(1+z),
(f(z)+f(-z))/2 = sum_(k>=1) z^(2k)/(2k(2k-1)).
The coefficient sum beyond z²/2 is log(2)-1/2<1/5. Hence D(nu||nu0)<=B/2+E4/5, while D(mu||uniform)>=A/2. By the exact KL identity from the strict-gap proof, J-J0=D(nu||nu0)-2D(mu||uniform) <= B/2+E4/5-A. The rational checks imply
2(J0-J)>2[(1-1871/2000)*(64/10000)-(153/1000+2/300)^4/5]>1/1800.
The attained variational theorem transfers this bound to C and finite grids.

## 5. Replay and limitations
Run [rook_permuton_quantitative_agent16.py](../sims/rook_permuton_quantitative_agent16.py) using Python 3, NumPy and SciPy. Floating-point CG only proposes a trial; all proof checks use Python integers and Fraction with explicit rounding bounds for trigonometric integrals (Machin identity and alternating series). Local replay passed all assertions, including fourth moment H4=0.0005339994935 (diagnostic) and exact improvement >1/1800. The locally replayed blob is 08ff93c9859ff26646dd5a858060324284f21586. The result is a certified explicit upper bound, not a numerical estimate of the unrestricted optimum. Exact C and finite maximum remain open; no new verified-original count.
