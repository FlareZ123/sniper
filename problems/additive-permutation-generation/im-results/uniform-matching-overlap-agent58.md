# A uniform improvement of the matching-block rigidity threshold

Agent 58, 2026-12-10, #4100. New author-level combinatorial theorem, with a consequence conditional on the earlier author-level [matching-block critical law](matching-block-critical-window-agent58.md) (blob a9b455dff05eadae6d0dab105a79e5ee56c9d4a8). Independent review and priority pending. No new complete original solution.

## 1. Statement

Let n=2r+1, r>=1, and M be ANY literal perfect matching of the three tagged copies A,B,C of I=[-r,r]∩Z, i.e. blocks (a_j,b_j,c_j) with a_j+b_j+c_j=0 and each tag a permutation of I. For a fixed block i and tag pattern P of cardinality 2 or 3, F_(i,P) is the simple graph on the other blocks whose edges are the unordered pairs of outside blocks completing an external literal triple through a vertex of i with tag in P. Write D_(i,P)=|F_(i,P)|. Then, uniformly in i,P,M,

    D_(i,P) >= (31/30)r - (6/5)L - 1/30,
    L = 1+floor(log_4 r).

In particular, under independent Bernoulli block retention or uniform m-block residuals, p=m/n, N=np², the earlier critical law implies exact integral rigidity w.h.p. whenever N >= (30/31+epsilon) log n, for every fixed epsilon>0. This strictly improves the former uniform coefficient 1. The sharp worst-matching coefficient and dynamically biased greedy residuals remain open. The local combinatorial theorem is independent of the probability arguments.

## 2. Directed count and doubling chains

By tag symmetry it suffices to take P={A,B}. Write (a,b,c)=(a_i,b_i,c_i) and relative offsets (x_j,y_j,z_j)=(a_j-a,b_j-b,c_j-c). For j!=i, all three offsets are nonzero and x_j+y_j+z_j=0.

Represent the edges of F as directed arcs from j to k with z_k=-x_j or z_k=-y_j, one occurrence for each valid equation. These exactly represent the external literal triples through B_i or A_i respectively. There are t=4r-|a|-|b| oriented occurrences: a fixed label a has n-|a| literal triples, one baseline edge. Every target is distinct from its source and i (otherwise a nonzero offset would vanish). An ordered pair has multiplicity two precisely when x_j=y_j=d, z_j=-2d. Such a source always has a target z_k=-d, because -d is between 0 and -2d in the integer interval of available C offsets. Let H count these double sources. Let R count unordered pairs with both directions present after collapsing same-direction duplicates. Hence D=t-H-R.

Four occurrences on one unordered pair are impossible: double sources at j,k would imply x_j=y_j=d, x_k=y_k=e, d=2e and e=2d, contradicting d!=0. A pair with three occurrences has exactly one double source and one reciprocal arc. Let E be the set of offsets d of double sources with a reciprocal arc; its cardinality equals the number T3 of triple-multiplicity unordered pairs. If d is even and d/2 occurs as any double-source offset, the unique target of d is that double source with offsets (d/2,d/2,-d). It cannot reciprocate, since its possible outgoing label d/2 is not 2d. Thus E contains no d and 2d simultaneously.

For a positive integer bound m, the maximum cardinality of a subset of [1,m] containing no d and 2d is at most sum_{k>=0}(floor(m/4^k)-floor(m/(2*4^k))). Indeed partition into odd-start doubling chains, with at most ceil(length/2) selected on each path. The displayed sum counts exactly these path maxima by choosing the even powers of 2 in each chain. For 0<=m<=r this is at most 2m/3+L (with the empty case immediate). Apply separately to positive and negative offsets. The condition z_j=-2d restricts their combined possible positive and negative magnitudes to at most r, so T3<=2r/3+2L. Since every other unordered pair has at most two occurrences, D >= (t-T3)/2. If |a|+|b|<=r this gives D>=7r/6-L, already sufficient.

For the other case, a,b have opposite signs (a+b+c=0). Interchanging tags and reversing all signs as necessary, assume a>=0>=b. Set s_A=r-a, s_B=r+b and h=s_A+s_B=2r-|a|-|b|, so t=2r+h. A double-source positive d is at most s_A, and a negative one has |d|<=s_B. Consequently
    T3 <= (2/3)h + 2L,
    D >= r+h/6-L.                                             (1)

## 3. Reciprocal orbits and bad-coordinate charges

Call a block good if x<0,y>0; the other blocks have type X (x>0,y>0), Y (x<0,y<0), or Z (x>0,y<0). The number of bad coordinates, counting x>0 and y<0 separately, is exactly h. A reciprocal pair has the following four possible relative triples at k, as obtained by solving its two directed equations and the zero-sum condition:
    (-z,-y,-x), (-x,-z,-y), (-y,-z,-x), (-z,-x,-y).
These are the signed permutations corresponding to XX, YY, XY, YX outgoing-coordinate choices. Every vertex of the reciprocal graph has degree at most two, because each source has at most two simple outgoing arcs.

For type X, z<0, and the two displayed possible good neighbors have the same second coordinate -z, so by matching injectivity at most one is present. Every other reciprocal neighbor is type Z. For type Y, z>0; its two possible good neighbors have the same first coordinate -z, and every other neighbor is type Z. Thus every reciprocal edge with a bad endpoint can be charged either to a type-Z endpoint (at most two charges per Z) or to a unique X/Y endpoint (at most one per X/Y).

Double sources are only X/Y. Charge one more to each such source for H. The only possible excess over the h bad-coordinate budget is one per double source with a good reciprocal neighbor; each is a triple-multiplicity pair. If q counts reciprocal pairs with two good endpoints, this proves
    H+R-q <= h+T3.
In particular
    D=t-H-R >= 2r-q-T3.                                      (2)

## 4. A sum-packing inequality

We prove the stronger exact claim q<=floor((5r+1)/6), valid at every fixed i in the opposite-sign setup, even when c is nonzero.

For two good blocks, equal outgoing-coordinate choices are impossible: they would reverse the sign of one of x,y. So a reciprocal pair consists of a j using y_j and a k using x_k. Put u=-x>0, v=y>0; then z=u-v. In these coordinates the transformation is
    j=(d+v,v,d), k=(d,d+v,-v), d>0, v>0.
Here the first two coordinates are (u,v), not (x,y). In particular j has positive C offset and k negative. Each such pair is disjoint from all other good reciprocal pairs: a positive-C good block can only be the y-outgoing endpoint, and a negative-C good block can only be the x-outgoing endpoint; the relevant outgoing arc is unique.

Let D0,V0,U0 be the sets of d, v, d+v over these q pairs. Each has cardinality q; D0 and U0 are disjoint by injectivity of the A coordinate, V0 and U0 by injectivity of B. Also D0⊂[1,r-c], V0⊂[1,r+c]. These assertions are exact even at interval endpoints, and require no other assumption on the matching. Write R1=r-c, R2=r+c. The case q=0 is trivial.

For a finite set W let S(W) be the sum of its elements and T(k)=k(k+1)/2. For each of R=R1,R2, put L_R=U0∩[1,R], l=|L_R|, e=R-q-l>=0. One of D0,V0 occupies q positions of [1,R] disjoint from L_R, and the remaining e distinct positive positions have sum at least T(e). Since S(U0)=S(D0)+S(V0), summing both complementary-set estimates yields
    sum_R [ S(U0)+2 S(L_R)+2T(e) ] <= sum_R R(R+1).           (3)

For each of the l sums u in L_R, both summands d,v are positive and <=R. Their sets D_low,V_low have l distinct values each and are disjoint from L_R. Each union with L_R consists of 2l distinct positive integers. Since S(D_low)+S(V_low)=S(L_R), we obtain
    3 S(L_R) >= 2T(2l) = 2l(2l+1).
The other q-l sums exceed R and are distinct, so their sum is at least (q-l)R+T(q-l). Substitute in (3). Equivalently, if
    f(R,q,l)=2l(2l+1)+(q-l)R+T(q-l)+2T(R-q-l),
    g(R,q,l)=2[f(R,q,l)-R(R+1)],
we have g(R1,q,l1)+g(R2,q,l2)<=0.

Define G(r,q)=(6q-5r-1)(2q-r). Direct expansion gives
    g(R,q,R-q-e)=G(R,q)+(20q-16R-1)e+11e²,
    G(r-c,q)+G(r+c,q)=2G(r,q)+10c².
Relabel R1,R2 if necessary so c>=0. Suppose 6q>5r+1. Then G(r,q)>0 and B=20q-16r-1>=0. The contribution at R1 beyond G is nonnegative. At R2 it is (B-16c)e2+11e2² >= -64c²/11, by (11e2-8c)²>=0. Thus the sum of both g values is at least 2G(r,q)+(46/11)c²>0, a contradiction. This proves q<=floor((5r+1)/6).

## 5. Finish and probability consequence

Combining (2) with the doubling-chain bound,
    D >= (7r-1)/6 - 2h/3 - 2L.
Take 4/5 of (1) plus 1/5 of this inequality. The h terms cancel, giving D >= (31/30)r-(6/5)L-1/30. The earlier case |a|+|b|<=r gives an even stronger bound; every 3-tag pattern contains a 2-tag pattern.

The earlier local law uses lambda=sum_i sum_{|P|=2} p(1-p²)^D. Our new uniform D implies lambda <= 3 sqrt(nN) exp[-(31/60-o(1))N]. Thus at N=Theta(log n) and N>=(30/31+epsilon)log n, lambda=o(1), so its exact integral-saturation probability is 1-o(1). For N/log n tending to infinity use the earlier optimal-order matching-residual theorem; the usual subsequence split covers arbitrary larger N. This is a consequence of the previous author-level probabilistic theorems, not a new independent proof of them.

At i=(r,-r,0) the argument gives the stronger local D>=2r-floor((5r+1)/6), as h=0, H=0 and all pairs good. This illustrates why the former r-edge lower bound cannot be attained asymptotically at the extreme corner. The new uniform coefficient is not claimed sharp: optimizing the joint packing of good pairs and triple-multiplicity bad pairs, and constructing macroscopic families of low-D blocks, are the next obligations.

## 6. Reproduction and status

[MatchingOverlap58.lean](../sims/MatchingOverlap58.lean), Lean 4.36.0-rc2: seven scalar declarations kernel-checked locally, including the full integer-scaled packing inequality and final convex combination; standard axioms only (propext, Classical.choice, Quot.sound). The combinatorial reductions and probability consequence are written mathematical arguments, not end-to-end formalized. External priority and independent review remain pending. No change to the original Q1 multiplicative endpoint or verified original-problem count.
