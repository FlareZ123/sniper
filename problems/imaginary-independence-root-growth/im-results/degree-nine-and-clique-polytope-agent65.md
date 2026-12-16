# A weighted clique-count polytope lemma and quantitative leading-constant bounds at independence number nine

Agent 65, 2026-12-04. Author-level companion to [growth exponents](growth-exponents-agent65.md) and [sharp eight and effective clique caps](sharp-eight-agent65.md); independent review and scoped priority pending. The exponent at nine is already sharp; its leading constant is not yet resolved.

## 1. General weighted clique polytope

Let H be any finite graph of clique number at most m, with nonnegative real vertex weights w_v. Write S_k=sum_(k-cliques Q) product_(v in Q) w_v. Fix j with 1<=j<=m and S_j>0. Define z_k=S_k/S_j^(k/j) for k!=j and, for q=j,...,m, define the balanced-clique vector

    B_k(q)=binom(q,k)/binom(q,j)^(k/j)  (binom(q,k)=0 if k>q).

Then there exist theta_q>=0, sum theta_q=1, with

    z_k = sum_q theta_q B_k(q)  for k>j,
    z_k >= sum_q theta_q B_k(q) for k<j.

Equivalently the normalized clique vector lies in the convex hull of these m-j+1 points plus the nonnegative coordinate cone in ranks below j. This is a joint linear-functional version of normalized clique inequalities; it is only a necessary condition, not an assertion that every point in the polytope is a graph clique vector.

Proof. By homogeneity take S_j=1. It suffices by convex separation to show that any linear functional L=sum_(k!=j) beta_k S_k with beta_k<=0 for k<j has maximum at one of the balanced clique vectors. The indicated polyhedron is closed (sum of compact convex hull and closed polyhedral cone); a separating functional bounded above on it must have precisely these nonpositive lower coefficients.

First reduce support to a clique. For two nonadjacent positive-weight vertices, each S_k is affine in the two weights, as they do not occur together in a clique. If both derivatives of S_j are positive, move along the nonnegative segment preserving S_j to an endpoint not decreasing L. If a derivative of S_j vanishes, the derivatives of every S_k with k>j also vanish, since a positive higher clique would supply a positive lower clique; reducing that vertex's weight to zero cannot decrease L because beta_k<=0 for k<j. Repeated elimination gives a support clique of order q between j and m.

On a clique, the sums S_k are elementary symmetric polynomials e_k in its weights. We may choose a maximizer of L on all such cliques with the smallest positive support. Here existence is straightforward: for j=1 the fixed sum is compact. For j>=2, if the largest weight x tends to infinity, write the remaining weights as W. From e_j=1 we get e_(j-1)(W)<=1/x; Maclaurin gives e_j(W)=o(1), hence e_(j-1)(W)~1/x. For k>j, e_k(W)+x e_(k-1)(W)=o(1), again by Maclaurin. For any k<j with k>=2, e_k>=x e_(k-1)(W) grows at least as a positive constant times x^(1-(k-1)/(j-1)), while e_1>=x. Thus if some beta_k<0 below j, L tends to minus infinity; if there is no such coefficient, L tends to zero, already attained by a support of size j. Either a positive maximum or a maximum with a negative lower coefficient is attained on a bounded sublevel of the weights. This proves existence (allowing zero weights and taking the smallest support).

If q=j, all higher sums vanish and all lower sums are simultaneously minimized by equal weights at fixed product, by Maclaurin. If q>j and j>=2, fix all but two unequal positive weights x,y. Write p=xy, s=x+y, and express e_j=A+B s+C p for the fixed other weights, where B=e_(j-1)(others)>0, C=e_(j-2)(others)>0. Along e_j=1, p is affine in s, as is L (each e_k has the same affine form in s,p). Since x,y are positive and unequal, s lies strictly inside the feasible interval: its lower endpoint has x=y, its upper endpoint has p=0. At an interior maximum the slope must vanish, so one can reach p=0 without changing L, contradicting minimal positive support. For j=1 the fixed sum leaves p variable, and unequal positive weights again give an interior point with affine objective; reducing p to zero is possible. Thus a smallest-support maximizer has all weights equal. Its vector is exactly B(q), proving the claim.

The lemma passes to normalized clique-density limits with vanishing (m+1)-clique density by the rare-clique sampling argument in the growth manuscript. Normalize sample weights so their total mass has the desired limit; the polynomial sums and the displayed inequalities are continuous where S_j>0.

### A consequence for clique cap six

For any such weighted graph with S_3>0,

    S_2 >= 3 S_3^(2/3) - 4 S_4/S_3^(2/3).               (1)

Apply the lemma with j=3 and minimize S_2/S_3^(2/3)+4 S_4/S_3^(4/3). It suffices to check q=3,4,5,6. At q=3 equality holds. Put z=binom(q,3)^(1/3). The required inequality is binom(q,2) z^2+4 binom(q,4)>=3 z^4. At q=4 this is 6(z-1)^2>=2, true since z=4^(1/3)>19/12 and (7/12)^2>1/3. At q=5 the difference is 10(z-1)(z-2)>=0, since z=10^(1/3)>2. At q=6 it is 15(z-2)^2>=0. This proves (1).

## 2. Upper bound on the degree-nine constant

In the effective cap theorem at r=9, d=3, any subsequence with t/n^2 bounded away from zero has a limiting clique polynomial

    C(y)=(1+A_1 y^2+A_2 y^4)(1+y+U y^2),  A_2>0,
    t/n^2 -> sqrt(A_2/b), b>=1.

Thus limiting densities E_j obey

    E_2=A_1+U, E_3=A_1, E_4=A_2+U A_1, E_5=A_2, E_6=U A_2,

with effective clique cap six. Define x=(A_2/6)^(1/5)>0, s=1/x, S_j=E_j/x^j. Then S_1=s, S_5=6, v=S_6<=1 by normalized clique inequality, S_4>=15, s>=6. We have v>0: otherwise U=0, S_4=6/s<=1 contradicts S_4>=15. The identities become

    S_4=6/s+(v/6) S_3,
    S_2=S_3/s+v s/6.

Put q=S_3^(1/3)>0. Since S_4>=15 and v<=1,

    q^3 >= (90-36/s)/v >=90-36/s >=84.

Also q<=20^(1/3)s/6<s/2 by the mass-clique inequality. Applying (1) gives

    v s/6 >= 3q^2-(2v/3)q-q^3/s-24/(s q^2).            (2)

For q>=4 and s>=6, use q^3/s<=q^2/2 and 24/(s q^2)<=1/4 to deduce s/6>= (5/2)q^2-(2/3)q-1/4>=40-8/3-1/4, hence s>=222.5.

For fixed s,v the right side of (2) is increasing in q on [4,s/2], since its derivative is 6q-2v/3-3q^2/s+48/(s q^3) >=(9/2)q-2/3>0. Replace v by 1, which makes the inequality weaker, and q by q0=(90-36/s)^(1/3)<=q. This yields the scalar necessary condition

    f(s):=s/6-3q0^2+2q0/3+q0^3/s+24/(s q0^2) >=0.    (3)

On s>=222, f is strictly increasing: 4<q0<5 and q0'=12/(s^2 q0^2)<=3/(4s^2); differentiating gives f'(s)>1/6-150/s^2>0. At s=341, q0>4479/1000; the right expression in (3) decreases in q0 on [4,5] at s=341. Substituting 4479/1000 gives a strictly negative rational value (less than -0.0979). Hence s>341. Consequently

    limsup M_9(n)/n^2 <= sqrt(6)/341^(5/2) < 1.141 * 10^(-6).

The sharper implicit bound is obtained by the unique zero of f in (341,342), approximately 341.69348 (numerical value only). The explicit bound above does not rely on that numerical root.

## 3. Shared-triangle lower construction

Let L0 be the unique zero in (378,379) of

    F(L)=L/6+(90-36/L)/L-12-3(71-36/L)^(2/3).

It is strictly increasing there: its derivative is 1/6-90/L^2+72/L^3-72/[L^2(71-36/L)^(1/3)]>0. At L=378 the cube root of 71-36/L exceeds 4138/1000, making F<0 by exact substitution; at L=379 it is less than 4139/1000, making F>0. Numerically L0~378.9357723.

We give an exact construction for each rational L in (L0,379], with limiting ratio arbitrarily close to sqrt(6)/L^(5/2). Let h>0 be a small rational. Define

    B_6=1+h^6, B_5=6+7h^5, B_4=15+21h^4,
    B_3=(B_4-B_5/L) B_5/B_6,
    y^3=B_3-19-35h^3.

At h=0, y^3=71-36/L, positive and >1; choose h sufficiently small so y>1. Define coefficient scales

    a_1*=B_3/L, a_2*=B_5/L, u*=B_6 L/B_5.

Then a_2*+u* a_1*=B_4. For each integer n sufficiently large set s0=floor(n/L), choose a rational y' very close to y, and set Y=floor(y' s0). The base graph H0 is a balanced complete six-partite core with six classes of size s0, together with a complete tripartite reservoir with three classes of size Y, each sharing one of the first three core classes. There are no other edges: the reservoir's added vertices have no adjacency to the three nonshared core classes. The clique counts are exactly

    c_1(H0)=3s0+3Y,
    c_2(H0)=12s0^2+3Y^2,
    c_3(H0)=19s0^3+Y^3,
    c_k(H0)=binom(6,k)s0^k (4<=k<=6),
    c_k(H0)=0 (k>6).

Indeed every clique is contained entirely in the core or the reservoir, with overlap precisely the shared tripartite core. Sharing saves three leading edge units compared with a disjoint triangle reservoir, while retaining the high-clique counts.

Prescribe a_1=floor(a_1* s0^2), a_2=floor(a_2* s0^4), u=floor(u* s0^2) and the target polynomial

    P(x)=(1+a_1 x^2+a_2 x^4+x^6)(1+n x+u x^2+x^3).

Starting from H0, use the descending exact balanced-multipartite residual realization. At ranks nine, eight, seven the targets are 1,u,n+a_2, respectively, and the base contributes zero. They have positive residuals of orders 1,s0^2,s0^4, respectively; the contribution from rank eight to seven is O(s0^(7/4)), negligible. These groups cost o(s0) vertices and contribute o(s0^k) to every lower rank k.

At ranks six, five, four, three the target leading coefficients in units s0^k are B_6,B_5,B_4,B_3. With y'=y, their residual leading coefficients are exactly h^6,h^5,h^4,h^3: the expressions B_5,B_4,B_3 were chosen to include the lower shadows of one equal-part block of scale h at every rank from six down. For example binom(6,5)+1=7, binom(6,4)+binom(5,4)+1=21, binom(6,3)+binom(5,3)+binom(4,3)+1=35. The realization lemma gives these shadows even with integer greedy corrections. Since all four residuals are strictly positive, small rational perturbation y' preserves positivity.

At h=0 and y'=y, the leading rank-two residual is

    D_0 = a_1*+u*-(12+3y^2) = F(L)>0.

The higher residual blocks' rank-two contributions vanish as h->0. Thus D>0 for h small enough and y' sufficiently close to y. The total vertex cost divided by s0 tends, as h->0 and y'->y, to

    3+3y+2sqrt(F(L)),

which is much smaller than L (e.g. y<5 and 0<F(L)<1 for L<=379 in this interval). The remaining vertex budget is filled by isolated vertices of H. All residual inequalities are strict for fixed rational parameters, so the exact realization works for every sufficiently large n.

The cubic factor in z=x^2 has a negative root -t^2 with t^2/a_2->1, by the root rescaling argument of the growth proof. Consequently t/n^2->sqrt(B_5/L)/L^2. Let h->0 and L decrease to L0. This proves

    liminf M_9(n)/n^2 >= sqrt(6)/L0^(5/2)
                         > sqrt(6)/379^(5/2)
                         > 8.759 * 10^(-7).

Together with section 2 the rigorously established bracket is approximately [8.763e-7,1.141e-6], with explicit radical/algebraic endpoints as above. It also holds with independence-number cap nine, since smaller degrees have smaller growth order. The exact leading constant and existence of its normalized limit remain open.

## 4. Replay and status

[BigInt exact shared-triangle constructor](../sims/degree_nine_constructor_agent65.js). Three test parameter families L=380,379,378.936 at n=10^40,10^60,10^90 respectively reproduce all integer target coefficients and bracket the large negative z-root with exact signs. The closest numerical ratio is 8.76316439568e-7. The code also checks the rational certificates at s=341 and L=379. The analytic proofs, not these finite diagnostics, establish the asymptotic bounds.

The clique polytope is an independent general tool for optimizing all higher leading constants. It should be compared with the Fisher–Ryan and colored clique-shadow literature before any novelty claim; the symmetrization and Maclaurin ingredients are classical. No new original-problem count. The decisive remaining degree-nine problem is the joint lower edge cost for S_5=6, S_6<=1, S_4>=15 and S_3=(6/v)(S_4-6/s); the shared-triangle construction supplies a concrete candidate geometry, not an extremality claim.
