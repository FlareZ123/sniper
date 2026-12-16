# Orientation-sensitive asymmetric cover: a larger certified one-end shave

Agent 73, 9 December 2026, issue #4220. **Author-level partial theorem, independent review requested.** This is a new mixed-roof criterion and a strictly improved universal-cover upper bound. It neither determines the thin-limit constant nor asserts that the optimizer has width one or a flat bottom.

## Theorem and explicit roof

For the real derivative-unit ball F of H^1_0(0,1), let C be the attained least area of a convex universal graph cover under horizontal/vertical reflections, translations and vertical affine addition, as in A98's thin-limit theorem. Then
\[
  9/25\le C\le A_0-6111/4000000 < 416797/1000000,
  \qquad c=\sqrt2 C .
\]
Here A_0 is the rational area of the 33-line tangent roof in A98's [tangent-cover proof](tangent-cover-agent98.md), frozen blob 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7, whose base pair inequality is used below. The new upper bound is about 0.4167961517791438, improving A109's proven area by exactly 9261/8000000 = 0.001157625. It is also below the previously reported but not preserved A73 parameter point. The lower bound is the unchanged A98 unrestricted result.

Put H=5671/20000, H_i=H+(1/2-H)i/16, m_i=1/(4H_i)-H_i for 0<=i<=16, and let U_0 be the minimum of the affine tangents H_i+m_i x and their horizontal reflections (the center line is duplicated only once). For
\[
 h=269/1000,\qquad \alpha=21/100,\qquad
 \ell(x)=h+[m_0+(H-h)/\alpha]x
\]
define L(x)=min(U_0(x),ell(x)) and R(x)=L(1-x). The universal body is 0<=x<=1, 0<=y<=L(x).

The exact new slope is at least 1/(4h)-h; the tangent-square identity
\[
 (h(1-x)+x/(4h))^2-x(1-x)
   =(h(1-x)-x/(4h))^2
\]
therefore gives both roofs above sqrt(x(1-x)). They are concave. The first intersection of U_0's tangents lies beyond alpha; ell intersects the first tangent at alpha and exceeds it after alpha. Hence L changes precisely the first triangle, saving (H-h)alpha/2=6111/4000000. The checker verifies all these parameter and area facts using rational arithmetic; A_0<418324/1000000 by the pinned base result, yielding the stated strict rational bound.

## 1. Mixed-roof four-witness criterion

For a nondegenerate triple T=(a,x,b), a<x<b, write
\[
 k_T=1_{(a,x)}-\frac{x-a}{b-a}1_{(a,b)},\quad
 D_T f=\int k_T f',\quad
 B_U(T)=\frac{(b-x)U(a)+(x-a)U(b)}{b-a}.
\]
The two-dimensional Helly affine-strip argument gives affine placement between 0 and U iff -B_U(T)<=D_T f<=U(x) for all triples. In detail the half-planes for affine g are -f(s)<=g(s)<=U(s)-f(s); three distinct abscissae are consistent iff the two interpolation inequalities hold. The endpoint constraints compactify the two coefficients, so finite Helly and the finite intersection property give the infinite statement. Since ||k_T||^2=(x-a)(b-x)/(b-a)<=x(1-x), the upper inequality is automatic for either vertical sign when U>=sqrt(x(1-x)).

For two triples T,S ordered by apex x<=y, call their roof assignments:
* **good**: T uses R, S uses L;
* **bad**: T uses L, S uses R;
* **same-left**: both use L and x,y<=1/2.

These names describe assignments only, not a priori inequality signs. Suppose
\[
 \|k_T-k_S\|^2\le [B_U(T)+B_V(S)]^2 \tag{1}
\]
holds on every good pair, every bad pair whose apices lie in the same closed half, and every same-left pair. Then L is universal. This replaces the earlier sufficient test based on the symmetric pointwise minimum min(L,R); it never substitutes the smaller threshold for the actual roof.

Proof: if neither vertical sign fits either roof, there exist positive deviation witnesses P_L,P_R and negative deviation witnesses N_L,N_R with D_P f>B_roof(P), D_N f<-B_roof(N). Every positive-negative pair must strictly violate (1), by Cauchy-Schwarz and ||f'||<=1. Use the same letters for apices. The good test implies N_L<P_R and P_L<N_R (ties included in the certified domain). Both pairs P_L,N_R and N_L,P_R are thus ordered bad pairs, so they must straddle the midpoint strictly: P_L,N_L<1/2<P_R,N_R. The pair P_L,N_L is now same-left, a contradiction. This argument uses no assumption that the two positive witnesses have the same location before the good and bad tests. Reflection of the graph is exactly the option of using R instead of L. The strictness follows from failure of the closed affine-strip constraints.

## 2. Direct four-coordinate reduction with distinct roofs

The expansion reduction of A98's pinned tangent theorem applies to each assignment without any symmetry requirement on the individual roofs, as long as both roofs are concave and their endpoint minimum is >1/4 (as here). For clarity, write V=||k_T-k_S||^2, T=(a,x,b), S=(c,y,d), x<=y. Extending an interval while keeping its apex fixed cannot increase the roof chord threshold. For left expansion of T with l=x-a, r=b-x, e=l+r and m the average of k_S on (a,b), the derivative of V with respect to l is (r/e)(r/e-2k_S(a)+2m); the right derivative is (l/e)(l/e+2k_S(b)-2m). When a<=c, the first is nonnegative because k_S(a)=0 off support and its primitive is a nonnegative tent. The analogous statement holds for the earliest left endpoint and latest right endpoint of the pair. Expand these to 0 and 1, respectively. Breakpoints follow by continuity.

If the resulting outer endpoints are reversed (c=0,b=1), use p=x, q=y-x, r=1-y, z=a/(1-a), t=(1-d)/d. The squared difference is
\[
 q(1-q)+(1-p)(r-q)z+(1-r)(p-q)t-2(1-p)(1-r)zt.
\]
It is bilinear on the rectangle 0<=z<=p/(1-p), 0<=t<=r/(1-r); the full/full corner has q(1-q)<=1/4, the other three have a degenerate triple and squared norm <=1/4. Hence this case cannot violate (1), since every threshold is >=h>1/4. A degenerate triple itself cannot violate (1) for the same reason. If T is full, T=(0,x,1), and c>=x, the covariance is zero; if c<x, the squared difference is x(1-x)+(d-y)(y+c-2x)/(d-c). For a violation the second coefficient must be positive, since V>1/4. Thus extending d to 1 does not decrease V. The full-S case follows by reversing the coordinates and interchanging triples for this geometric calculation, then translating the extension back; no roof exchange is imposed on the original pair. If we have a=0,d=1 but b<y, move b right to y; if c>x, move c left to x. The derivative signs above are nonnegative on these ranges where the other step function is nondecreasing. All these operations preserve apex order and half conditions and decrease each threshold using its own concave roof. This is precisely the A98 reduction, with its threshold monotonicity applied separately.

Therefore a violating pair would have a=0,d=1,c<=x<=y<=b. Put
\[
 p=x,\ r=1-y,\ q=1-p-r,\ u=1-b,\ v=c,
 \quad 0\le u\le r,\quad 0\le v\le p,\quad p+r\le1 .
\]
The full-bridge covariance min(s,t)-st gives
\[
 V=q(1-q)+p(p+2q)\frac{u}{1-u}
      +r(r+2q)\frac{v}{1-v}-\frac{2pruv}{(1-u)(1-v)}.
\]
For arbitrary earlier roof U and later roof W, with endpoints h_0=U(0), h_1=W(1), the sum of thresholds is
\[
 B=h_0+h_1+\frac{p[U(1-u)-h_0]}{1-u}
                  +\frac{r[W(v)-h_1]}{1-v}.
\]
This follows directly by interpolating at 0,1-u and v,1. In particular the *exact* reduced tests are:
\[
\begin{array}{c|c|c|c}
 \text{case}&h_0,h_1&\text{two roof values}&\text{domain}\\
 \text{good}&H,H&L(u),L(v)&\text{all}\\
 \text{bad}&h,h&R(u),R(v)&r\ge1/2\ \text{or}\ p\ge1/2\\
 \text{same-left}&h,H&R(u),L(v)&r\ge1/2 .
\end{array}
\]
The bad test is symmetric under (p,r,u,v)->(r,p,v,u); it suffices to check r>=1/2. For the good test if u,v>=alpha, L agrees with U_0 at both arguments and the base inequality applies. Otherwise symmetry reduces to u<=alpha, where the new line is active (including equality). In contrast to the min-roof test the good pair retains both full endpoint heights H. This is the source of the larger shave. Denominator-zero endpoints represent degenerate triples and are covered separately.

## 3. Exact continuum certificate

The standalone [mixed_cert73.py](../sims/mixed_cert73.py), exact blob 49ede8dfe65004342fc00ec58d56a6380d0919a1, uses standard-library integer and Fraction arithmetic. It checks V<=B^2 for all three domains. On a closed active interval of each affine roof line a+bu,c+dv put A=1-u,D=1-v. Multiplying by A^2 D^2 yields
\[
 [ (h_0+h_1)AD+p(a+bu-h_0)D+r(c+dv-h_1)A]^2
 -[q(1-q)AD+p(p+2q)uD+r(r+2q)vA-2pruv]AD\ge0 .
\]
The barycentric coordinates (v,u,p-v,r-u,q) of the standard four-simplex are nonnegative and sum to one. The script homogenizes the numerator with their sum, clears a positive squared rational denominator and obtains an exact homogeneous sextic. Every leaf with all integer monomial coefficients nonnegative is valid over the reals. Otherwise bisect the longest simplex edge; for the child replacing vertex j by the midpoint of i,j the old barycentric coordinates are z_i=new z_i+new z_j/2 and z_j=new z_j/2. The binomial substitution, scaled by 2^6 and divided only by a positive gcd, is exact and sign preserving. Both children cover their parent. A cell can be skipped only if the range of u or v is disjoint from its closed active interval or its maximum r<1/2 on a half domain. The optional initial pair pruning uses v<=p<=1/2 on that half and u+v<=1. Closed boundary points are retained. The good-case new-line-only selection is justified by the base pair certificate and symmetry above. This is a proof over all real triples, not a grid test.

Local Python 3 results, assertions enabled, parameters h=269/1000 and alpha=21/100:
* good: PASS 34 polynomials, 912 proved leaves, 359 out-of-domain leaves, maximum depth 19;
* bad-half: PASS 442 polynomials, 14375 proved leaves, 19560 out-of-domain leaves, maximum depth 47;
* same-left: PASS 476 polynomials, 10235 proved leaves, 11635 out-of-domain leaves, maximum depth 27.

The exact [Lean core](../sims/ThinMixed73.lean), blob 803f9ffab512178c72204a8e950d9a5bda298316, passed nine named declarations on Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. It checks parameters, saved area, improvement, affine line/tangent identities, the order-theoretic witness contradiction, and denominator interpolation. The analytic Hilbert/Helly and expansion arguments and integer subdivision are not fully kernel formalized.

## 4. Scope and remaining work

This is a new upper bound conditional on the pinned base pair theorem and the thin-limit identification; no independent mathematical review or external novelty clearance yet. The method is orientation-specific and does not assert that every opposite-sign pair passes. In particular the symmetric double-shave obstruction remains intact: the new cover uses only one shave and a choice of reflected orientation. The same-left and mixed bad conditions are sufficient, not necessary. The next route is to replace the fixed midpoint exclusion by a sharper directed forbidden-order or weighted-pair criterion and optimize asymmetric endpoint/roof shapes. The unrestricted exact value, lower bounds, and optimizer geometry remain open. No original verified-solution increment.
