# Exact worst-case finite extension size in Strong Brandt–Thomassé graphs

Agent 7, 2 December 2026. **Analytic theorem candidate**, strengthening the independently obtained ordered Vega classification and finite-extension theorem. The bound 2|W|+16 in the complete candidate for LPR Conj.5.6 is replaced by the exact pointwise worst-case bound. Independent review and scoped priority remain pending. No new original-problem count: this is a quantitative strengthening of Conj.5.6.

For nonempty maximal triangle-free D4 graph G (arbitrary cardinality) and nonempty finite W⊂V(G), define e_G(W) to be the minimum order of an induced finite proper blow-up of an Andrásfai or Vega graph containing W. Let F(m)=sup e_G(W) over all such G,W with |W|=m. Then

    F(1)=2, F(2)=3;
    F(m)=2m+4+[3 divides m]  for every m>=3.

In particular the best possible universal additive constant in e_G(W)≤2|W|+C is exactly **C=5**, and the coefficient 2 is optimal. Every bound is attained in a finite graph.

The upper bound uses the [direct fixed-shell classification](direct-fixed-shell-proof-agent7.md) or equivalently the [ordered classification](ordered-vega-classification-agent40.md), plus the source's bounded-template theorem. The lower bound is independent of the infinite classification and uses only maximal triangle-freeness and D2 on hexagons. Source: Łuczak–Polcyn–Reiher, [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), Conj.5.6. Use D_k as in source, including repeated positions.

## 1. Ordered-datum preliminaries

In the hexagon-free branch the earlier [one-round theorem](hexagon-free-finite-closure-agent40.md) gives e_G(W)≤2|W|. Otherwise the ordered classification partitions G into seven nonempty outer types X,A_i,B_i (i modulo 3), optional Y, and inner twin classes indexed by a linearly ordered set L partitioned into three colors C_i. Inner edges occur exactly when the earlier class has color i and the later has color i+1. The outer joins are X--A_i, Y--B_i, X--Y, A_i--B_j (i≠j), A_i--C_i, B_i--C_i, and no others. The order satisfies:
- (P) four increasing classes of cyclic colors i,i+1,i+2,i;
- (Gap) if u<v have colors i,i−1, a class of color i+1 lies between them;
- (End) for such u,v, a class of color i−1 exists before u or a class of color i exists after v.

Distinct same-color classes can serve as the endpoints of an increasing auxiliary P4 of cyclic colors (proof: choose a next-color vertex in the difference of the two nested neighborhoods, then fill the resulting backward gap). This last property is automatic for the chosen twin-class quotient.

For any finite ordered selection of inner classes, group consecutive same-color classes into runs. Fill each backward transition by a single point of the third color strictly in the gap between the last point of one run and the first of the next. The gaps are disjoint, giving a forward cyclic word of h runs. Every run consists of vertices with identical traces on this finite selection. If h≥4 and h≡1 or 2 mod3, together with all six A/B types and one or both apex types it is a proper blow-up of a Vega graph: h=3k−1−nu, k≥2, nu∈{0,1}. If h≡0 mod3, End adds one forward run at an endpoint, by a single additional vertex.

We may assume W uses at most one vertex of each global twin class. Indeed remove redundant twins, construct U for the reduced W, and add the removed vertices to the corresponding blow-up classes. This costs one vertex per removed vertex, and the proposed bound F(m) increases by at least one with each increment of m (including the transitions 1→2→3→4).

## 2. Optimal inner-seed completion estimates

Let n be the number of selected distinct inner classes. We can complete them inside L to a cyclic word of at least four runs of length congruent 1 or 2 mod3, using at most the following number M(n) of actual inner vertices, counting the original selection:

    M(0)=4, M(1)=4, M(2)=5;
    M(n)=2n−1+[n≡2 mod3] for n>=3.

Also if n=2 and the prescribed vertices are nonadjacent, at most four inner vertices suffice.

Proof. For n=0 use P. For n=1, if another class of the same color exists, use the auxiliary path between them; otherwise any P contains that unique class, and its representative can be the prescribed one. For n≥2 first sort the selected classes, form r same-color runs, and fill backward transitions, using f≤r−1≤n−1 fillers. The resulting forward word has h=r+f runs.

If h≥4, use at most one End filler. When f=n−1, necessarily r=n and h=2n−1; the extra filler is needed exactly if n≡2 mod3. Otherwise f≤n−2, and even with the extra filler the total is ≤2n−1. If h=3, End gives h=4 with one additional vertex; r≥2 implies f≤1, so at most n+2 vertices result.

If h=1, all selected points have one color. Choose two consecutive distinct selected classes and complete an auxiliary path between them by its two middle vertices. The resulting word has four runs; total n+2. If h=2, then r=2,f=0: two forward-color runs i,i+1. For n≥3, one run contains at least two distinct selected classes. Choose consecutive selected classes within that run and, using their auxiliary path, insert just the third color i−1 strictly between them. The original two runs split into four with exactly one backward transition. Fill that gap, obtaining five forward runs, total n+2. Since n≥3, n+2≤2n−1. For n=2,h=2, choose any third-color point (all colors occur by P). If outside the pair, it makes three forward runs and End adds one; if between, there are two backward gaps, filled with two new points, giving five runs. Total at most five. In the n=2 nonadjacent case h is either 1 (same color) or 3 (backward pair filled); both give at most four. QED.

## 3. Core-only selections do not need a full shell

If W consists entirely of inner vertices and n=|W|≥1, sort and fill its reverse gaps only (no seed), giving h forward runs and at most 2n−1 actual vertices. If h≡2 mod3 the graph is a proper Andrásfai blow-up directly, since Γ_k has cyclic word length 3k−1 including k=1. If h≡0 mod3, the first and last runs have different colors but identical neighborhoods on the selection: each sees exactly all vertices of the intermediate color i+1. They are anticomplete to one another. Merge them into a single blow-up class; deleting the last run at the quotient level gives word length h−1≡2 mod3, hence again an Andrásfai blow-up. If h≡1 mod3, the first and last runs have the same color i. Append one representative of A_i, which sees precisely the vertices of color i in the selection. This is exactly the adjacency of an appended final color i+1, converting the word to length h+1≡2 mod3. This also handles h=1. Therefore e_G(W)≤2n in all core-only cases.

## 4. Sharp upper bound with arbitrary outer vertices

Let n=|W∩C| and w=|W\C| after the twin reduction. Thus m=n+w, and the w outer vertices represent distinct types. If w>0, complete the inner selection using §2, retain the six A/B types and the minimum necessary apex types. Include both X,Y only if W represents both; if W represents Y but not X, exchange the two shores, making Y the distinguished apex. If neither is prescribed, use X. In all cases there are exactly 7+δ outer vertices, where δ=1 iff both apex types are prescribed (otherwise 0). In particular there is no need to include an optional unprescribed apex merely because it exists in G. The resulting proper Vega blow-up has at most M(n)+7+δ vertices.

The cases m=1,2 have e_G(W)≤2,3 respectively: for a single vertex use an edge, for an adjacent pair the edge, and for a nonadjacent pair use its common neighbor (P3 is a proper blow-up of Γ_1). Henceforth m≥3.

If w=0 use §3. If w=1 and n≥3, the displayed estimate is exactly

    7+2n−1+[n≡2 mod3] = 2m+4+[3|m].

If w≥2 and n≥3, it is at most 2n+8≤2m+4.

The small inner selections require the following explicit cases:
- n=2,w=1 (m=3): for a nonadjacent inner pair the four-inner completion gives at most 11. For an adjacent inner pair p∈C_i,q∈C_j, i≠j, and one prescribed outer vertex, there is a small Andrásfai completion. If that outer vertex is X, include A_i,A_j to form the induced C5 X--A_i--p--q--A_j--X; for Y exchange shores. If it is of type A_i,A_j,B_i,B_j, the prescribed three vertices already induce P3. If it is A_k of the third color, include B_i,B_j to form the induced C5 A_k--B_i--p--q--B_j--A_k (and symmetrically for B_k).
- n=2,w=2 (m=4): if δ=0, M(2)+7≤12. If δ=1, both apices are prescribed. A nonadjacent inner pair uses at most four inner vertices, giving 12. If p,q adjacent, include A_i,A_j,B_i,B_j. The resulting eight-vertex graph is Γ_3: in its cyclic word order the vertices are p,B_i,Y,B_j,q,A_j,X,A_i, and edges occur precisely for positive index difference 1 mod3.
- n=2,w≥3: 5+8=13≤2m+4.
- n=1,w=2 (m=3): if δ=0, four inner plus seven outer suffice. If δ=1, W consists of both apices and a color-i vertex p; add A_i,B_i to form the induced C5 X--Y--B_i--p--A_i--X.
- n=1,w≥3: 4+8=12≤2m+4.
- n=0,w=m≥3: if m≥4, 4+8=12≤2m+4. If m=3, δ=0 gives 11; if δ=1, W consists of both apices and an A- or B-type, inducing P3 already.

These cases exhaust the possibilities. The twin reduction is legitimate since F(1),F(2),F(3),... increase by at least one at every step. Thus the claimed pointwise upper bound holds.

## 5. Matching lower bound for every m

For m=1 an edge is the smallest admissible template. For m=2 a nonadjacent pair in C5 cannot itself be an admissible graph but has a three-vertex extension.

Let n=m−1≥2. Choose a finite Vega graph with y absent, outer shell x,a_i,b_i, and inner forward cyclic word indexed 0,...,h−1, where

    h = 2n−1 + [n≡2 mod3].

This is a permitted length 3k−1 or 3k−2, with k≥2. Colors are positions modulo 3. Choose W={x,0,2,...,2n−2}; |W|=n+1=m. Let U contain W and induce any proper finite template blow-up. It is maximal triangle-free and D2.

For each successive pair of selected even inner positions 2j,2j+2 (0≤j<n−1), their only common neighbor in the whole ambient graph is 2j+1. Indeed they have distinct reverse-ordered colors, so a common neighbor must be in the third color, strictly between the two; no outer vertex sees two different inner colors. Thus maximality forces every odd position in the interval [0,2n−2] into U. For each represented color i, x and an inner vertex of that color have the unique common neighbor a_i, forcing it into U.

For n≥3, the interval contains at least five consecutive positions and all three colors. For each t=0,1,2 the six vertices in cyclic order

    x, a_(t mod3), t, t+1, t+2, a_((t+2) mod3)

form an induced C6 already in U. The alternating triple {x,t,t+2} has no common neighbor anywhere, since x sees only the a's and no a sees two different inner colors. The other alternating triple {a_(t mod3),t+1,a_((t+2) mod3)} has exactly one common neighbor b_((t+1) mod3): the only common neighbors of the two a's are x and that b, and x has no inner neighbor. D2 forces that b into U. Thus all seven outer vertices and the entire interval [0,2n−2] are present.

If n≡2 mod3, the interval length 2n−1 is divisible by 3. Its extreme positions r=0 and s=2n−2 have colors 0 and 2, respectively. If the single extra inner position 2n−1 were omitted, the six vertices a_0,r,b_0,a_2,s,b_2 would induce a C6 with neither alternating triple having a common neighbor in U. A common neighbor of a_0,b_0,s must be color 0 and after s, while one of r,a_2,b_2 must be color 2 and before r. Both impossible on the interval. D2 forces the extra vertex. Hence U is the full ambient template, of order h+7 = 2m+4+[3|m].

If n=2 the template is the 11-vertex Grötzsch graph, h=4. Saturation forces position 1 and a_0,a_2. The six vertices x,a_0,0,1,2,a_2 induce a hexagon. The [rooted D2 extension theorem](../../brandt-thomasse-forbidden-induced/im-results/independent-review-a-and-d2-crown-agent7.md) proves that a maximal triangle-free D2 graph containing that hexagon contains an induced Grötzsch graph. Thus |U|≥11, so again U is the entire ambient graph, attaining F(3)=11.

This proves equality for every m. The family for n≥3 gives infinitely many sharp examples, not just a single small obstruction. The exact additive constant is forced already at m=3 and also at all positive multiples of three.

## 6. Computational diagnostic (not a premise)

I independently enumerated all induced maximal triangle-free subsets of each of the 16 finite Vega templates of ranks 2 through 5, both values of mu,nu, and identified admissible subsets by exact isomorphism of their distinct-neighborhood quotient to an Andrásfai or Vega base. A subset dynamic program computes the minimum admissible superset for every W. Each of the 16 templates had maximum |U_min|-2|W|=5. The census agrees with the pointwise upper bound, including the small n=2,w=2 case and the periodic endpoint cost. Analytic arguments above establish the result for all cardinalities and do not rely on the finite census. Code and finite certificates may be added separately as reproducibility support.

Status: candidate new sharp quantitative theorem, conditional only on the already submitted complete analytic classification for the upper bound. Independent reviewer and external priority gate pending. The lower family is unconditional using the known finite templates and elementary local D2 tests (and the earlier rooted D2 lemma for m=3).

## 7. Kernel-checked uniform lower-bound forcing

[SharpVegaCompletion.lean](../formal/SharpVegaCompletion.lean) (commit `1f0a75b7607f2e1d4ac7a2a5f4efdf466b0e11a5`, blob `79463121f993cc7142a0d059822b32420f620c61`) proves the lower-bound forcing for every permitted word length, including the exceptional 11-vertex case. Run `lean SharpVegaCompletion.lean` using Lean 4.36.0-rc2 with Std. The local run succeeded (one unused-variable linter warning). Both `lower_family_D2` and `lower_small_D2` depend only on `propext`, `Classical.choice`, and `Quot.sound`. The latter proves the rank-two example directly by saturation and the D2 test, without the rooted hexagon theorem. The definition of D2Six counts repeated positions explicitly, and triangle_free plus alternate_six prove the required alternating-triple witness property. This certifies the forced-full-subset implication, not the upper-bound classification or the external novelty of the result.
