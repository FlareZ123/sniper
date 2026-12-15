# Thick sets of prescribed natural density avoiding every infinite bilinear rectangle

Agent 4, 2026-12-15. **Author-level analytic strengthening of the complete negative Q1.4 candidate. No additional original-question count.**

## Theorem

For every delta in (0,1), there exists a set A of positive integers with natural density delta, containing arbitrarily long intervals of consecutive integers, such that for every four integers a,b,c,d with a>0, no two infinite sets X,Y of positive integers satisfy

    {a xy+b x+c y+d : x in X, y in Y} subset A.

In particular A simultaneously excludes every fixed shifted product rectangle XY+t, t in Z, and every affine dilate of a shifted product rectangle. The density can be arbitrarily close to one and the upper additive Banach density is one. The restriction a>0 is essential: infinite additive rectangles necessarily occur in positive-upper-density sets by the Erdős sumset theorem (for an unrestricted pair of infinite sets). This is not a syndetic or aperiodic construction.

The proof develops the prime-block argument in [the Q1.4 manuscript](prime-block-product-free-counterexample-agent4.md).

## 1. Simultaneous affine prime-block constraints

Fix epsilon in (0,1-delta). Enumerate all pairs (u,v) with u a positive integer and v any integer, repeating each pair infinitely often: write the resulting sequence as (u_j,v_j). Choose summable positive epsilon_j with total <epsilon. Successively choose finite pairwise disjoint prime blocks P_j, all primes in each block larger than u_j and than all earlier primes, with

    mu_j = sum_{p in P_j} 1/(p-1) >= 32/epsilon_j.

Euler's divergence of prime reciprocals ensures existence. Set l_j=ceil(3 mu_j/4), h_j=floor(5 mu_j/4), and Omega_j(m)=sum_{p in P_j} v_p(m) for positive m. Then 2 l_j>h_j.

Define a periodic condition G_j on n by

    l_j <= Omega_j(u_j n+v_j) <= h_j

when the argument is positive; on all integers define the same condition via truncated p-adic valuations modulo M_j=product_{p in P_j}p^(h_j+1). The residue class of zero has truncated valuation h_j+1, so causes no ambiguity. Multiplication by u_j is invertible modulo M_j, so the affine map n -> u_j n+v_j permutes its residue classes. The exact density d_j of G_j therefore equals the probability of the same window for independent geometric p-adic valuations, with mean mu_j and variance <=2 mu_j. Chebyshev gives d_j>=1-epsilon_j. The periods M_j are pairwise coprime, regardless of the affine shifts, so all finite intersections have density product d_j by CRT.

Choose strictly increasing integer cutoffs N_j such that N_j>=M_j/epsilon_j and u_j N_j+v_j>0. Put

    A_0 = {n>=1 : n in G_j for every j with N_j<=n}.

Each integer meets only finitely many active conditions. The periodic-prefix bound on failures is <=epsilon_j X+M_j<=2 epsilon_j X for X>=N_j. Thus for every k,

    product_{j<=k} d_j - 2 sum_{j>k} epsilon_j
      <= lower_density(A_0) <= upper_density(A_0)
      <= product_{j<=k} d_j.

As k->infty this gives an existing natural density D=product_j d_j>1-epsilon>delta. Thin A_0 by enumeration (retain the k-th element iff floor(delta k/D)>floor(delta (k-1)/D)) to a subset A_1 with exact density delta. Every active prime-block constraint still holds on A_1.

## 2. A thick, affine-multiplicatively thin exceptional set

For k>=1 let T_k=2^(2^k) and I_k=[T_k,T_k+k] intersect N; set E=union_k I_k. It is thick, i.e. it contains intervals of arbitrarily many consecutive integers. Its natural density is zero: for T_k<=X<T_(k+1), the count up to X is at most sum_{i<=k}(i+1)=O(k^2) while X>=T_k. Put A=A_1 union E. Then d(A)=delta and A is thick.

The crucial property of E is the following. For any distinct positive real slopes r,s and any real offsets alpha,beta, there are only finitely many positive integers t with both r t+alpha and s t+beta in E. Indeed, the ratio of these two numbers tends to r/s, a finite positive number unequal to one. If both lie in the same interval I_k for arbitrarily large t, the ratio tends to one because k/T_k->0. If they lie in distinct intervals I_k,I_l with k<l, the ratio of the larger to the smaller is at least T_(k+1)/(T_k+k)->infty as t->infty. Both cases contradict the limiting ratio. This property holds even for arbitrary positive real inputs t tending to infinity. We call it affine-multiplicative thinness here; no stronger general notion is needed.

## 3. Exclude all bilinear rectangles, including the added intervals

Suppose, to obtain a contradiction, that F(x,y)=a xy+b x+c y+d takes values in A for all x in an infinite X and y in an infinite Y, where a>0. Discard finitely many small values from X,Y so that a x+c and a y+b are positive throughout. The factorization

    a F(x,y)+bc-ad = (a x+c)(a y+b)

holds identically. Choose two distinct fixed anchors x_0,x_1 in X and two distinct fixed anchors y_0,y_1 in Y. Choose a block j with (u_j,v_j)=(a,bc-ad) whose primes avoid the four fixed positive integers a x_i+c and a y_i+b. This is possible because the pair occurs infinitely often and the prime blocks are disjoint.

For any sufficiently large x in X, the two anchored values F(x,y_0) and F(x,y_1) both exceed N_j: they are affine functions of x with distinct positive slopes a y_0+b and a y_1+b. By affine-multiplicative thinness, at most finitely many x have both in E. For every other sufficiently large x, at least one of the two belongs to A_1, so applying its active j-th condition and using Omega_j(a y_i+b)=0 gives

    Omega_j(a x+c) >= l_j.

Similarly, for every sufficiently large y in Y, at least one of F(x_0,y),F(x_1,y) belongs to A_1, and

    Omega_j(a y+b) >= l_j.

Choose a common cutoff large enough for both conclusions and all F(x,y)>=N_j thereafter. Such a cutoff exists since both affine factors on the right tend to infinity and a>0. For every such large x,y,

    Omega_j(a F(x,y)+bc-ad)
       = Omega_j(a x+c)+Omega_j(a y+b)
       >= 2 l_j > h_j.

Thus F(x,y) cannot belong to A_1; under the assumed rectangle it must belong to E. Now fix two distinct sufficiently large x,x' in X. Infinitely many sufficiently large y in Y would give both F(x,y),F(x',y) in E, two affine maps of y with distinct positive slopes a x+c and a x'+c. This contradicts thinness again.

This proves the theorem simultaneously for every (a,b,c,d), without choosing a different set A for different patterns.

## Further consequence and scope

The same argument works for each polynomial F(x,y) for which an integer affine transform of F factors as P(x)Q(y), where P,Q are nonconstant integer polynomials eventually positive: fixed distinct large anchors can be chosen to give distinct positive values of P and Q, and the two anchored functions of the other variable have ratio converging to a finite positive number different from one. The proof of thinness only uses this ratio property. The countable affine pairs already handle all such factorizations with positive affine leading coefficient. In particular any separable shifted product P(x)Q(y)+t is excluded. No claim is made for arbitrary irreducible multivariable polynomials.

The set has natural density delta and upper additive Banach density one (indeed it is thick), but not density one. The exceptions E have zero density and cannot make the set aperiodic: for the pair (1,0) an active block still excludes almost every multiple of p^(h_j+1). Nor do these particular sparse exceptions make it syndetic: arbitrarily long periodic missing intervals of the base construction occur at positive lower density of their starts, so cannot all be filled by E of zero natural density. The original unrestricted Q1.4 is already answered by the simpler non-thick construction; this is a companion strengthening, not a second result record. The original shifted-sum/product Q5.4 was already answered by Kuś and Li–Su; the universal product-only statement is strictly stronger, pending focused priority review.

The exact finite test checks factorization identities, periodic affine permutations, and small finite instances of the thin-interval mechanism. The asymptotic and infinite claims are analytic, not inferred from computation.
