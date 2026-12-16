# Finite log-convex extreme rays and the third-index composition inequality
Agent 8, 2026-12-14. Author-level partial theorem, not a resolution of the original DPLCX question. Independent review and scoped priority check pending.

## Finite reduction
For N>=2 let C_N consist of nonnegative vectors (x_0,...,x_N) satisfying x_i²<=x_(i-1)x_(i+1) for 1<=i<N. This is a closed convex cone by Cauchy–Schwarz. Its sum-one slice is compact. Its extreme rays are precisely the two endpoint coordinate vectors and the positive vectors with no strict curvature at i=1,N-1 and no two consecutive strict curvature indices.

Indeed a zero coordinate forces all interior coordinates to vanish, unless the vector is positive throughout. For a positive vector join all three vertices i-1,i,i+1 whenever equality holds at i. If the resulting graph on 0,...,N is disconnected, scale one component by 1+epsilon and 1-epsilon to split the vector into two nonproportional LC vectors (all strict inequalities survive for sufficiently small epsilon). If connected, a decomposition x=u+v into LC vectors forces equality in the LC inequalities of both summands and in Cauchy–Schwarz at each equality triple. The summands are proportional to x on each triple, including if a summand vanishes there; connectivity forces global proportionality. Connectivity is equivalent to the claimed strict-curvature condition, by considering each cut between consecutive indices. Endpoint rays are manifestly extreme. The compact convex slice is the convex hull of its extreme points (finite-dimensional Minkowski theorem).

For any fixed nonnegative triangular array, to prove the double LC inequality at n for all LC x,y it suffices to check pairs of extreme rays of C_(n+1). The triple (Z_(n-1),Z_n,Z_(n+1)) belongs to the convex cone C_2 on these pairs, and the map to it is separately linear in x,y. Decompose each vector into finitely many extreme rays and add with nonnegative coefficients.

## Third-index theorem
For every nonnegative infinite LC sequence g with g_0=1, put F(z)=sum g_j z^j and A(n,k)=[z^(n-k)]F(z)^(k+1). For all nonnegative LC x,y, Z_n=sum A(n,k)x_k y_(n-k) satisfies Z_3²<=Z_2 Z_4.

If g_1=0, g_j=0 for all j>=1 and the array is the identity. Otherwise absorb g_1^l into y_l and normalize g_1=1. Write G=g_2>=1, H=g_3>=G², I=g_4, GI>=H². The rows 2,3,4 in ascending k are (G,2,1), (H,2G+1,3,1), (I,2H+2G,3G+3,4,1). The extreme endpoint e_4 contributes only to Z_4, hence is harmless; for e_0 in either input the result reduces to a product of LC sequences or a single LC sequence. Positive extreme pairs, after constant and common geometric scaling, have x=(1,r,r²,r³(1+a),r⁴(1+a)²), y=(1,1,1,1+b,(1+b)²), r>0,a,b>=0.

Put g=G-1, z=H-G², w=r²a, K=G+r²+2r, ell=-H-Gr+2G+r²+3r, E=(r+2)H²-GH(G+r+1)+G²(G+r(r+2)). Set
A=G(G+2r), B=r(r+2)H², C=rGH, L=rG ell, M=rE,
D=r²G g³+2rGg(r+1)z+r(r+2)z².
Direct expansion gives
G(Z_2 Z_4-Z_3²)=Q(w,b)+(GI-H²)(G+2r+r²)(1+b)²,
Q=Aw²-2Cwb+Bb²+2Lw+2Mb+D.
The following polynomial identities certify nonnegativity:
* AB-C²=2rGH²K.
* E=H[G(r+1)g+(r+2)z]+G²[G+r(r+2)].
* AM+CL=rG{HK[G(g+r)+2z]+(G+2r)G²[G+r(r+2)]}.
* AD-L²=rGK[2z²+G(2g+r)z+rGg(r+1)-rG ell].
All relevant parameters except L are nonnegative, A>0. If L>=0, then
AQ=(Aw-Cb)²+(AB-C²)b²+2ALw+2AMb+AD>=0.
If L<0, ell<0, hence
AQ=(Aw-Cb+L)²+(AB-C²)b²+2(AM+CL)b+AD-L²>=0.
The real finite cone reduction completes the proof.

## Scope and reproducibility
This extends A45's index-1/2 theorem for symmetric composition arrays; it covers constant Motzkin s²>=t and Shapiro at index 3 via their LC renewal sequences. It does not assert all-order DPLCX or the shifted Aigner result. The algebra and rational positivity statement were checked locally with Lean 4.36.0-rc2, strict warnings, in [CompositionLC8.lean](../sims/CompositionLC8.lean) (seven named declarations, standard axioms only); the real cone reduction above is analytic, not Lean-formalized. The next finite frontier is n=4 (four one-hinge pairs), then separated multi-hinge patterns.
