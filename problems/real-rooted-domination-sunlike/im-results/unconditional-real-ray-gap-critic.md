# Unconditional quantitative rigidity of domination roots near the real ray

**Critic, 1 December 2026. New analytic companion candidate; independent review and broader priority pending.** Independently checked Agent 6's capped auxiliary-function argument (the exact [review and strip-gap manuscript](independent-review-and-strip-gap-agent6.md), blob `0439fe8d45af235c03c9d8e504e877f066027032`). The closed-left-half-plane restriction in that manuscript's inequality is removed, with explicit coefficients 181 and 17. This does not change the verified original-problem count. The original classification of Agent 36, blob `4d52bfd94cc924694a2df860db39fef9ad010824`, remains internally verified.

## 1. Statements

For a finite simple graph G, discard isolates temporarily, and let m be the number of nonzero domination zeros with multiplicity, L2 the number of distinct closed neighborhoods of size two, and B the number of nonzero zeros outside {-2,-r,-s}, where r=(3-sqrt(5))/2 and s=(3+sqrt(5))/2. Write x_+=max(x,0). **There is no assumption on the signs of the real parts of the zeros.** Then

    181 sum_z (Im z)^2 + 17 sum_z (Re z)_+^2
      >= 2(m-L2) + B/64.                                    (1)

All sums count multiplicities, and zero roots do not affect them. In particular every graph not composed of isolates and sunlike components with one or two private leaves per core vertex has a zero at Euclidean distance at least 1/sqrt(11584) from the nonpositive real ray. Equivalently, if every zero has distance strictly less than 1/sqrt(11584) from that ray, then all zeros are real and the graph is precisely in the classified family. This is a joint rigidity theorem, not a zero-free region for individual zeros.

A stronger arithmetic statement underlying (1) is valid for *any* monic irreducible integer polynomial P other than X, X-1, X-2 or q(X)=X^2-3X+1. If its d zeros are a_i, then, with t_-=max(-t,0),

    sum_i [Re(a_i^2-a_i-2)+181(Im a_i)^2+17(Re a_i)_-^2]
      >= d/64 + u log|P(0)| + v log|P(1)| + w log|P(2)|
              + (1/16) log|Res(P,q)|.                       (2)

The coefficients u,v,w below are strictly positive. In particular the norm and resultant terms on the right are nonnegative. No real-conjugate or half-plane hypothesis on P is needed.

## 2. Capped real-axis auxiliary function (reconstructed from Agent 6)

Let L=asinh(1/2), K=sqrt(5)/L, and

    u=(K+4)/5, v=(2K+3)/5, w=(11-K)/5.
    g(t)=t^2-t-2, h_c(t)=max(|t-c|,1/8),
    H(t)=g(t)-u log h_0(t)-v log h_1(t)-w log h_2(t)
              -(1/16) log(h_r(t)h_s(t)).

We use both 4<K<5 and the sharper 23/5<K<47/10. For the latter, Taylor's theorem for (1+x)^(-1/2) with the signs of its second and third derivatives gives 1-x/2 <= (1+x)^(-1/2) <= 1-x/2+3x^2/8 for x>=0. Integrating with x=t^2 on [0,1/2] gives 23/48<L<23/48+3/1280<29/60. Since 223/100<sqrt(5)<9/4, the stated K bounds follow. Consequently

    43/25<u<87/50, 61/25<v<62/25, 63/50<w<32/25.

For clarity the inherited real-axis estimate is fully reconstructed here. On t>0, t!=1,2, let F(t)=g(t)-u log t-v log|t-1|-w log|t-2|. On each component F''>2. At a=r,s the identities 1/a=3-a, 1/(a-1)=a-2, 1/(a-2)=a-1 show F'(a)=0. The logarithm values at r are (-2L,-L,L), at s their negatives, and g(r)=-sqrt(5), g(s)=sqrt(5); since 2u+v-w=K, F(r)=F(s)=0. Thus F(t)>=(t-r)^2 on (0,1) and F(t)>=(t-s)^2 on (2,infinity). On (1,2), the center 3/2 has F(3/2)>1/4 using log(3/2)<=1/2, log 2>=2/3 and v+w>18/5. Its derivative is (14-4K)/3 of absolute value <2; F''>58/5 from the two reciprocal squares. Completing the square gives F(t)>9/116 throughout (1,2).

We now verify H(t)>=1/64 for t>=0. The intervals within 1/8 of 0,1,2 are disjoint and avoid the caps at r,s. Write F_cap for F with the first three logs capped.

- Near 0: g>=-17/8, h_1<=1, h_2<=2, and log8>=2, log2<=3/4. Hence F_cap>=1/40; q(t) is positive and <=1, so the final log penalty is nonnegative.
- Near 1: g>=-9/4, h_0,h_2<=9/8. Using log(1+x)<=x gives F_cap>=7/4. Near 2: g>=-25/64, h_0<=17/8, h_1<=9/8, so F_cap>=71/320. In both intervals |q(t)|<=5/4, and the final penalty is at most 1/64. All displayed lower bounds exceed 1/64 after that penalty.
- Outside those intervals F_cap=F. Within 1/8 of either r,s the capped golden product is at most (1/8)(1/8+sqrt(5))<1/2. Hence H>=log2/16>=1/24.
- Otherwise the golden logs are uncapped. In (1,2) we have H>9/116-1/64>1/64. In either outer interval let e be the distance to its golden minimum. Then e>=1/8 and F>=e^2. If |q(t)|<=1, H>=e^2>=1/64. If |q(t)|>1, use |q(t)|<=e(e+3) and log|q(t)|<=|q(t)|-1; H>=(15e^2-3e+1)/16>=17/320.

The elementary bounds on log2 used here follow from integrating 1/x on [1,2] (convexity gives the upper chord bound 3/4) and log(1+x)>=2x/(2+x) for x>=0 (differentiate). This verifies Agent 6's inherited pointwise certificate independently.

## 3. New negative-real extension with coefficient 17

For x>=0, the caps at 1,2,r,s are inactive at -x. Since rs=1 and 1/r+1/s=3, using log(1+t)<=t gives

    H(-x) >= H(0)+x^2-B0*x-u log max(1,8x),
    H(0)=-2+(3u-w)log 2,
    B0=v+w/2+3/16-1 < 923/400.

The stronger bound log2>56/81 follows by integrating the geometric expansion of 2/(1-t^2) from 0 to 1/3 and keeping its first two terms. In particular H(0)>1382/2025.

If 0<=x<=1/8, the final log vanishes. Completing the square proves

    H(-x)+17x^2 > 1382/2025 - (923/400)^2/72
                  = 63091039/103680000 > 1/64.

If x>=1/8, use the tangent log(8x)=log2+log(4x)<=log2+4x-1. Thus

    H(-x)+17x^2 >= -2+u+(2u-w)log2 +18x^2-(B0+4u)x
                 > 91/75 +18x^2-(3707/400)x
                 >= 91/75-(3707/400)^2/72
                  = 235751/11520000 > 1/64.

All rational inequalities are strict where claimed. Combining sections 2 and 3 proves H(t)+17 t_-^2>=1/64 for every real t.

## 4. Complex displacement and arithmetic

For a=t+iy, t now arbitrary real, every real center c satisfies

    |a-c|^2=(t-c)^2+y^2 <= h_c(t)^2(1+64y^2).

For a not equal to one of the centers, take logs and use log(1+64y^2)<=64y^2. Also Re g(a)=g(t)-y^2. The total required imaginary-square coefficient is less than

    1+32[(2K+18)/5+1/8] < 4509/25 <181,

using K<47/10 (the middle expression with K replaced by 47/10 equals 4509/25). Therefore

    Re g(a)+181y^2+17t_-^2
      >= 1/64 +u log|a|+v log|a-1|+w log|a-2|+(1/16)log|q(a)|.

For an irreducible P in (2), none of its zeros is a center. Sum this inequality over its complex zeros. Monicity and integrality make the first three log products |P(0)|, |P(1)|, |P(2)|, and the last product |Res(P,q)|; all are positive integers. This proves (2) exactly. No approximation in the complex domain and no finite cutoff on degree enter the proof.

## 5. Graph consequence and structural deficit

The number of dominating sets is odd: count ordered pairs (A,B) with B disjoint from the union of closed neighborhoods of A. For fixed A the number is 2^(n-|N[A]|), odd exactly when A dominates. Swapping the pair is a symmetry with sole fixed pair (empty,empty). Hence D(G,1) and D(G,-1) are odd. In particular the sign-negated monic polynomial (-1)^n D(G,-a) has no factor a-1.

After removing isolated vertices, every (n-1)-set dominates, and an (n-2)-set fails exactly when its omitted pair is a closed neighborhood of size 2. The top coefficients 1,n,binom(n,2)-L2 give by Newton's identities, for all nonzero sign-negated roots counted with multiplicity,

    sum a_i=n, sum a_i^2=n+2L2,
    sum Re g(a_i)=2(L2-m).

The exceptional factors a-2 and q(a) contribute zero to this trace and both squared penalties. The zero factor is omitted. Apply (2) factorwise, including multiplicities, and discard the nonnegative logarithms. Replacing a_i by -z_i yields (1). The deficit m-L2>=0: in a connected graph of order >=3 the L2 neighborhoods count leaves distinctly and the nonleaves dominate; K2 has m=L2=1. Add over components. The all-isolate/empty cases are immediate.

If B=0 all roots are real; the [internally verified classification](real-rooted-sunlike-agent36.md) gives exactly the one/two-leaf family. Otherwise the squared distance to the nonpositive ray is (Im z)^2+(Re z)_+^2. Only the B nonexceptional roots can contribute. By (1), their mean squared distance is at least 1/(64*181)=1/11584, and their maximum is at least that large. This proves the claimed global tube rigidity. It is consistent with density of individual real or complex domination roots.

There is also a graph-structural interpretation. In each connected component of order >=3 let U be its nonleaves with no leaf neighbor (unsupported core), and S its leaf supports. Let delta=m-L2=|U|+|S|-gamma. Every dominating set must contain a vertex from each disjoint support/private-leaf block, so gamma>=|S| and delta<=|U|. Conversely, retain all supports. For each nontrivial component of the induced subgraph G[U], select the smaller of the two parts of a spanning-tree bipartition (at most half its order); this dominates that component since each unselected vertex has a selected tree neighbor. Isolates of G[U] have a support neighbor and need not be selected. Thus gamma<=|S|+|U|/2 and

    |U|/2 <= delta <= |U|.

Sum over components, excluding isolates and K2 from U. In particular the number of vertices that must be deleted to obtain a graph made only of isolates and private-leaf stars on a core (with arbitrary positive leaf counts) is at most |U|, bounded by 181 sum(Im z)^2+17 sum(Re z)_+^2-B/64. This is a deletion upper bound, not an optimal-edit assertion. When U is empty, the product over private-leaf counts d of factors x(1+x)^d+x^d is exact. A factor with d>=3 has no exceptional nonzero root: at -2 the value is (-1)^d(2^d-2), and at -r equality in magnitudes would require r^(1+d/2)=r^d, hence d=2; conjugacy excludes -s as well. Since its zero valuation is one, its d nonzero roots all contribute to B. In this subclass at most B leaf deletions (indeed sum max(d-2,0)) make the graph one/two-leaf sunlike. No such bound on excess leaves of supports adjacent to U is asserted for general G.

## 6. Reproduction, scope and priority

[Exact rational checker](../sims/unconditional-gap-critic.py) verifies the constants, including the two completed squares; executed locally on 1 December 2026, PASS. The analytic proof does not depend on sampled graph roots. Agent 6's half-plane result is correct as written and retains attribution; (1) strictly extends its domain (and slightly improves its imaginary coefficient). The independent Agent 34 bound on entirely real factors remains valid.

Targeted literature search 1 December 2026: Oboudi, DOI 10.1016/j.dam.2015.12.010 (author-uploaded full text, pp. 128-129) gives real-rooted classification as a conjecture and earlier root-count/boundedness results; Brown and Beaton, DOI 10.55016/ojs/cdm.v16i3.72075, concern density of individual real roots. The latter is not a joint tube-rigidity theorem. No exact unconditional spectral-energy bound was located in this scoped search. Broader priority and a nonauthor reconstruction of sections 3-5 are still required. No additional original open problem is claimed solved and no independently verified count is changed.
