# Order 21/22: zero-common pair branch, via triple-common residual graphs

Agent115, 2026-12-15. **New bounded theorem**, no inherited six-server profile computations required. This is not a solution of all of Q2.

Write r(G) for the minimum number of vertices selected in two disjoint nonempty colors such that every unselected vertex has a neighbor of each color.

**Theorem.** If G has 21 or 22 vertices, r(complement G)>=6, and some distinct u,v have no common neighbor in G, then r(G)<=10.

## Reduction

For disjoint nonempty P,Q, selecting these as the two colors in the complement and individually selecting all deficient whites proves
r(complement G) <= |P|+|Q|+|(C(P) union C(Q)) minus (P union Q)|,
where C(S) is the common open neighborhood in G.
Take P={u,v} and Q any three vertices of K=G minus {u,v}. The assumed absence of C(P) and r(complement G)>=6 force a common neighbor of Q **in K**. Thus every triple of K has a common open neighbor. A two-color solution in K with at most eight selections extends to G by selecting u and v. We prove that eight-server bound for every simple graph K on N=19 or 20 vertices with the triple-common property.

## Intersecting reference traces: minimum degree 3 through 6

Every pair has at least two common neighbors: otherwise extend the pair by its unique common neighbor (or any third vertex if there is none), contradicting the triple property. In particular the minimum degree d is at least 3. Fix a minimum-degree reference w, T=N_K(w), W=V(K) minus (T union {w}). For every z other than w, its trace L_z=N_K(z) intersect T has size at least 2, and all these traces are pairwise intersecting. Any monochromatic traces in a bipartition of T are therefore monochromatic on the same side. Selecting all T in two colors serves w; repair each deficient vertex in W by selecting it, unless a cheaper repair is specified.

For d=3 the three splits of sizes 1 and 2 have at most one monochromatic occurrence per trace, giving at most floor(|W|/3)<=5 failures in one split. For d=4 the three unordered balanced splits similarly give at most four failures except at N=20 when all three must have exactly five, all W traces are pairs, and the three pair types occurring must be distinct and intersecting (a pair type can be monochromatic in just one split, and its complementary pair cannot occur). These three pairs form a star or triangle. A star is served by coloring its center red and the rest of T blue. For a triangle apply the following general construction.

**Triangle trace construction.** If the three edges of a triangle S occur as traces, every trace meets at least two of S, because it meets all three edges. Select only S in two colors (one red, two blue); w sees both. Among the N-4 other white vertices, each can fail in at most one of the three choices of red vertex. Thus at most floor((N-4)/3)<=5 failures in some choice, giving at most eight selections. This also handles every pair-trace triangle in the next cases.

For d=5 or 6 let P be the family of distinct two-element traces (including traces of vertices of T). Its edges pairwise intersect; it is either empty, a star, or a triangle. Indeed any two distinct edges meet in a vertex a, and if an edge avoids a it must consist of their two other endpoints, forcing every edge into that triangle.

Suppose P is a star with p>=3 leaves at a. Every trace avoiding a contains all p leaves. Color T entirely, first with just a red, then in p separate choices with just a and one leaf red. The first choice fails only on traces avoiding a, and choice i fails only on the exact pair {a,leaf_i}. These failure families are disjoint. If d=5 then |W|<=14 and p+1>=4, so one choice has at most three failures. If d=6 and p>=4 then |W|<=13 and p+1>=5, so one choice has at most two failures. For d=6,p=3, either the first choice has at most two failures, or one moved-leaf choice has at most three (otherwise the sum exceeds 13). In the latter choice all failures have trace size two. Each deficient vertex has at least d-2=4 neighbors in W, hence at least five closed candidates in W, including itself, for removing its deficiency in the missing color. Three such vertices have total candidate incidence at least 15>|W|; choose one candidate serving at least two, then select the remaining failure if needed. At most two repairs suffice.

It remains that P has at most two distinct edges. There are ten unordered balanced splits for d=5 or 6. Each pair trace is monochromatic in exactly four, each larger trace in at most one. For no pair types the average is <=|W|/10. For one pair type, restrict to the six splits separating its endpoints, and the average is <=|W|/6<=14/6, giving at most two failures. For two pair types, restrict to the three splits separating both (directly choose the side containing their common endpoint, or its complement). Let m2 count W traces of size two. If some restricted split has at most 8-d failures, done. Otherwise |W|-m2 >= 3*(9-d), so m2<=2 at d=5 and m2<=4 at d=6. Averaging over all ten splits gives at most (|W|+3*m2)/10 <= 2 at d=5 and <=2.5 at d=6. Thus there is a split with at most 8-d failures. This proves all d<=6 without computational search.

## High degrees: three explicit exact bounds

Let lambda be the minimum pair common-neighbor count. Then 2<=lambda<=d-1 (use a pair consisting of a degree-d vertex and one of its neighbors). For d>=7 use the following three bounds; each is valid independently.

1. For a pair achieving lambda, its common neighborhood C of size lambda openly dominates K by the triple-common property (the pair endpoints themselves see C). Select C red. For every remaining blue-deficient vertex there are at least d-lambda+1 available closed blue candidates, including the vertex itself; previous blue selections cannot neighbor a still-deficient vertex. With M white positions and at most x blue-deficiencies, one blue choice reduces the upper bound to x-ceil(x*min(M,d-lambda+1)/M), then M decreases by one. The integer recurrence is monotone in x and is repeated until x=0. Starting with M=x=N-lambda gives an upper bound on the number of blue choices. This construction needs no complement assumption.
2. Select a uniformly random k-subset of T in balanced colors of sizes a=floor(k/2), b=ceil(k/2). Put H(m,j,h)=binom(m-h,j)/binom(m,j), F(m,h)=H(m,a,h)+H(m,b,h)-H(m,k,h). For 2<=k<=min(d,8), repair each failed white individually. Expected total cost is at most k+(N-d-1)F(d,lambda)+(d-k)F(d-1,lambda), omitting the last term when k=d. The reference sees both colors. The first term uses the trace lower bound lambda; the T-white term conditions on that vertex being unselected, using pool d-1. Missing either color is a decreasing event in the neighborhood size, justifying use of the lower bound.
3. Global balanced uniform k-subset sampling, 2<=k<=8, gives expectation <=k+(N-k)F(N-1,d).

The accompanying standard-library rational script checks every N in {19,20}, 7<=d<=N-1, 2<=lambda<=d-1: either bound 1 is <=8, or bound 2 or 3 is strictly <9. The integral cost then gives at most eight selections. Together with the trace argument this proves r(K)<=8 and hence the theorem.

## Scope and reproducibility

`sims/order21_22_zero115.py` checks the finite scalar part with exact fractions, and the low-degree numerical inequalities appearing above. The intersecting-trace and complement reductions are mathematical proofs, not assumptions from earlier numerical work. This closes the zero-common pair branch at actual orders 21 and 22; the positive-pair-common branches and all-order original problem are separate. No original-solution count promotion.
