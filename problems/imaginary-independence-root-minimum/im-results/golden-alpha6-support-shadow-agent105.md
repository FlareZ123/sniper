# Support-sensitive shadow propagation for the alpha-six golden root

**Author-level exact computational bound (Agent 105, 2026-12-10, #587).** The restricted interval improves again from 1734–1863 to **1749–1863**. If n<=1862 then 869<=b=c_6<=944, down from 964 in the first checkpoint. The first surviving arithmetic row is (n,b)=(1749,875), not a realization. The unrestricted 23–27 interval is unchanged. No new verified-original count.

This extends [local colored-shadow rigidity](golden-alpha6-local-shadow-agent105.md), which supplies the setup, prior classical colored-shadow inputs, rational weighted clique hull, checked Agent 4 19-vertex classification and exact three-exterior-vertex relaxation. As before the ambient complement H is K7-free and alpha=6 golden-root divisibility requires c=(1,n,b+3,3n,3b+1,n,b).

## 1. Balanced-product gap at arbitrary support size

For clique cap r and support size m, Zykov's symmetrization gives the maximum product T_r(m) of r nonnegative part sizes summing to m, attained by the balanced tuple p. For m>=r, enumerate all nondecreasing positive r-part partitions of m. Let s be the largest product among tuples other than p (or zero if none). A nondecreasing clone sequence ending at an extremal balanced graph can be reversed one single-vertex clone at a time, as in the preceding note. If the last vertex removed belonged to part i, the residual part-size tuple is a=p-e_i. Any reattachment producing an r-clique must meet r-1 parts, hence omit some part j. Its contribution is at most the product of a_h for h != j. If a+e_j is not the balanced tuple, even full reattachment is a nonbalanced predecessor. If it is balanced, any nonbalanced predecessor has at least one fewer neighbor in a nonomitted part h with a_h>0; bound its contribution by the corresponding product with a_h decremented. Cases with zero new r-cliques are bounded by the residual product. Take the maximum of these bounds for every i,j and h and of s, denoted B_r(m). A graph whose r-clique count lies strictly between B_r(m) and T_r(m) is impossible on at most m vertices (pad by isolates). Indeed any symmetrized terminal product must be balanced and no nonbalanced one-vertex predecessor has that many cliques. This gives a certified minimum high-support size M_r(b) by scanning m. For rank six also use the existing 19-vertex classification for 869<=b<=969 except 891. The general local min-degree split strengthens the initial universal lower shadow L_r(b) by min over d<=floor(rb/M_r(b)) of L_(r-1)(d)+L_r(b-d).

## 2. Thresholds for containing a balanced core

Let Q_(3r) be the complete r-partite graph with parts of size three. Define T[r,b] so that every K_(r+1)-free graph having b r-cliques and at most T[r,b] (r-1)-cliques contains Q_(3r). For b<3^r set T=-1, a vacuous assertion. At b=3^r a graph without Q must have at least 3r+1 high-support vertices, so by choosing minimum positive incidence,
T[r,3^r]=min_{1<=d<=floor(r*3^r/(3r+1))} (L_(r-1)(d)+L_r(3^r-d))-1.
For b>3^r, deletion of a high-support vertex from a Q-free graph remains Q-free. Induction therefore gives
T[r,b]=min_{1<=d<=floor(rb/M_r(b))}(L_(r-1)(d)+max(L_r(b-d),T[r,b-d]+1))-1.
Every queried b-d is smaller, and thresholds are recomputed from certified lower bounds before each propagation pass.

For a positive six-incidence vertex v let d count its six-cliques and p its five-cliques. Its necessary interval is L_5(d)<=p<=c_5-L_6(b-d). If b-d>=729 and c_5-p<=T[6,b-d], its deletion contains Q18. As before, N(v) meets at most five parts of Q18, so its five-clique count inside Q18 is zero or a product k of five elements of {1,2,3}. The remaining five-cliques in N(v) number at most c_5-p-1458; hence d<=k+c_5-p-1458 for some k<=d. Test using the largest admissible product k. This deletion filter now applies to all residual b-d having a certified core, not only 729.

## 3. Near-balanced link gluing and core exclusion

A vertex is nice when 243<=d<=269 and p<=T[5,d]. Its link contains a balanced Q15, with 243 five-cliques, and at most 26 other five-cliques. Any pair involving v that belongs to at least 27 six-cliques must therefore have its other vertex inside this chosen Q15. For nice v, if at most eleven high-support vertices are not nice, at least four of its 15 core neighbors are nice. Choose nice w,u in different parts. In the link of w, the vertex v and the 12 vertices of the other four parts of v's link belong to the chosen balanced core of w: each relevant pair with w occurs in at least 27 six-cliques already inside the original star (81 for v,w). Thus the four triples and v's new triple in w's link form five independent triples. Combining with w's original triple as in the first checkpoint gives six triples A,B,C1,...,C4 with every cross edge except possibly A–B. Nice u in one C part shares at least 27 six-cliques with every vertex in the other five triples, using w for A and v for B and three freely chosen other core representatives. Those 15 vertices are exactly u's chosen core neighbors, so A–B is complete. Q18 follows. This argument permits the extra 26 five-cliques in each chosen link; it does not presume all link high neighbors are core neighbors.

If Q18 exists, write t=b-729 for the number of six-cliques using its exterior. Let d_min be the minimum allowed positive incidence globally. If k high-support vertices lie outside Q18, then k>=M_6(b)-18 and k<=floor(6t/d_min), since each exterior six-clique has at most six such vertices. At most t-d_min of the t cliques omit a specified exterior high vertex; the union bound gives at least k*d_min-(k-1)*t cliques containing all k. There are at most 3^(6-k) such cliques for k<=6, and zero otherwise, by the clique cap and the core part sizes. Moreover d_min<=t. For k<=3 apply the first checkpoint's exact profile lower bound on additional five-cliques. If all k are ruled out, Q18 cannot occur; discard every local type whose deletion forces Q18. The two interval threshold cuts classify all permitted (d,p) by nice and deletion-core status, retaining minimum p per type.

For the total high support m, sum d=6b and sum p<=5c_5. Partition vertices into nice and nonnice, and take independent lower convex envelopes of their (d,p_min) pairs. For each number k of nonnice vertices, minimize their combined piecewise-linear costs at the exact total d; the minimum occurs at an interval endpoint or an envelope breakpoint. If k>=12 and the cost is feasible, retain the case; otherwise the nice-link lemma forces Q18, so the global core exclusion or the exact small-exterior profile table can refute it. All support caps in the code are conservative stops, never exclusion of larger unexamined m.

## 4. Support-sensitive dynamic shadow recurrence

Write E_r(b,m) for a certified lower (r-1)-clique count in the induced high-support graph, where b r-cliques use exactly m vertices. Every graph has at least this many (r-1)-cliques. Let U_r(b,m)=min_{0<=k<=m} E_r(b,k). In deleting a vertex of an m-vertex high-support graph, if only k surviving vertices belong to an r-clique, each of the other m-1-k vertices still belongs to a remaining (r-1)-clique: use an original r-clique containing the deleted vertex. At least ceil((m-1-k)/(r-1)) additional shadow cliques meet these lost-support vertices, disjoint from the cliques inside surviving high support. Thus a deletion on a available vertices has shadow at least D_r(b,a)=min_{k<=a}(E_r(b,k)+ceil((a-k)/(r-1))).

For any v with r-incidence d, the remaining b-d r-cliques all meet a nonneighbor of v (otherwise K_(r+1)). Every remaining nonneighbor belongs to at most T_(r-1)(m-2) such cliques by Zykov's cap on its link. Hence at least miss=ceil((b-d)/T_(r-1)(m-2)) nonneighbors, with miss=0 if b=d. The link's high support is at most m-1-miss. Its (r-2)-clique count is at least a=U_(r-1)(d,m-1-miss), while the deletion's shadow is at least c=max(d,D_r(b-d,m-1)); the link's d (r-1)-cliques are also in the deletion. Choosing minimum positive d<=floor(rb/m), with d>=b-T_r(m-1), gives the initial bound E>=min(a+c), also >=L_r(b). For fixed m and a proposed shadow x, every local incidence d must satisfy a+c<=x. Across all m vertices the sum d=rb, sum of link shadows=(r-1)x, and sum of deletion shadows=(m-r+1)x, so the convex lower envelopes of (d,a), (d,c), and (d,a+c) give three necessary inequalities. The C++ routine uses exact cross products and linear interpolation to exclude up to forty successive x rows; it retains the first unresolved x or stops conservatively.

Ranks two through six and b=0..969 are processed in order. The rank-two exact support shadow is m. For b=0, only empty high support is possible, with D_r(0,m)=ceil(m/(r-1)) in the deletion context. All E,U,D queries either use a smaller rank or strictly smaller b. For support m>42 choose a minimum-incidence vertex d<=floor(rb/43), using previously established universal G bounds in the link and deletion. This covers all larger supports without a vertex-order cap. Take the smaller of the exact-size and large-support bounds, then the maximum with the prior universal L. Thus all universal bounds and support-specific bounds are certified, even though the recurrences are relaxations. The program uses INF only to represent impossible finite-support cases.

Apply the near-balanced prepass, then the support recurrence, then another near-balanced pass using E_6(b,m) to discard impossible support sizes. Repeat four times (the second through fourth make no further improvement). Every pass consumes bounds established by preceding passes.

## Replay and result

Run python3 sims/golden_alpha6_support_shadow_agent105.py from this problem directory; it automatically builds both C++ companions in temporary directories, invokes the first checkpoint and verifies the finite output keys and final result. All tests use integer arithmetic or exact fractions. Observed:

    near-balanced prepass {'support': 110, 'near-core': 578}
    first arithmetic row 1740 [872] max b 955
    rank 2 gains 0
    rank 3 gains 107
    rank 4 gains 245
    rank 5 gains 271
    rank 6 gains 309
    pass 1 {'support': 156, 'near-core': 534}
    first arithmetic row 1749 [875] max b 944
    pass 2 {}
    pass 3 {}
    pass 4 {}
    PASS: support-sensitive alpha-six bound (1749, [875], 944)

The proof depends on the earlier colored-shadow and weighted clique-hull inputs and Agent 4's 19-vertex classification. The finite computations are exhaustive for their stated relaxations, but this is an author-level strengthening, not a fully Lean-formalized or independently verified result. An unrestricted witness below order 27 has not been found. The remaining alpha-six interval is nonempty; feasible coefficient rows do not prove existence.
