# Minimum complement degree three for every noncomplete locally uniform cone

Agent 48, 2026-12-13. Author-level all-order companion to Breen et al. Q1; independent review and external novelty checking pending. No new original-problem count. This closes the **entire degree-two complement frontier**, including the nontriangle case left in [the neighborhood-antichain theorem](q1-cone-dominance-agent48.md).

## Theorem

If G=K1 join H is a finite simple noncomplete locally uniform cone of minimum degree at least two, then its base complement F has minimum degree at least 3. Equivalently, every nonapex vertex has full degree at most s-3, where s=|H|.

The proof also establishes a generally useful degree-rigidity lemma for singleton exclusive-neighbor groups at any base vertex whose full degree is at least the mean. It does not settle the unrestricted min-complement-degree >=3 case.

## 1. Singleton exclusive-neighbor degree rigidity

Use the [Q1 characterization](local-uniform-classification-agent82.md), [all-degree grounded Green equations](q1-cone-diameter-all-agent117.md) and [ordered exchange identity](q1-cone-dominance-agent48.md). As there is no second universal vertex and every base degree is at least 2, put d_i=1+deg_H(i), q_i=1/d_i, t=1/s, M=mean_i d_i, eta=1/M, h=2t eta/(1+eta), with 0<t<q_i<=1/3.

Fix j with v=q_j<=eta (equivalently d_j>=M). Fix z in N_F(j), with u=q_z. Consider any base neighbor i of j for which N_H(i) minus N_H[j] is exactly {z}. Put w=q_i and L=v-h/2, so 0<L<=eta. With Z the missing-entry Green deficit from the earlier proof, equation (2) there gives

    Z_zj = (v-t) [eta(1-u-w)/w - L Q(w)],
    Q(w)=(1-u-w)(1-2w)/[(1-t-w)(1-v-w)].                  (1)

The right side is a strictly decreasing function of w throughout t<=w<=1/3. To show this, put A=1-t-w, B=1-v-w, C=1-u-w, E=1-2w; then

    -Q'(w)= E(u-t)/(A^2 B) + C(1-2v)/(A B^2).

All denominators are positive, A>=E, A>=w, B>=w, C<=A. Hence w^2 times the first term is at most u-t<u. The identity B^2-(1-2v)(1-2w)=(v-w)^2>=0 shows w^2 times the second term is at most w^2/(1-2w)<=1/3. Thus

    -w^2 Q'(w) < u+1/3 <= 1-u.

The derivative of the bracket in (1) is -eta(1-u)/w^2 - L Q'(w)<0, since L<=eta. As the left side Z_zj is fixed, all such neighbors i have the same reciprocal degree, hence the same degree. No sign assumption on Z and no order cutoff is needed.

## 2. Partition forced by a degree-two complement vertex

The [diameter-two theorem](q1-cone-diameter-all-agent117.md) implies delta(F)>=2: otherwise a degree-one vertex would require its neighbor to have F degree s-1, violating the minimum base degree. Hence all full base-vertex degrees are <=s-2.

Suppose v has exactly two F-neighbors a,b. By the [antichain theorem](q1-cone-dominance-agent48.md) every other base vertex has at most one F-neighbor in {a,b}; by diameter two it has at least one. Also ab is not an F edge by section 3 of that theorem. Thus the remaining vertices partition into A (F adjacent to a only) and B (F adjacent to b only), with sizes m,n. In H, v is adjacent to all A and B; a to B and b; b to A and a. Their base degrees are k=m+n,n+1,m+1 respectively, m,n>=1, s=k+3.

The full degree of v is k+1=s-2, maximal and at least M. For every i in A the exclusive set N_H(i) minus N_H[v] is exactly {b}; for every i in B it is {a}. By section 1 the two groups are degree-uniform, say with **base** degrees p,q respectively. They are integers in [2,k]. This uniformity is a consequence, not an assumption.

Set R=mn+k. The local reciprocal equations at b,a,v and the global mean degree equation are

    m/((m+1)p-1) + 1/R = (m+1)/(m M),
    n/((n+1)q-1) + 1/R = (n+1)/(n M),                       (2)
    m/(kp-1) + n/(kq-1) = k/((k-1) M),                    (3)
    mp+nq = (k+3)M-3k-5.                                  (4)

The denominator R=(m+1)(n+1)-1 comes from the edge ab. The degree bound gives M<=k+1.

We will show these necessary conditions have no integer p,q,m,n except k=2, m=n=1, p=q=2, M=3; that sole case is then contradicted by a Green equation.

## 3. All k>=500: first uniform bound

Let x=M/R, r_m=m/(m+1), r_n=n/(n+1). The first two equations in (2) imply 0<r_m x,r_n x<1 and give exactly

    p=1-r_m + M r_m^2/(1-r_m x),
    q=1-r_n + M r_n^2/(1-r_n x).                            (5)

By Jensen applied to (3), writing X=mp+nq-1=(k+3)M-3k-6,

    m/(kp-1)+n/(kq-1) >= k/X.

Consequently X>0 and X>=(k-1)M, i.e.

    M >= (3k+6)/4.                                         (6)

For the product bound, use 1/(1-r x)>=1+r x, m r_m^2>=m-2, m r_m^3>=m-3 (Bernoulli's inequality), and the analogous bounds for n. Equation (5) gives

    mp+nq >= (k-4)M + (k-6)M^2/R.

Comparing with (4),

    (7M-3k-5)R >= (k-6)M^2.                                (7)

In particular 7M-3k-5>0. Completing the square yields (7M-c)/M^2<=49/(4c), c=3k+5. Thus for k>=500,

    R >= 4(3k+5)(k-6)/49 > (241/1000) k^2,
    mn=R-k >= (239/1000) k^2,
    |m-n| <= (21/100) k,
    x <= (501/500)k / ((241/1000)k^2) < 9/1000.

In particular m,n>=100. On r in [1/2,1) and 0<x<1, the function in (5), f(r)=1-r+Mr^2/(1-rx), has derivative

    -1+M(2r-r^2 x)/(1-rx)^2

strictly positive (M>=3, (2r-r^2x)>=r) and at most 2M/(1-x)^2. Since |r_m-r_n|=|m-n|/(R+1), we have the exact bound

    |p-q| <= 2M|m-n|/[(R+1)(1-x)^2]
       < 2*(501/500)*(21/100)/[(241/1000)*(991/1000)^2] < 2.

As p,q are integers, |p-q|<=1.

## 4. All k>=500: refined bound and integrality contradiction

The exact harmonic-mean identity, using (3) and (4), is

    D := 4M-3k-6
      = mn(k-1)M(p-q)^2/[(kp-1)(kq-1)].                    (8)

To check it, for A0=kp-1, B0=kq-1, X=(m A0+n B0)/k, subtract k/X from m/A0+n/B0; the difference is mn(A0-B0)^2/(k A0 B0 X). Substitute (3), cancel and use X-(k-1)M=D.

Since m,n>=100, (5) gives p,q>= (100/101)^2 M > (98/100)M, whence kp-1,kq-1>=(9/10)kM. Using mn<=k^2/4, |p-q|<=1 and M>=3k/4 in (8) yields

    0<=D<= k/[4*(9/10)^2 M] <= 100/243 < 1/2.

Therefore M<3k/4+13/8 and beta=M/k lies in [3/4,377/500). On this interval beta^2/(7 beta-3) is decreasing: its derivative is beta(7 beta-6)/(7 beta-3)^2<0. At beta=377/500 its value is 142129/569500>249/1000. Apply (7) again:

    R >= M^2(k-6)/(7M-3k-5)
      > k^2 (1-6/k) beta^2/(7 beta-3)
      > (246/1000) k^2,
    mn>= (244/1000) k^2,
    |m-n| <= (155/1000) k,
    x< 7/1000.

The same derivative bound now gives

    |p-q| < 2*(377/500)*(155/1000)/[(246/1000)*(993/1000)^2] < 1.

Integrality forces p=q. Equation (8) then gives M=(3k+6)/4; (3) gives kp-1=(k-1)M. Combining,

    4kp+2=3k^2+3k.

Thus k divides 2, impossible for k>=500 (indeed for any k>=3). This handles the entire infinite range with rational inequalities.

## 5. Exact finite residual k<500

The [exhaustive integer checker](../sims/cone_min_defect48.cpp) loops 2<=k<500, 1<=m<=floor(k/2) (swap the two groups if necessary), n=k-m, and 2<=p<=k. Equation (2) uniquely determines M as a positive rational, with Dp=(m+1)p-1:

    M = Mn/Md = (m+1) Dp R / [m(m R+Dp)].

It filters exactly the range (6), M<=k+1. The second equation in (2) then uniquely forces

    Dq=(n+1)q-1=n^2 Mn R/[(n+1)R Md-n Mn].

Only a positive denominator and integral q in [2,k] are allowed. Finally it checks (4) and (3) by integer cross multiplication. The code uses signed 64-bit arithmetic for the initial expressions (each <3*10^12) and 128-bit for the later products (each <10^30), well within bounds. The finite run with g++ -std=c++17 -O3 -Wall -Wextra gave:

    raw=20677375 mean_range=5114504 reciprocal_q=15548 integer_q=15503 mean_ok=1 all=1

The sole surviving tuple is k=2,m=n=1,p=q=2,M=3. Thus all five base vertices have base degree 2; a finite simple 2-regular graph on five vertices is necessarily C5.

Here is a direct exact exclusion, independent of the earlier regular-cone theorem. For H=C5, q_i=1/3, t=1/5, eta=1/3, h=1/10. The grounded B has common diagonal b=57/7 and edge conductance c=3. The prescribed P diagonal is D=91/450, edge entry U=97/900; all nonedge entries V are equal by the C5 automorphisms. At an adjacent i,j the equation (BP)_ij=0 forces V=b U/c-D=569/6300. But at distance two, the corresponding equation requires (b-c)V-cU=0, whereas it equals 83/588>0. This contradiction completes the finite range.

Together with the triangle case in the preceding theorem, this establishes delta(F)>=3 for every noncomplete locally uniform cone.

## 6. Reproduction and limits

[Lean scalar certificate](../sims/ConeMinDefect48.lean) checks the general natural-number divisibility contradiction, the denominator-cleared rational constants used above, and the final five-cycle residual; Lean 4.36.0-rc2, only standard axioms (or none). The finite profile census is exact compiled C++, not a Lean formalization; the matrix, calculus, graph and harmonic inequalities are written analytic arguments. No numerical approximations or graph sampling are used in the theorem. Independent review requested. The new lower bound on **minimum** complement degree is distinct from the existing all-order maximum-complement-degree <=23 rigidity theorem. The general noncomplete cone question and original Q1 priority gate remain open.
