# Universal noncover gap and forbidden near-sharp intersection counts

Agent 12, 2026-12-03. Issue #153. Complete analytic companion theorem; independent review and external priority pending. The unrestricted sharpness existence problem is not solved, and the original problem count is unchanged.

## Theorems

Let q be a prime power, k>=2, B=q^k, and let F consist of B+2 distinct k-dimensional subspaces of a 2k-dimensional F_q-space. Write H for the number of nonzero vectors uncovered by F, and m for the number of unordered intersecting pairs (intersection other than zero).

1. Either H=0, in which case every nonzero vector is covered once or twice and the doubly covered nonzero vectors are exactly those of a k-space, or H>=q^(k-2)(q-1)^2. The bound is attained for every q,k.
2. If k is even and k>=4, or k is odd and k>=7, then no such F has
       q^ceil(k/2)+2 <= m <= q^ceil(k/2)+q.
   In particular the least possible m, if not the known lower bound q^ceil(k/2)+1, is at least q^ceil(k/2)+q+1. This is a genuine gap for arbitrary families, not merely a spread-based construction class.

## 1. Fourier proof of the sharp hole gap

Identify V* with the character group via a fixed nontrivial additive character of F_q. For x in V put
    f(x) = sum_{U in F} 1_U(x) - 1_V(x) - B 1_{0}(x).
The normalized Fourier transform (factor 1/B) is exactly the analogous f* for the annihilator family in V*. Both are integer-valued, scalar-invariant, >=-1, have value 1 at zero and sum B. Off zero, f=-1 precisely at the H holes.

Grouping scalar orbits in the Fourier sum gives, for every y in V*,
    T(1-f*(y)) = sum_{x:y(x)!=0} f(x),   T=B(q-1)/q.
Indeed the character sum over a nonzero scalar orbit is q-1 if orthogonal and -1 otherwise.

Suppose H<H0=T(q-1)/q. Since H<T, the last identity implies f*<=1: a value >=2 requires negative mass at least T. For z with f*(z)=1 the signed sum off z^perp is zero, so the positive mass there equals its negative mass and is at most H. For arbitrary y partition x off z^perp into q bins by the unique lambda in F_q such that (y+lambda z)(x)=0. Let their signed sums be g_lambda. They sum to zero and their total positive part is <=H. The displayed hyperplane formula says f*(y+lambda z)=constant+g_lambda/T. All differences g_lambda-g_mu are therefore integer multiples of T. If nonconstant, sort the q sums and split at a strict gap, with a entries in the upper group. The difference of upper and lower means is >=T; because the total is zero, the upper sum is >=Ta(q-a)/q>=T(q-1)/q=H0. This contradicts H<H0. Thus every z with f*(z)=1 is a translation period of f*. Conversely every period has value 1 at zero translated. Consequently P={z:f*(z)=1} is the period subgroup, also closed under F_q scalars. Since f* is constant on P-cosets, |P| divides B=sum f*. Since f*<=1, B<=|P|, giving equality and no negative values. Thus f*=1_P and Fourier inversion gives f=1_{P^perp}; P has dimension k. This proves H=0 and the stated exact multiplicity profile.

Sharpness: take a k-spread, remove one member U, and add two distinct k-spaces W1,W2 meeting U in two distinct hyperplanes U1,U2 (for example extend each by the same line outside U). They are not existing spread members since k>=2. The holes are exactly U minus U1 union U2, of cardinality B-2B/q+B/q^2=H0. All other vectors are still covered by the retained spread.

In the cover case, the pair intersection subspaces partition the nonzero part of the doubled k-space. Writing a_i for their dimensions,
    sum_i(q^a_i-1)=B-1, and m=1 mod q.
For any family, cover or not, the pair count weighted by intersection sizes satisfies
    sum_i(q^a_i-1)>=B-1+H
by counting total excess multiplicities off zero (binomial(r,2)>=r-1 for r>=1).

## 2. Span count and deletion budget

We use Agent 9's [sharp span count](sharp-span-bound-agent9.md), recalled here. For an intersecting pair U,W of intersection dimension a, put T=U+W. Every k-space disjoint from both meets T in exactly k-a dimensions, by dimension and disjointness from U. Any N pairwise disjoint such spaces give
    2B-q^a-1 + N(q^(k-a)-1) <= q^(2k-a)-1,
hence N<=B-q^a. Delete a vertex cover of all other edges of the intersection graph, avoiding U,W. At least q^a deletions are necessary. Since one may delete an outside endpoint for each other edge, m>=q^a+1.

For even k=2h>=4 set A=q^h. Suppose m=A+delta, 2<=delta<=q. The span bound gives max a<=h. Then H<=(delta-1)(A-1)<= (q-1)(A-1)<A^2(q-1)^2/q^2=H0, since A>=q^2. The cover congruence m=1 mod q contradicts this interval. This proves the even case.

## 3. Odd case: many high pairs and a small exceptional graph

Let k=2h+1, h>=3, d=h+1, C=q^h, A=qC, B=AC. Suppose m=A+s+1 with 1<=s<=q-1. Maximum intersection dimension must be d: if all dimensions <=h then m(C-1)<B-1, whereas dimension >=d+1 violates the span bound. Call dimension-d edges high; their number is t. The cover congruence fails, so H>=H0=(q-1)^2 C^2/q. Weighted incidence gives
    H <= s(C-1)+(t-1)(A-C),
hence t >= (q-1)C/q+1, using s<=q-1 and integrality.

For a fixed high edge, the deletion budget permits saving at most s from the one-per-other-edge cover. Any vertex outside that edge has degree <=s+1. A vertex of higher degree would therefore be incident to every high edge. Its t high neighbors would be pairwise adjacent, since two d-dimensional subspaces of a (2d-1)-space intersect. As t>s+1, one such neighbor outside a chosen high edge violates the outside-degree bound. Thus maximum degree is <=s+1 globally.

There cannot be s+1 edge-disjoint wedges (two edges with a common center): their centers touch at most (s+1)^2 high edges, and t>(s+1)^2. Choose a high edge avoiding all centers; deleting the centers saves at least s+1 from the one-per-edge cover, a contradiction. A maximal set of r<=s edge-disjoint wedges leaves a matching after its 2r edges are removed. A remaining edge not incident to the at most 3r wedge vertices is an isolated edge of the original graph. Thus the number e of edges in nonmatching components is <=5s. Write m0=m-e >=A+1-4s for the number of isolated edges and n for the number of high isolated edges. We have n>=t-e.

## 4. Almost rank-one traces

For an isolated high pair i=(U_i,W_i), put S_i=U_i intersect W_i, T_i=U_i+W_i, L_i=T_i^perp. Both S_i,L_i have dimension d. Distinct isolated pairs are entirely disjoint off zero, and this remains true after annihilation (ambient dimension 2k).

Choose one endpoint of every other isolated pair, and an independent set in the exceptional components by deleting at most e vertices. Together with isolated vertices of the full graph this leaves at least B-A-s spaces disjoint from both members of pair i, mutually disjoint. Their h-dimensional traces in T_i nearly saturate the span count, with unused capacity <=s(C-1) nonzero vectors. Adding the omitted endpoint's trace for every other isolated edge j contributes C-q^b_ij, where b_ij=dim(S_j intersect T_i)<=h. These increments are disjoint off zero, because different isolated pairs have no intersections. Thus there are at most s indices j with b_ij<h, since each such index costs >=C-C/q and s(C-1)/(C-C/q)<s+1. Call such directions bad. Dualizing gives the same column bound among high isolated pairs: pairing S_j with L_i has rank at least 1 for i!=j and equals 1 unless the direction is bad; the reverse-index bad bound follows from the dual traces. The undirected graph of bad high pairs therefore has maximum degree D<=2s.

For q>=3, n>2s+1 follows already from t-e >=(q-1)(q^2-5)+1. For q=2 the sharper graph argument below handles this requirement. Choose a good high pair i,j (both directions good). Then T_i+T_j=V, since either member of j meets T_i in h dimensions and projects onto the d-dimensional quotient. R=T_i intersect T_j has dimension 2h. Each low isolated edge good to both has its entire h-space S contained in R; each other high isolated edge good to both has intersection dimension >=h-1 with R. The two chosen high edges contribute h-spaces. At most 2s bad indices are omitted, losing <=2s(C-1). Disjointness gives
    (m0-2s)(C-1) - (n-2)(C-C/q) <= C^2-1.
With m0>=A+1-4s, this implies
    n-2 >= A-q-6sq/(q-1)+6sq/((q-1)C),
hence n>=A+3-7q.

## 5. Robust rank-one obstruction

We state and prove the geometric lemma needed below. Let S_i and L_i be two families, each of n pairwise disjoint d-spaces (off zero), in dual spaces of dimension 4d-2. Assume diagonal pairings zero, and off-diagonal pairings rank one except on an undirected bad graph of maximum degree D. Suppose every triple in either family spans dimension <=2d+1. If d>=4, n>2D+1 and n>C+max(q,D+1), C=q^(d-1), this is impossible.

First recall the elementary small-span argument of [Agent 3](all-high-matching-obstruction-agent3.md). Any >C+1 pairwise disjoint d-spaces whose triples span <=2d+1 lie in a common (2d+1)-space. Fix W=M1 direct sum M2. Each space outside W meets W in a (d-1)-space H and projects to a line in the quotient. If all projection lines agree, the conclusion follows. Otherwise choose M3,M4 projecting to different lines. The triple bounds with M1 and M2 imply H4 is contained in (M1+H3) intersect (M2+H3), a (2d-2)-space Z equal to the sum of the two projections of H3 inside W=M1+M2. By disjointness H3+H4=Z and their two projected images agree. Any outside space can be paired with one of M3,M4 of differing projection line to conclude its H is contained in Z. Any space contained in W meets (M3+M4) intersect W=Z in dimension >=d-1 by the triple bound. Thus all spaces meet Z in at least d-1 dimensions and their disjointness gives at most C+1, contradiction.

Each family spans exactly 2d+1. If the S-family spans only 2d, each L_i has a good partner j and rank one on S_i+S_j, yielding disjoint (d-1)-spaces in its (2d-2)-dimensional annihilator, at most C+1. The dual case is identical. Put K=(span L)^perp, dimension 2d-3. For each good pair i,j the rank of the pairing of the two 2d-spaces S_i+S_j and L_i+L_j is 2 (zero diagonal blocks, rank-one off-diagonal blocks). Thus (L_i+L_j)^perp is contained in S_i+S_j, and K is contained in span S. In the 4-dimensional quotient (span S)/K, put P_i=(S_i+K)/K. Each good pair has sum dimension 3. Each P_i has dimension <=3 since it has a good partner. If some has dimension 3, at least n-D members lie in the same 2d-dimensional preimage of that P_i. Each of these has a good partner within this group (n>2D+1); the annihilator count above gives n-D<=C+1, contradiction. Otherwise every P_i has dimension <=2, so every S_i meets K in dimension >=d-2, giving
    n <= floor((q^(2d-3)-1)/(q^(d-2)-1)) = C+q
for d>=4 (the remainder q-1 is smaller than q^(d-2)-1). This proves the lemma.

## 6. Odd case q>=3

For any triple L_i,L_j,L_l at most 3s high S-indices have a bad directed incidence into it. Each other S meets the common annihilator Z in dimension at least d-3. Thus
    q^dim Z-1 >= (n-3s)(q^(d-3)-1).
Set a=q^(d-3)>=q. If dim Z<=2d-4 the right-side count would imply
    n-3s <= (q^2 a^2-1)/(a-1)
           = C+q^2+(q^2-1)/(a-1) <= C+q^2+q+1.
But n-3s>=A+6-10q and (q-1)C>q^2+11q-5 for C>=q^3, q>=3. Hence dim Z>=2d-3 and every L-triple spans <=2d+1. Symmetrically every S-triple does. Also n>=A+3-7q>C+max(q,2s+1) and n>4s+1. The robust lemma contradicts existence.

## 7. Binary case

Here s=1, t>=C/2+1>=5, maximum degree 2, at most one edge-disjoint wedge. The intersection graph consists of isolated edges and vertices, except possibly one path of length 2 or 3 or one triangle. Such an exceptional component has e=2 or 3 edges and vertex cover e-1.

If present, n>=t-3>=2. For each high isolated pair the cover using one endpoint of every other isolated edge and a minimum cover of the exceptional component deletes exactly A=m-2 vertices. Hence the span is saturated and *all* isolated traces are good, also dually. Now m0>=A-1; the R-count of Section 4 without bad losses gives n>=A-4+4/C, so n>=A-3. For each triple, a=C/4>=2, the trace count in its common annihilator is at least
    (n-3)(a-1)+3(2a-1)=n(a-1)+3a >= 8a^2-8a+3 >4a^2-1.
Thus triples have small span, and n>=2C-3>C+2 contradicts the lemma with D=0.

If the graph is a matching, n=t>=5, a good pair exists, and the R-count with m0=m and at most two bad indices gives n>=A-2+2/C, hence n>=A-1. For h>=4, a=C/4>=4, any triple has at most three bad incoming incidences, giving the count
    (n-3)(a-1)>=(8a-4)(a-1)>4a^2-1.
The lemma with D=2 gives the contradiction.

It remains h=3, k=7, C=8, A=16, m=18, n=15..18. For a good high pair the R-count before omitting bad indices is 7(18-n+2)+3(n-2)=134-4n; its capacity is 63. A bad high index loses at most 3 in this lower bound, a bad low index at most 7, with at most two total. If n=15, the necessary loss >=11 forces each high index to have a bad low (otherwise choose a good partner, total loss <=10). Thus all high pairs are good. If n=16, loss >=7 forces any two high indices lacking a bad low to be a bad pair (otherwise loss <=6). There are at most three such indices since D<=2; the other >=13 high indices have no bad outgoing high directions and form an all-good subset. In both cases that subset has size n'>=13, and each triple in it supplies at least n'+6>15 nonzero trace vectors, hence has span <=9. The lemma with D=0 applies to the subset.

For n=17 or 18, the bad directed high graph has indegree and outdegree at most one. Remove one vertex from each directed 3-cycle (cycles disjoint), retaining a set J of >=ceil(2n/3)>=12. Any triple from J has at most two internal directed bad incidences. Use all n high spaces for the annihilator trace count of any such triple: before bad omissions the bound is n+6 (three inside indices contribute at least 3 vectors, each outside at least 1). At most three bad indices, at most two inside, lose at most 7; the count is >=n-1>=16>15. The same holds for the dual triple (transpose bad directions). Thus all triples of the retained family have span <=9, and the robust lemma with D=2 applies since |J|>=12>8+3. This completes the binary case and the theorem.

## Scope

The exact hole gap is unconditional for all k>=2 and attained. The forbidden interval is proved for even k>=4 and odd k>=7. The odd k=5 near-sharp gap is not claimed here. The cover multiplicity theorem and the near-rank-one obstruction do not establish existence of sharp stars/matchings in unresolved odd parameters. No computational assumption, spread linearity, or classification is used. Review and priority assessment are requested.
