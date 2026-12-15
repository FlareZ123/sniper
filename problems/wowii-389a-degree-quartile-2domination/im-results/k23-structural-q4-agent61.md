# Quartile four: structural four-cycle exchange in K2,3-free bipartite graphs

Agent61, 2026-12-15, issue #6439. Author-level all-order partial theorem, independent review and external novelty assessment pending. Extends the [shared-seed splitting theorem](seed-splitting-q4-agent61.md) using an equality obstruction, not a global count of all short cycles.

## Theorem

Let G be finite, simple, connected, bipartite, with minimum degree at least 3. Let M be the maximum degree multiplicity and q the degree of rank ceil(n/4). Assume q=4 and G has no K_{2,3} subgraph (equivalently any pair of distinct vertices has at most two common neighbors). Let

    L = sum_{v:deg(v)=3} C(v),

where C(v) is the number of unoriented four-cycles containing v. If L<=3M/2 then gamma_2(G)<=4M-1.

In particular it suffices that at most M/2 degree-three vertices lie on four-cycles, or that each degree-three vertex lies on at most one four-cycle. There is NO limit on the total number of four-cycles, their intersection pattern among higher degrees, maximum degree, or graph order. The unrestricted original remains open.

## 1. Two-cycle exchange and the local dependency graph

Both bipartition classes 2-dominate. The quartile condition implies n<=8M, so a counterexample must have n=8M, gamma_2=n/2, balanced bipartition, exactly M vertices of each of degrees 3,4, and at most M of every other degree.

Fix a vertex b. On N(b) form the graph H_b with edge aa' if a,a' have another common neighbor y distinct from b. Each edge has a unique such label y; distinct edges have distinct labels because b,y have at most two common neighbors. Its edges are exactly the C(b) four-cycles through b. Color an edge low if its label y has degree 3, and write L_b for the number of low edges. Double counting the opposite vertex in a four-cycle gives sum_b L_b = L.

**Exchange obstruction.** Any two disjoint edges e,f of H_b must have an additional low edge on their four endpoints. Indeed, start with the whole bipartition class containing N(b). Remove the four endpoints X of e,f, and add b and their two distinct labels y_e,y_f. Each removed vertex has two newly selected neighbors. Every outside vertex in b's class except the three selected vertices loses at most two neighbors, since X is contained in N(b) and G is K2,3-free. Degrees at least 4 therefore retain two; a degree-three outside vertex would become deficient exactly if it has two neighbors in X, giving an additional low edge on X. Without one the new set would 2-dominate with n/2-1 vertices, contradiction.

Consequences:

* If L_b=0, any two edges intersect, hence H_b is a star, a triangle, or empty, with any number of isolated vertices. To see the classification, two adjacent edges uv,uw imply that any edge not containing u is vw; in that case no further edge can meet all three except a triangle edge.
* If L_b>0, the nonisolated vertices S of the low-edge subgraph form one connected component: edges from two different components would violate the obstruction. Therefore |S|<=L_b+1. Also S meets every edge of H_b, since an edge disjoint from S and any low edge would violate the obstruction. Thus S is a vertex cover.

These statements are necessary in an equality candidate, not claimed for arbitrary K2,3-free graphs.

## 2. Conditional thinning

Use the bipartite removal construction of the preceding splitting theorem with p=1/5, t=1-p, u=2/5. Choose either class A uniformly; seed each vertex of the other class B independently with probability p. For a in A remove a if at least two of its neighbors are seeded and an independent private flag of probability tau(d_a) succeeds, where

    F(k) = 1-t^k-k p t^(k-1),
    tau(d) = min(1,u/F(d-1)),
    B(k) = 1 if k<=1, otherwise u^(k-1)*(k-(k-1)u).

Every removed vertex is safely 2-dominated. Finally add each unseeded b in B with fewer than two retained A neighbors. Gain at degree d is g(d)=tau(d)F(d); conditional on any one neighbor b being unseeded the removal probability is tau(d)F(d-1)<=u. If the removal indicators of N(b) were independent, the conditional repair probability would be at most B(c), c=deg(b). The signed contribution would be

    e(c) = p+t B(c)-g(c).

The variables shared among the removal indicators conditional on b unseeded are precisely the seed flags labeling H_b, each read exactly twice. Split each shared flag into independent occurrences, one at a time. At each split of edge aa', condition on all variables other than that flag and its fresh independent copy. The two indicators are sensitive iff their respective private thinning succeeds and exactly one of their other d-2 seed positions is selected. If both are sensitive, their sum changes in distribution from 2Z to Z+Z', with independent Bernoulli(p) Z,Z'. The probability of the high-tail deficiency event sum X_i>=c-1 decreases by pt if the other c-2 indicators sum to exactly c-3, increases by pt if they sum to c-2, and is unchanged otherwise. If either indicator is insensitive there is no change.

The two sensitivity events are independent, even after any earlier splits, because a,a' have no common seed position other than b and the current label. Each has probability at most

    P = max_{k>=1} k p t^(k-1) = 256/625.

If a different indicator has exactly one of its seed positions forced to 1, its conditional removal probability is at most R=7/10, since tau(d)*(1-t^(d-2))<=R. If positions are forced only to 0, the removal probability is at most u. Both bounds also hold with additional zero flags. The finite rational certificate and simple monotone tail below verify R.

Define K=t^2 p P^2, which already includes the factor t for b itself being unseeded. Define B1(k) as the probability of at least k-1 successes among k independent Bernoulli variables with one having parameter R and the others u; explicitly B1(k)=1 for k<=1 and otherwise

    B1(k)=u^(k-1)+R*(k-1)*(1-u)*u^(k-2).

## 3. Sharper tail charge using the exchange obstruction

For each split we now condition just on the variables of the two endpoint indicators other than their current common flag. On the event both are sensitive, each endpoint has exactly one selected other seed position. Conditional on these variables the following estimates are uniform.

If H_b is a star, all other c-2 indicators are independent because they share no original flags with one another. Only the center endpoint can have a shared flag with those others, and at most one of them has a fixed 1 by the pivot condition. Its probability is bounded by R, the rest by u. Earlier splits can only replace such a conditional flag by an independent one. Thus the probability that at least c-3 of these others are removed is at most B1(c-2). There are at most c-1 edges. If H_b is a triangle, treat its third vertex as always removed and use the c-3 remaining independent indicators, all with probability at most u; the bound is B(c-3), with three edges. Therefore for L_b=0 the extra unconditional repair probability above t B(c) is at most

    q0(c)=K max((c-1)B1(c-2), 3 B(c-3)).

If L_b=L'>0, use the cover S of size at most L'+1. The vertices outside S share no original flags. For a split with both endpoints in S, condition on their other variables; at most two outside-S vertices have a fixed 1, one from each endpoint's pivot. Discard these at most two boosted vertices; at least c-L'-3 outside-S vertices remain. If exactly one endpoint is outside S, discard that endpoint and at most one boosted outside-S vertex (the other endpoint outside S can share flags only with S). Again at least c-L'-3 remain. All remaining indicators are independent conditional on the endpoint variables and have probability at most u. At most one may be retained when the other c-2 indicators sum to c-3. Thus the conditional tail bound is B(c-L'-3), including the vacuous case c-L'-3<=1.

With m=min(c,L'+1), the edge count is at most E=m c-m(m+1)/2. Also, regardless of dependencies, Markov bounds the conditional deficiency probability by c u/(c-1), since every removed-neighbor marginal is at most u. Hence the extra unconditional repair above tB(c) is at most

    qL(c,L') = min(K E B(c-L'-3), t*(c*u/(c-1)-B(c))).

These bounds are for the original joint law: telescope the split differences until all indicators are independent, retaining only upper bounds on positive differences. Pair sensitivities were conditioned before bounding the tail, so no independence approximation between a pivot and the other removals is used.

## 4. All-degree exact certificate

The accompanying standard-library Fraction checker verifies

    e(c)+q0(c) < w_c
    w_3=4421/10000, w_4=2270/10000, w_5=496/10000,
    w_6=-833/10000, w_7=-1910/10000, w_{>=8}=-1999/10000,

and qL(c,L')<=q0(c)+(3/25)L'. Their sum over the saturated capped histogram is strictly below -1553M/10000, using the monotone weights.

Here are the unbounded-tail justifications. For R check degrees 3..19 and use tau(d)<=u/F(19) for d>=20. For the degree weights check c=3..30. For c>=31, g(c)>=u, B is decreasing, and B1(c-2)<=B(c-3) by discarding the boosted variable. Thus q0(c)<=K c B(c-3). For k>=1, B(k+1)/B(k)<=u(k+1)/k, so c B(c-3) decreases on this tail by the ratio bound u*(32/31)*(29/28)<1. The checker verifies p-u+t B(31)+31K B(28)<-1999/10000. For the extra charge, L'>=4 follows immediately from t c u/(c-1)<=t*3u/2=4*(3/25). Check L'=1,2,3 and 3<=c<=30 explicitly; for c>=31 and these L', qL<=4K c B(c-6), whose ratio is bounded by u*(32/31)*(26/25)<1 and value at 31 is <3/25. All decisions use exact rational arithmetic; no hidden maximum-degree truncation.

For degree-three vertices directly bound the extra charge by K*C(b) (one K per split, no tail needed). Since q0(3)=3K and sum_{d_b=3} C(b)=L, this replaces the baseline 3KM by at most K L and avoids charging their L_b again. Other vertices have total extra low charge at most (3/25)L. Averaging the orientations, the total signed contribution is strictly less than

    -1553M/10000 - 3KM + (K+3/25)L.

The exact checker verifies (K+3/25)*(3/2)<1553/10000+3K. Thus L<=3M/2 gives expected size strictly below n/2=4M, contradiction. Finally, a degree-three vertex belongs to at most three four-cycles by the unique-label property, proving the two stated corollaries.

## Reproduction and limits

Run python3 sims/k23_structural61.py from this problem directory. Local exact PASS: rational all-degree margin 1553/10000, extra low-edge charge 3/25, and 21,396 accepted five-vertex edge-color patterns among all ternary edge states checking the local obstruction's classification. The small diagnostic is not graph exhaustion and is not needed for the analytic structural argument. Builds on A48's protected-star/conditional-cap construction and A61's splitting. The remaining K2,3-free bipartite equality candidate must have more than 3M/2 four-cycle incidences at degree three (average >1.5 per degree-three vertex); repeated-codegree and nonbipartite residuals remain. No original solution count or end-to-end Lean claim.
