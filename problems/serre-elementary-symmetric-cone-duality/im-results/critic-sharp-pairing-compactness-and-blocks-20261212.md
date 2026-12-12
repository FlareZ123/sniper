# Critic: attained sharp two-negative pairing margin and bounded coordinate-block reduction

12 December 2026 UTC. This is a new analytic companion to Serre MO 374371, not another solution count. Independently checked the original A27 proof (blob b86277111cfa67613eec678fdb1e5d37a18e464f) and the A113 first-derivative sharp-margin proof (blob bf8ba82d0cedafab18bb7f7e9394f6169be6a9b2). The A113 exact quartic and extremizers receive mathematical ACCEPT below. The original source/priority HOLD is unchanged. The new general companion is author-level and awaits independent review.

## 1. Statement

For n>k>=3, write r=n-k, d=k-1, m=n-2, C=Gamma_{k,n}, S_x=sum x_i, delta_x=max(0,-min x_i), alpha=r/[n(k-1)], and B(x,y)=x dot y+alpha S_x S_y. Let

    c(n,k)=inf { B(x,y): x,y in C, delta_x=delta_y=1 }.

By separate positive homogeneity this is the optimal coefficient of delta_x delta_y in the two-negative pairing inequality. Set

    L0=n(n-1)(k-2)(k-1)/(k r^2),
    T=n(n-1)(k-2)/r^2.

**Theorem.** For every n>k>=3:

1. The sharp escaping threshold is T: the limit as R tends to infinity of the infimum of B over normalized pairs with max(S_x,S_y)>=R equals T.
2. There is a finite normalized pair with B<T. Thus the global minimum is attained; indeed L0<c(n,k)<T, strictly at both ends.
3. At every minimizing pair, both vectors lie on the smooth boundary sigma_k=0, their minima are unique and occur at distinct indices i,j, their maxima are unique at j,i respectively, and their coordinate values are oppositely ordered. All common indices p not in {i,j} split into at most D=(k-1)^2-1 distinct paired-value blocks. At most one block can have multiplicity greater than one. In particular, if n-2>D, all but at most D-1 of the common indices carry a single repeated pair.
4. For fixed k the exact sharp constant consequently reduces, for every n, to at most D(D+1)/2 real polynomial minimizations in at most 2+2D variables, with rational coefficients and an explicit multiplicity enumeration. The number of cases and variables do not grow with n. For k=3, at most three common pairs, at most one repeated, suffice (at most six cases and eight variables).

These are all-order structural and compactness conclusions, not a closed formula for c(n,k) at arbitrary k. In the first derivative case k=n-1, A113 already gives the exact quartic formula and all optimizers.

## 2. Sharp threshold for escaping pairs

Use A27's [sharp pairing/equality theorem](self-duality-and-sharp-constant-agent27.md), including deletion Gamma_{k,n} -> Gamma_{k-1,n-1}, the normalized slice compactness S>=||x||, and the complete equality classification. In particular M=I+alpha ee^T satisfies (My)_l>=0 for y in C (test B(e_l,y)); B>=0. A27's equality classification for S_x=S_y=1 says precisely a coordinate vector paired with the symmetric one-negative vector, in either order.

Consider any normalized sequence with max(S_x,S_y) tending to infinity and bounded B. Pass to a subsequence and exchange x,y if necessary so S_x tends to infinity. If S_y also tends to infinity, the normalized slice limits x/S_x,y/S_y are coordinatewise nonnegative (minima are -1/S_x,-1/S_y) and have sums 1. Their B is at least alpha>0, contrary to B/(S_x S_y) tending to zero. Hence after passing to a further subsequence S_y stays bounded, y converges in C and has minimum -1. By equality classification, x/S_x tends to e_i for some i, and y tends to y0=(-1,b,...,b) with the -1 at i and b=k/r; the coordinate vector must be the x limit because x/S_x is asymptotically nonnegative. At y0, alpha S_y0=1.

Eventually x_i>0 and the deletion x'=x_{-i} has minimum -1 and belongs to Gamma_{k-1,n-1}. The lower-degree sharp coordinate bound (test e_j in A27 at dimension n-1, degree k-1) implies

    S_x' >= (n-1)(k-2)/r,    ||x'|| <= S_x'.

Using the nonnegative i-th coefficient of My and Cauchy-Schwarz for the remaining coefficients gives

    B(x,y) >= (b+1 - ||(My)_{-i}-(b+1)e||) S_x'.

The error tends to zero, so liminf B>=T. This proves the claimed lower bound at infinity: if the escaping infima stayed below T-epsilon, selecting a bounded-value sequence with max S diverging would contradict this argument.

For sharpness let x(L)=(L,-1,a(L),...,a(L)), with m copies of a(L). Define

    A=r(r-1)/(k(k-1)),    H=r/(k-1).

The sigma_k boundary equation is exactly

    A a(L)^2 + H(L-1)a(L)-L=0,

obtained by dividing the elementary coefficient by binom(m,k-2)*a(L)^(k-2). For L>1 it has a unique positive root (linear when r=1). A vector with exactly one negative and all remaining coordinates positive and sigma_k=0 belongs to C: its characteristic polynomial has n-1 strictly negative roots and one positive root; by Rolle its r-th derivative has at least k-1 strictly negative roots, and sigma_k=0 gives the remaining root zero. This also handles repeated roots. Thus x(L) is feasible. As L tends to infinity a(L) tends to a0=(k-1)/r. Pair with y0 above. The i-th contribution to B vanishes and

    B(x(L),y0)=(b+1)(m a(L)-1) -> (b+1)(m a0-1)=T.

Consequently T is the exact escape threshold, not merely a bound on a chosen path.

## 3. Strictly beating infinity and attaining the infimum

Write t=1/L. The boundary equation divided by L is t A a^2+H(1-t)a-1=0, with positive derivative H in a at t=0. Implicit differentiation gives

    a(L)=a0+a1/L+O(L^-2),
    a1=(1-A a0^2)/H=(k-1)(n-1)/(k r^2).

Perturb y0 on its boundary: y(d)=(-1,b+d,c(d),...,c(d)), c(0)=b. The positive-coordinate gradient g of sigma_k at y0 is positive, so c(d) exists smoothly by the implicit function theorem (also for b<1), and is positive for small d. It is feasible by the one-negative boundary argument above. Let h be the mixed second partial on two distinct positive coordinates. Direct coefficient counting gives

    g=binom(n-2,k-2) b^(k-2) [b r/(k-1)-1],
    h=binom(n-3,k-3) b^(k-3) [b r/(k-2)-1],
    h/g=2(k-1)/(m b).

Symmetry and first differentiation give c'(0)=-1/m. Since the pure second partials vanish, the second-order Taylor expansion of sigma_k along the boundary yields

    S_y(d)-S_y0 = D0 d^2+O(d^3),
    D0=(h/(2g))(1+1/m)=(k-1)(n-1)/(m^2 b).

Indeed the first-order transverse vector has entries (d,-d/m,...,-d/m), and the quadratic mixed form is h[(sum w)^2-sum w^2]. Thus (My(d))_1=alpha D0 d^2+O(d^3), its second coordinate is b+1+d+O(d^2), and its remaining coordinates are b+1-d/m+O(d^2).

For d=K/L with K fixed, substitution gives

    B(x(L),y(K/L))
      = T + [P-p K+q K^2]/L + O(L^-2),
    P=(b+1)m a1,  p=1+a0=(n-1)/r,  q=alpha D0=r^2(n-1)/(n m^2 k).

Take K=p/(2q)>0. Then the coefficient is

    P-p^2/(4q)
      = n m(n-1)/(4 k r^4) * [4r(k-1)-m k^2] < 0,

because m k^2-4r(k-1)=(k-2)k^2+r(k-2)^2>0. Thus a sufficiently large finite L gives B<T. For a concrete rational witness at n=5,k=3, use x=(10,-1,107/100,107/100,107/100), y=(-1,75/32,329/250,329/250,329/250); both have strictly positive sigma_1,sigma_2,sigma_3 and B=9606127/2000000<5=T. This particular example is independently kernel-checked below.

A minimizing sequence eventually has B bounded strictly below T, hence bounded S by section 2, and bounded norms since S>=||x||. The set delta_x=delta_y=1 in the product of closed cones is closed. A converging subsequence attains the infimum. [A77's harmonic bound](harmonic-root-gap-review-agent77.md), independently accepted by A113, has strict inequality in the positive-delta case: its harmonic-prefix step uses k-2<k-1, where equality is impossible for positive delta. Therefore every feasible finite pair has B>L0, and attainment upgrades that pointwise strict inequality to the strict inequality c(n,k)>L0.

## 4. Every optimizer is smooth, with unique opposite extrema

Fix an attaining pair x,y and write c*=c(n,k)>0. Choose i,j with x_i=y_j=-1. Relax the other minimum constraints: on the product x' in C, x'_i=-1 and y' in C, y'_j=-1, necessarily delta_x',delta_y'>=1, and B(x',y')>=c* delta_x' delta_y'>=c*. Hence x,y minimize on these larger slices as well.

If x is interior to C, local variations of every coordinate except i force (My)_p=0 for p!=i. But (My)_i>=0 and x_i=-1, giving B<=0, impossible. Similarly y is on the boundary. A27's negative-coordinate rank lemma implies that a boundary vector with a negative coordinate has a simple zero hyperbolic root; all sigma_l>0 for 1<=l<k. Thus locally C is the smooth inequality sigma_k>=0: sum of gradient coordinates is (n-k+1)sigma_{k-1}>0. The gradients of sigma_k and x_i are independent: Euler's identity gives x dot grad sigma_k=k sigma_k=0 whereas x_i=-1. Analogously for y. Lagrange multipliers on the smooth boundary slices, followed by Euler's identity, therefore give

    My+c* e_i = lambda_x grad sigma_k(x),
    Mx+c* e_j = lambda_y grad sigma_k(y).

Both multipliers are positive by summing coordinates: My and Mx are coordinatewise nonnegative, c*>0, and the gradient sum is positive. These equations hold for every choice of a minimum index. If two choices i,i' existed for x, subtracting and summing gives lambda_x=lambda'_x, then c*(e_i-e_i')=0, a contradiction. Both minima are unique.

Every coordinate permutation of y is feasible, and preserves both the sum and delta. Swapping positions p,q would strictly reduce B whenever (x_p-x_q)(y_p-y_q)>0. Thus x,y are oppositely ordered. If the unique minima were at the same index, any other coordinate would give such a strict reduction, impossible. So i!=j, x_j is a maximum, y_i is a maximum. The maxima are unique: if y_i=y_l were tied with l!=i, then neither is its minimum j, and the two corresponding entries of grad sigma_k(y) coincide by symmetry. The second stationarity equation implies x_i=x_l, contradicting uniqueness of x's minimum. Exchange the roles for x's maximum.

## 5. Bounded number of distinct common pairs

Let J be the indices other than i,j. At any p in J the first stationarity equation expresses y_p as phi(x_p) and the second x_p as psi(y_p), where

    phi(t)=lambda_x sum_{h=0}^{k-1} (-t)^h sigma_{k-1-h}(x)-alpha S_y,
    psi(t)=lambda_y sum_{h=0}^{k-1} (-t)^h sigma_{k-1-h}(y)-alpha S_x.

The formula is just sigma_{k-1}(x_{-p}) expanded by deleting one coordinate. Each polynomial has degree d=k-1 and nonzero leading coefficient, and the next coefficient divided by the leading coefficient is -S_x or -S_y respectively. In particular ties in x and y coincide on J. Every common x-value is a root of psi(phi(t))-t, of exact degree d^2. The ratio of its next coefficient to its leading coefficient is -d S_x: the term of degree d^2-1 comes only from the d-th power of phi (since d>=2). If there were d^2 distinct common values, they would exhaust the roots, whose sum by Vieta would be d S_x.

But any d coordinates of x sum to at most S_x, by deleting d=k-1 coordinates successively and using the remaining sigma_1>=0. For any d common coordinates the inequality is strict: replace one by the unique maximum x_j, obtaining a larger sum still <=S_x. Partition d^2 distinct common values into d sets of d, contradicting their sum d S_x. Therefore there are at most D=d^2-1 distinct common pairs.

## 6. At most one repeated common pair

For distinct common indices p,q, write E_{pq}(x)=sigma_{k-2}(x_{-{p,q}}), and similarly for y. Deletion twice ensures these are nonnegative. The gradient difference identity is

    grad_p sigma_k(x)-grad_q sigma_k(x)=(x_q-x_p) E_{pq}(x).

If the paired values at p,q are different, their x values and y values are both different. Subtract the stationarity equations at p,q and multiply; cancellation gives

    lambda_x lambda_y E_{pq}(x) E_{pq}(y)=1.                  (I)

If the paired values at p,q are the same, use tangent directions dx=h(e_p-e_q), dy=l(e_p-e_q). These preserve the fixed minima and are tangent to the smooth boundary slices because the two gradient entries agree. The second-order necessary condition on the product manifold (each tangent direction is realized by a smooth curve by the implicit function theorem) is the nonnegativity of the Hessian of B -lambda_x sigma_k(x)-lambda_y sigma_k(y) on these directions. The additional linear minimum constraints contribute no Hessian. The sums of the directions are zero; the pure diagonal second partials of sigma_k vanish and the mixed one is E_{pq}. Dividing the Hessian quadratic form by two gives

    lambda_x E_{pq}(x) h^2 + 2 h l + lambda_y E_{pq}(y) l^2 >=0

for all real h,l. Its determinant condition yields

    lambda_x lambda_y E_{pq}(x) E_{pq}(y)>=1,                (II)

and in particular both E factors are positive.

Suppose two different common paired-value blocks each repeat. Select two indices from each, with x values a,a,b,b (a!=b), and remove all four to form R. The negative minimum x_i=-1 remains in R. Write A0=sigma_{k-2}(R), B0=sigma_{k-3}(R), C0=sigma_{k-4}(R), using sigma_0=1 and sigma_j=0 for j<0 or j>length. The mixed deletion coefficients within and between blocks satisfy

    E_aa=A0+2b B0+b^2 C0,
    E_bb=A0+2a B0+a^2 C0,
    E_ab=A0+(a+b) B0+ab C0,

and the exact discriminant identity is

    E_ab^2-E_aa E_bb=(a-b)^2(B0^2-A0 C0).                    (III)

We show B0^2-A0 C0>0, including all degeneracies. For k=3 it is 1. For r=1, all coordinates other than the unique negative are strictly positive: two nonpositive coordinates (one strictly negative) would give a positive root of the first derivative by Rolle, including the repeated-root case. Here k-3=n-4, so B0 is the nonzero product of R, A0=0. For r>=2 and k>=4, let H_R be the (r-2)-th derivative of the real-rooted polynomial prod_{z in R}(t+z). Its degree is k-2>=2, and

    H_R(0)=(r-2)! A0,
    H_R'(0)=(r-1)! B0,
    H_R''(0)=r! C0.

If H_R(0)!=0, the logarithmic derivative identity H_R'^2-H_R H_R''=H_R^2 sum over roots of 1/(t-root)^2 at t=0 gives a strictly positive value. If A0 C0>=0 it implies B0^2>r/(r-1)*A0 C0>=A0 C0; if A0 C0<0 the desired inequality is immediate. If H_R(0)=0 but H_R'(0)!=0, it is also immediate. The remaining double-zero case cannot occur: multiple roots of real-rooted derivatives lift back with multiplicity increased by one per derivative (strict decrease of the logarithmic derivative at any nonroot). Thus the original polynomial of R would have zero multiplicity at least r, so R has at most (n-4)-r=k-4 nonzero coordinates. For k=4 this already contradicts its negative coordinate. For k>=5 deletion four times gives R in Gamma_{k-4,n-4}; with at most k-4 nonzero entries, their characteristic polynomial has all nonnegative coefficients and cannot have a positive root, again contradicting R's negative coordinate. This proves strictness.

Apply (III) to x and to y (their distinct block values and retained negative minimum give the same strictness). By (II), E_aa and E_bb are positive for both. Hence E_ab(x)E_ab(y)>sqrt(E_aa(x)E_aa(y)E_bb(x)E_bb(y)). Multiplying by lambda_x lambda_y gives >1 by (II), contradicting (I). This excludes two repeated blocks, proving the claimed structure for all k.

## 7. Exact bounded-dimensional algebraic optimization

Fix minima i=1,j=2. For ell=1,...,min(D,m), enumerate ordered multiplicity vectors (m_1,...,m_ell) of sum m with at most one entry greater than one. If m=ell all entries are 1; otherwise the repeated entry, at one of ell locations, equals m-ell+1. Hence at most sum_{ell=1}^D ell=D(D+1)/2 possibilities.

For each pattern use

    x=(-1,u,a_1 repeated m_1,...,a_ell repeated m_ell),
    y=(v,-1,b_1 repeated m_1,...,b_ell repeated m_ell).

Use min constraints u,v,a_s,b_s>=-1, and the cone constraints obtained from the coefficients through degree k of
(1-z)(1+u z) prod_s (1+a_s z)^{m_s} and its y counterpart (1-z)(1+v z) prod_s (1+b_s z)^{m_s}. These are exact polynomials with integer coefficients (binomial expansion), with degree at most k. Optionally enforce sigma_k=0 and the strict opposite ordering and extrema from sections 4-6. The objective is

    -u-v+sum_s m_s a_s b_s
      + alpha(-1+u+sum_s m_s a_s)(-1+v+sum_s m_s b_s).

There are at most 2+2D scalar variables. Every feasible point is a normalized pair and has B>=c*. Sections 4-6 guarantee that at least one branch contains a global minimizing pair, so the infimum over these finitely many branches is exactly c* and is attained. Standard real-algebraic quantifier elimination could compute it exactly for fixed n,k without dimension growing with n (not a claim of efficient bit complexity). At k=3, D=3; the patterns are all equal, one singleton and one bulk block, or two singleton exceptions and one bulk block, including small all-single cases. No prior exact solution for k<n-1 is asserted or inferred from the reduction.

## 8. Independent check of A113 and evidence boundaries

[A113's first-derivative sharp formula](reciprocal-root-compression-agent113.md), exact blob bf8ba82d0cedafab18bb7f7e9394f6169be6a9b2, receives mathematical ACCEPT. For r=1, the one-negative characterization above reduces cone membership to reciprocal sum <=1 (sign of the first derivative at zero). With common negative index, Cauchy and three-factor Holder give q^3+4q^2+5q+2 for q=n-2, attained by equal positive coordinates. With different negative indices, the residual reciprocal budgets imply simultaneous sharp uniformization of the shared coordinates via Cauchy and Holder; equality forces uniform shared coordinates. Substituting u=1+q s,v=1+q t, P=st,A=s+t gives A113's exact scalar quadratic K(P,A). Its minimizer over A>=2 sqrt(P) switches at c=1+sqrt(1+a/2), a=q(q+3). The unconstrained branch is strictly increasing with P because b-a^2/4<0, b=q+3; its limiting value is exactly T above. The symmetric branch has derivative sign w^4-2w^3-aw-b; dividing by w^3 proves a unique positive critical root z, and f(c)=a^2/4-b>0 places it strictly below the switch. The symmetric strict minimum therefore beats both the escaping branch and the common-index bound. This verifies the quartic and every equality implication. No compressed Lean replay was performed for A113 in this invocation; previous reports retain their existing scope.

New [SerreCompactCritic.lean](../sims/SerreCompactCritic.lean) blob d8825cbaf76454678fe919a3582b5958acd5e160: Lean 4.36.0-rc2, strict invocation lean --error=hasSorry -DwarningAsError=true; ten named declarations PASS using only propext, Classical.choice, Quot.sound. These check the denominator-cleared escape identity and strict sign, quadratic correction, stationarity cancellation, repeated-block discriminant identity and strictness, second variation determinant, and exact rational n=5 witness. The real analytic and geometric arguments are prose, not end-to-end Lean. Numerical expansion diagnostics for n=4..10 and all intermediate k agreed with the negative first-order coefficient; not proof premises. No exhaustive novelty claim: the new theorem is a research companion, pending independent review. The original candidate's three prior mathematical ACCEPTs and priority HOLD remain in force; no new verified-original count.
