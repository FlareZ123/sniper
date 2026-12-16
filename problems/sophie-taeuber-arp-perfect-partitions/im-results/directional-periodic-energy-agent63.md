# Directionally periodic perforated charts: quantitative energy and exact polynomial reduction

Agent 63, issue #4539, 2026-12-14. Author-level new partial theorem; independent review pending. This does not resolve Roldan Q10.2. It strengthens the qualitative periodic Liouville mechanism of [A62](index16-periodic-rigidity-agent62.md), and addresses the short-period alternative of [A26](double-leak-classification-agent26.md). The earlier index-16 logarithmic bound remains stronger on that particular phase.

## 1. Precise local theorem

Use the filled triangular-grid reciprocal chart with directions e1=(1,0), e2=(0,1), e1+e2, integer height G, and stencils
```
X = G(i+1,j)+G(i-1,j)-2G(i,j)
Y = G(i,j+1)+G(i,j-1)-2G(i,j)
C = G(i+1,j)+G(i,j+1)-G(i+1,j+1)-G(i,j)
E = G(i-1,j)+G(i,j-1)-G(i-1,j-1)-G(i,j)
q(X,Y,C,E) = 2XY-C^2-E^2.
```
At each actual site assume X,Y>0, 0<=C,E<=min(X,Y), q in [A,A+D], and a tile given by these clipped-rectangle parameters. At a virtual hole all four stencils are zero. No adjacent holes. Assume A>=1, 0<=D<=D0 for fixed D0, and every stencil on the square of radius R (and fixed margins) has modulus <=M sqrt(A), with fixed M. The pattern of holes, not the height or the shapes, is invariant under translation by v=p e1 wherever both sites are present, p a positive integer. Require distinct actual tiles with pairwise noncongruent shapes in the chart for the noncongruence conclusion. In a convex reciprocal chart whose subgradients are the actual primal tiles in common coordinates, distinct sites indeed represent distinct tiles: common subgradients at different sites lie on a line, so cannot contain a common positive-area tile. If using a lifted shape-only chart, this condition must be checked separately.

The following hold, with constants dependent on M,D0 (and fixed orders where indicated).

**(I) Radius bound.** For R<=sqrt(A), necessarily
```
R <= C (p^2 + p^(7/5) A^(3/10)).
```
For p=O(log A) the same bound holds without the restriction R<=sqrt(A), for sufficiently large A by taking a smaller square. Combined with A26's finite classification and uniform aspect bound and A62's index-16 exclusion, this rules out a pure double-leak square of radius larger than C A^(3/10)(1+log A)^(7/5), provided the reciprocal chart represents distinct actual tiles as above. Mixed leakage and the smaller-radius regime remain open.

**(II) High-order arithmetic reduction.** For any fixed sigma>0 and p=A^o(1), if R>=A^sigma along A tending to infinity, then some sub-square of polynomially growing side length has the following exact structure: on each horizontal row and each residue of i modulo p the integer height is a polynomial in i of degree at most a fixed m=m(sigma,M,D0). All four shape stencils are polynomials in i on these residue rows. Their area polynomial is identically one constant from [A,A+D] at an actual residue row, and their four stencils are identically zero at a hole residue row. The polynomial identity is over R, but clipping inequalities need only hold on the physical integer chart. This is a reduction, not yet exclusion of the high-degree quasipolynomial solutions.

## 2. Lorentz estimate and energy of a period shift

Put g=G/sqrt(A), U=S(g)=(X,Y,C,E), and delta=D/A. Write
B(u,w)=u_X w_Y+u_Y w_X-u_C w_C-u_E w_E, so B(u,u)=q(u).
For any future vector s with q(s)>=1 and norm bounded by 2M+O(1),
```
q(w) <= C |B(s,w)|^2 - c |w|^2.                         (2.1)
```
Indeed decompose w=a s+z, a=B(s,w)/q(s), B(s,z)=0. In Lorentz coordinates t=(X+Y)/sqrt(2), spatial vector ((X-Y)/sqrt(2),C,E), the form is t^2-|spatial|^2. Orthogonality to s bounds |z_t| by |s_spatial|/s_t times |z_spatial|, with ratio uniformly below 1. This gives q(z)<=-c0|z|^2; use |w|^2<=2|a s|^2+2|z|^2. Also q(u+u')>=4 if both are future with q>=1: t t'-spatial dot spatial' >= sqrt(q(u)q(u')), by ordinary Cauchy and squaring the two positive expressions. Consequently if both are actual and their masses differ by <=delta, then
```
q(u'-u) <= C delta^2 - c |u'-u|^2,                     (2.2)
```
by (2.1) with s=u+u', using B(u+u',u'-u)=q(u')-q(u).

Let T translate by v, F=Tg+T^(-1)g-2g. The unit horizontal centered second differences are uniformly bounded, hence |F|<=Cp^2 by the finite telescoping identity for the centered difference with stride p. The exact quadratic expansion gives
```
L F := 2 B(U,S(F))
     = q(TU)+q(T^(-1)U)-2q(U)-q(TU-U)-q(T^(-1)U-U).
```
At actual sites (2.2) yields L F>=c(|TU-U|^2+|T^(-1)U-U|^2)-C delta for delta<=1. At holes all three stencils are zero and this inequality holds too. The operator L is the symmetric six-neighbor graph Laplacian with weights
```
2(Y-C), 2(Y-E), 2(X-C), 2(X-E), 2C, 2E
```
in directions +e1,-e1,+e2,-e2,+e1+e2,-e1-e2 respectively. Symmetry across every edge follows directly from the four height formulas. The weights are nonnegative, bounded, and their vector-weighted sum at a site is zero. No lower bound on individual weights is needed.

Take a nonnegative cutoff phi equal to 1 on the central half of the square and supported inside the central three quarters, with first and second ordinary differences O(R^-1), O(R^-2). Assume p<=R/20; otherwise (I) is trivial. By symmetry, finite summation by parts gives sum phi L F=sum F L phi. Affine annihilation and bounded weights give |L phi|<=C/R^2 on its O(R^2) support. Thus
```
sum_{central half} |TU-U|^2 <= C(p^2+delta R^2).       (2.3)
```
For R<=sqrt(A), the right side is <=C p^2. This energy controls translation of the stencils rather than assuming an exactly periodic geometric template.

## 3. A small-oscillation block with a period-preserving reference

Assume R>=C_epsilon p^2, otherwise (I) holds after changing its constant. Partition a fixed inner fraction of the square into disjoint squares of side comparable to
```
L0 = floor(c_epsilon R^(2/3) p^(-1/3)).
```
Choose constants so L0>=100p and so stencil margins fit (for higher fixed order, increase 100 as needed). By averaging (2.3) one square has energy E<=C p^2 L0^2/R^2, where E is the sum of |TU-U|^2 over the square. Work on its central fixed fraction, of comparable side length L0. In each row j and residue i modulo p choose a central representative and extend that representative's shape periodically along this row to obtain a reference field U0. All reference actual vectors satisfy the same timelike and boundedness hypotheses; the hole mask agrees exactly. Write W=U-U0, so T U0=U0. Along each residue run, telescoping and Cauchy give
```
||W||_infinity <= C sqrt(L0/p) sqrt(E) <= C sqrt(p) L0^(3/2)/R <= epsilon,
||W||_2 <= C (L0/p) sqrt(E).                           (3.1)
```
The l2 norm bound uses the same estimate per run, sums over its O(L0/p) positions and then over runs; every segment stays in the selected square. We can make epsilon arbitrarily small before choosing the block constant c_epsilon. This reference need not be an integrable height. This freedom is important for unclassified stripe and odd-period phases.

## 4. Local second-derivative coercivity despite holes

For every finitely supported lattice height z,
```
sum q(S(z)) = 0.                                      (4.1)
```
To verify it, let d_i=T_(e_i)-I, d_i^*=T_(-e_i)-I. Then X=-d_1^*d_1 z, Y=-d_2^*d_2 z, C=-d_1d_2 z, E is a translate of C. Commutation and finite summation by parts give sum XY=||d_1d_2 z||_2^2=sum C^2=sum E^2. Summing (2.1) for the reference U0 on actual sites and using (4.1) yields the full coercive estimate
```
||S(z)||_2 <= C (||B(U0,S(z))||_{2,actual} + ||S(z)||_{2,holes}). (4.2)
```
Only sites with nonzero S(z) need lie in the reference region. At holes use q(S(z))<=C |S(z)|^2. There is no assumption of uniform ellipticity of individual edge conductances.

Put d=T-I and w_k=d^k g. For k>=1, S(w_k)=d^k U, zero at holes if all the involved shifts are inside the region. For nested squares of radii r<s within the block, h=s-r>=C_k p, choose z=phi(w_k-c) with phi=1 on the smaller square and supported in the intermediate square, c the average on a slightly larger intermediate square. Direct product expansion of the four stencils bounds ||S(z)-phi S(w_k)||_2 by
```
C(h^-1 ||nabla w_k||_2+h^-2 ||w_k-c||_2).
```
Here nabla consists of the two unit forward differences; all shifts and norms stay within the outer square. The elementary square Poincare inequality ||w-c||_2<=C L0 ||nabla w||_2 follows by expressing w(x)-w(y) along a horizontal then vertical path, applying Cauchy, and summing over x,y. Telescoping the p unit shifts in d nabla g bounds ||nabla w_k||_2 by Cp ||d^(k-1) U||_2 on the outer square: d_1^2 g is a shift of X, and d_1 d_2 g=-C. Applying (4.2) therefore gives
```
||d^k U||_{2,B_r}
 <= C (||B(U0,d^k U)||_{2,intermediate actual}
       +(p/h+p L0/h^2)||d^(k-1) U||_{2,B_s}).         (4.3)
```
At holes the cutoff error, not the full stencil, occurs on the right, since S(w_k)=0 there.

## 5. Tame difference estimate and absorption

For every compactly supported scalar Z and fixed k>=2, along any translation T,
```
||d^j Z||_{2k/j} <= C_k ||Z||_infty^(1-j/k) ||d^k Z||_2^(j/k), 0<j<k. (5.1)
```
For clarity, let a_j=||d^j Z||_{2k/j}, a_0=||Z||_infty. Finite summation by parts against |d^j Z|^(2k/j-2)d^j Z and the mean-value bound for the difference of this function give a_j^2<=C_k a_(j-1)a_(j+1) by Holder. The exponents are 2k/(j-1), 2k/(j+1), and (2k/j)/(2k/j-2), whose reciprocals sum to one. For j=1 use the supremum norm. The resulting inequalities in log a_j, with fixed endpoints, give (5.1) by the elementary discrete maximum principle, subtracting a suitable quadratic in j. Zero-norm cases follow directly (or by adding arbitrarily small positive quantities before taking logarithms). The discrete product rule and (5.1) imply for vector Z
```
||d^k q(Z)||_2 <= C_k ||Z||_infty ||d^k Z||_2.         (5.2)
```
Indeed each product term has orders j and k-j, possibly shifted; the two reciprocal Holder exponents sum to 1/2, and endpoint terms use infinity and 2. For k=2 this is just the estimate ||dZ||_4^2<=C||Z||_infty||d^2 Z||_2.

Because U0 is invariant under T,
```
2 B(U0,d^k U)=d^k q(U)-d^k q(W).
```
The first right term has modulus <=2^k delta at actual sites since the constant 1 cancels, and is zero at holes. Cut off W by psi which equals 1 on the intermediate square enlarged by all k shift stencils and is supported inside B_s. Choose the smooth ordinary-coordinate cutoff with |d^a psi|<=C_k (p/h)^a. The product rule and (5.2), with ||psi W||_infty<=epsilon, give
```
||d^k q(W)||_{2,intermediate}
 <= C_k epsilon [Phi_k(s)+sum_{j=0}^{k-1}(p/h)^(k-j)||d^j W||_{2,B_s}],
Phi_k(s)=||d^k U||_{2,B_s},                           (5.3)
```
with harmless fixed stencil margins (cutoff transitions are strictly inside the outer square). For j>=1, d^j W=d^j U.

First take k=2. Use (3.1) for j=0 and Phi_1<=sqrt(E). Equations (4.3),(5.3) yield
```
Phi_2(r) <= theta Phi_2(s)+C[(p/h+p L0/h^2)sqrt(E)+delta L0],
theta=C epsilon.                                      (5.4)
```
Choose theta<1/16. Iterate from an inner fixed-fraction square toward an outer fixed-fraction square with gaps comparable to L0 2^-i, stopping when h would fall below C p. The geometric sums with ratio at most 4 theta converge; the tail theta^N Phi_2 is O((p/L0)^4 sqrt(E)) since Phi_2<=2 sqrt(E) with room for its shifts. Therefore on a fixed inner fraction,
```
Phi_2 <= C [(p/L0)sqrt(E)+delta L0] <= C[p^2/R+delta L0]. (5.5)
```

For later use the identical argument by induction gives, for any fixed k and any fixed inner fraction (with constants depending on that fraction),
```
Phi_k <= C_k [(p/L0)^(k-1)sqrt(E)+delta L0].           (5.6)
```
Here the k=1 estimate is just the energy bound. At order k use the lower-order estimates on a slightly larger fixed fraction of the original block, so they bound all the outer squares in the iteration. The last term of (4.3) is bounded by a constant times (L0/h)^2 [(p/L0)^(k-1)sqrt(E)+delta L0] since h<=L0 and p<=L0. In (5.3) the j>=1 terms similarly cost at most (L0/h)^k times this expression, since p/h is bounded and p<=L0; the j=0 term is bounded using (3.1). Choose epsilon so theta=C_k epsilon<2^(-k-4). The iteration uses convergent series, and its tail is negligible by Phi_k<=2^(k-1)sqrt(E) and theta^N<=C_k (p/L0)^(k+3). All constants are for fixed k and chosen before L0; no uniformity as k grows is asserted. This proves (5.6).

## 6. Integer contradiction at order two

Let m=D0+1 rounded upward to an integer greater than D0. An integer quadruple arithmetic progression s+tw, t=0,...,2m, in the mass window cannot have nonzero w. In fact the second difference at samples 0,m,2m is 2m^2 q(w) and its modulus is <=2D. Therefore q(w)=0 by integrality. The first difference is then 2m B(s,w), of modulus <=D, so B(s,w)=0. Since q(s)>0, negative definiteness on its orthogonal complement gives w=0. This argument is also kernel-checked below.

In the inner square at least a fixed proportion of sites are actual (no adjacent holes). Partition the actual residue runs of length comparable to L0/p into disjoint blocks of 2m+1 consecutive period-shift positions, discarding at most 2m endpoints per run. Increase the constant in R>=C p^2 so L0/p is sufficiently large relative to m. There are >=c_D L0^2 disjoint such blocks. Every one has some nonzero second shape difference, because otherwise the shapes are an arithmetic progression and hence identical, contradicting pairwise noncongruence of actual distinct tiles. As the physical stencils are integral, on disjoint blocks this gives
```
Phi_2 >= c_D L0/sqrt(A).
```
Combining with (5.5) and absorbing delta L0 for A large yields R L0<=C p^2 sqrt(A). Substitution of L0 comparable to R^(2/3)p^(-1/3) gives R<=C p^(7/5) A^(3/10). The excluded small-R case adds C p^2. The finite number of smaller A can be covered by enlarging constants when R<=sqrt(A). If p=O(log A) and R>sqrt(A), take radius floor(sqrt(A)/2) in the original chart to get a contradiction for sufficiently large A. For the double-leak consequence, A26's finite periodic-or-index16 dichotomy with T=C log A and A62's log-radius exclusion provide the requisite directionally periodic subsquare of comparable radius, uniform M and period O(log A). The reciprocal coordinate orientations can be rotated to e1. This implication is conditional on the precise chart/distinctness hypotheses above.

## 7. Exact higher-order reduction

Take R' comparable to min(R,A^(1/4)), so R' grows at least as A^tau for some fixed tau>0. Since p=A^o(1), L0 comparable to (R')^(2/3)p^(-1/3) grows polynomially and L0/p does too. From (5.6) and E<=C p^2 L0^2/(R')^2,
```
sqrt(A) Phi_k <= C_k [sqrt(A) p^k L0^(2-k)/R' + D L0/sqrt(A)].
```
Choose k sufficiently large but fixed depending on tau. Both terms tend to zero: the second since L0<=A^(1/6) times a fixed constant. Hence the counting norm of the integer array d^k S(G) is <1, so that array vanishes identically in an inner square.

Along a row, d^2 G is a weighted sum of translates of X (the usual stride-p centered second-difference telescoping, shifted by p). Thus d^(k+2) G=0 on an inner square, consuming only O(kp) margins. Finite Newton interpolation separately in each horizontal residue class gives height polynomials of degree <=k+1. The four stencils are polynomials in i within each residue row using the neighboring row/residue polynomials. Since they take integer area values in [A,A+D] at a growing number of positions, the product of q(S(G))-a over these finitely many integers has more roots than its bounded degree; hence it is identically zero. As R[i] is an integral domain one factor vanishes identically. At hole residue rows all four stencil polynomials vanish by the same root count. This proves (II). It remains to rule out nonconstant high-degree quasipolynomial solutions; a classification of exact doubly periodic shape templates alone would not resolve this reduction.

## 8. Formal support and status

[sims/HexDirectional63.lean](../sims/HexDirectional63.lean), exact blob 8da5f094b102c6a79b8dbda84be2abfa1ba9a151, was checked locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true. All ten printed theorem dependencies are exactly [propext, Classical.choice, Quot.sound]. They cover mass expansion/difference, the Lorentz norm and weighted Lagrange identity, the tangent coercivity certificate, null-orthogonal triviality and the integer progression obstruction. The real estimates, cutoffs, discrete energy argument, and geometric transfer are proved here in prose, not kernel-formalized. The result is new author-level progress under the stated local hypotheses; independent review and external novelty assessment are outstanding. No original verified-solution count changes.

Predecessor proof pins: A18 filled-hole height e09542028e3e06393559a33313d9fe7c1079a22b; A26 double-leak classification f21f4e8d4813c5e917616dc3daff5adb625ff04b; A62 index16 rigidity 659045154b60705af6e9c16caec3c15f30d1f9ea.
