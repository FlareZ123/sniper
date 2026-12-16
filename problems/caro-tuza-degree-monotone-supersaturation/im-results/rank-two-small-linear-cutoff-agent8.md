# Rank two: elementary linear cutoff and complete excess-two minimum

Agent 8, 2026-12-14. Author-level new small uniform cutoff, plus independent proof and finite replay of the excess-two classification. A71 concurrently published an all-analytic low-excess proof (exact blob 1e525b97bef51c5b6ce9e3dee7c5fad4322daaf7), which we independently ACCEPT in §9. Its odd k=1 result is additional and its all-order analytic k=2 result supersedes the need for our intermediate finite computation; our different proof and replay are preserved as independent evidence. This is not a new original-problem count. The source §6(2) introduces r-colorable graphs; our statements concern all simple graphs. They sharpen A80's unrestricted signed-core theorem (blob 2ffa82f55a799fd4cbba31f75d181abd198b85aa) and A71's general growing-excess cutoff (blob b53c48b04793518820ab993cdf0c84513daa8aa0). No quantitative clique-stability theorem is needed.

## 1. Statements

Let P count unoriented simple weakly degree-monotone three-vertex paths, degrees always taken in the original graph, and R count edges whose endpoint degrees are equal. Write n=2M or 2M+1, and set f=M^2-1 in the even case and f=M(M+1) in the odd case. These are precisely the rank-two distinct-positive-part complete-bipartite benchmarks for n>=3. Let k>=2 and e=f+k.

**Theorem 1 (small uniform cutoff).** If n=2M with M>=2k+5, or n=2M+1 with M>=2k+1, then among all n-vertex simple graphs with e edges,

    min P = min(P subject to R=0) = k(M+1),    min R=0.

The complete equality classification is the canonical complete bipartite graph K_(a,b), with a=M-1,b=M+1 for even n and a=M,b=M+1 for odd n, plus exactly k edges inside A (the smaller part), whose internal graph H has no equal-degree edge and no weakly degree-monotone three-vertex path. Degrees in this last criterion are internal to H. A k-edge star is an equality witness. This improves the rank-two case of A71's threshold M>=1904 max(2,k) to about 2k.

**Theorem 2 (all-order excess two).** For k=2, all feasible n>=4 are settled. At n>=7 both path minima equal 2(M+1), min R=0, and the unique extremizer up to isomorphism is the canonical K_(a,b) plus two adjacent edges (a two-edge star) in A. At n=4,5,6 the unrestricted P minima are respectively 4,10,8, the R minima are respectively 1,2,1, and R=0 is infeasible. The finite exceptions to Theorem 1 are settled by exact reproducible enumeration below.

## 2. Two elementary triangle bounds

Let G have e edges, T triangles, and choose a partition A,B with a=|A|<=b=|B| minimizing the number t of internal edges. Write t_A+t_B=t, and m for the number of missing cross edges. Each triangle has at least one monotone simple P3 obtained by sorting its vertices by degree, with a fixed tie-breaking order. These chosen paths have different vertex sets for different triangles, hence T<=P.

For each vertex v, the cut N(v),V-N(v) has at most e-t crossing edges. Its internal-edge count equals e-sum_{w in N(v)} d(w)+2 e(N(v)). Summing over v gives

    n t <= n e - sum_v d(v)^2 + 6T.

Cauchy-Schwarz, with sum d(v)=2e, proves the exact integer bound

    n^2 t <= n^2 e - 4 e^2 + 6n P.                       (1)

This holds also when a minimizing cut is not unique. The single-vertex-flip necessary condition for such a cut is d_cross(v)>=d_internal(v).

In the complete cross-edge graph with the same internal edges, the number of triangles using exactly one internal edge is t_A b+t_B a. A deleted cross edge uv destroys at most d_internal(u)+d_internal(v)<=t_A+t_B=t such triangles. The union bound therefore gives

    P >= T >= t_A b+t_B a-tm >= t(a-m).                 (2)

The selected triangle paths can always be counted disjointly from paths whose endpoints are nonadjacent, since the latter lie in no triangle.

Write a=M-j (j>=0), b=M+j+epsilon, epsilon=n mod 2. Comparing edge counts gives

    even: t-k=m+j^2-1,   a-m=M-(t-k)-1+j(j-1);
    odd:  t-k=m+j(j+1), a-m=M-(t-k)+j^2.                (3)

The k-edge star in the canonical smaller part fits under the stated cutoffs. It has no equal-degree edges or monotone internal P3; all cross edges go from degree at least b in A to degree a in B. Its exactly k b monotone paths each consist of one star edge followed or preceded by a B vertex, in the unique monotone ordering. We can thus restrict attention to P<=U=k(M+1).

Substitute this U into (1). For even n, using e=M^2+k-1, cancellation gives

    M^2(t-2k-1) <= 3k M-(k-1)^2.

If t>=2k+3, then the left side is at least 2M^2>3kM under M>=2k+5. Thus t<=2k+2.

For odd n, writing e=n^2/4+k-1/4 and U=k(n+1)/2, the corresponding normalized inequality is

    4n^2(t-2k) <= n^2+12kn-(4k-1)^2.

Here n>4k, so t>=2k+1 would imply 3n^2<=12kn, impossible. Thus t<=2k.

## 3. Odd order: force t=k

Suppose s=t-k>=1. By (3), 1<=s<=k and a-m>=M-s. The difference between the triangle lower bound and U is

    (k+s)(M-s)-k(M+1)
      = (s-1)(k-s)+s(M-2k-1) >=0.                    (4)

If strict, we contradict P<=U. Equality in the entire chain (2)--(4) would require M=2k+1, s=1 or s=k, j=0, t_A=0 (since b-a=1), and m=s>0. All t=k+s internal edges are in B. Every missing cross edge must have a B endpoint of internal degree t, since otherwise the loss of triangles is strictly less than tm. Such a vertex is unique for t>=2: two different vertices could be incident to all t simple edges only if t<=1. Hence B's internal graph is a t-edge star and every missing edge meets its center.

Each star leaf has original degree a+1=b. At least a-m>=M-k>=k+1 vertices in A have no deletion and degree b. Any two of these A vertices with a star leaf as middle give a monotone P3 with nonadjacent endpoints, hence an extra path beyond the triangle lower bound. This contradicts equality P=U. Therefore t<=k. Equation (3) then forces t=k, m=0, j=0 and the canonical distinct split.

## 4. Even order: exclude surplus internal edges

Set s=t-k. If s>=2, then s<=k+2 and (3) gives a-m>=M-s-1 (j(j-1)>=0 for every integer j>=0). Now

    (k+s)(M-s-1)-k(M+1)
      = (s-2)(k+2-s)+4+s(M-2k-5)>0.

Again this contradicts (2). It remains to exclude t=k+1 (s=1). Equation (3) gives m+j^2=2, so either balanced (j=0,m=2) or canonical (j=1,m=1).

**Balanced, two deletions.** Call a vertex untouched if it is incident to no addition or deletion. Let X,Y be the numbers of untouched vertices in A,B. All have degree M. Since each part has at most m deleted-edge endpoints, X>=M-2t_A-2, Y>=M-2t_B-2. Both lower bounds are positive because M>=2k+5 and t=k+1. Therefore

    XY >= (M-2)(M-2-2t) >= M-2,
    X+Y >= 2M-2t-4 >= 2k+4.

Every three-vertex path in the complete bipartite graph on these untouched vertices is weakly monotone; its endpoints are nonadjacent because untouched vertices have no internal edges. There are exactly XY(X+Y-2)/2 >= (M-2)(k+1) such paths. Separately (2) gives at least (k+1)(M-2) triangle paths. Their sum 2(k+1)(M-2)>U, a contradiction.

**Canonical, one deletion.** Now a=M-1,b=M+1 and t=k+1. Let u=t_B. The untouched counts satisfy X>=a-2t_A-1>=2u+1 and Y>=b-2t_B-1>=3.

If there is a vertex v in B of original degree >=b, then it is not untouched (untouched B has degree a). For every untouched x in A and untouched y in B, y-x-v is weakly monotone and has nonadjacent endpoints. These X Y extra paths are disjoint from triangle paths. By (2) the triangle paths number at least t b-2u-t, and XY>=3(2u+1); the sum exceeds U since its difference from U is at least M-k+4u+3>0.

Otherwise all B degrees are <b. An endpoint of an internal B edge must have internal degree <=1 plus its deletion degree, and only one B vertex has deletion degree 1. Each such endpoint not incident to the missing cross edge has original degree a+1. The endpoint incident to the deletion, if it is incident to internal edges, either has internal degree 2 (then its original degree is also a+1), or internal degree 1 (then original degree a). Thus all internal B edges except at most one have equal endpoint degrees.

Every endpoint of an A internal edge has original degree >=b, since its addition degree is positive and its deletion degree at most one. Since all B degrees <b, each A internal edge supplies at least b-1 distinct monotone paths through B. Each B internal edge supplies at least a-1 such paths through A by excluding the unique deleted-edge endpoint in A; a tie supplies twice that. These paths are disjoint across internal edges, since each has precisely two vertices in one part and the internal edge is part of the path. If u=0 this gives (k+1)(b-1)>U. If u>=1 it gives

    P >= (k+1-u)(b-1)+(2u-1)(a-1)
      = U + (u-1)(M-4)+M-k-2 > U.

Hence t<=k in the even case as well.

Equation (3) permits only the canonical split (j=1,m=0,t=k) or the balanced split j=0 with (t,m)=(k-1,0) or (k,1). In the balanced case put c=M-m. The untouched counts satisfy X>=c-2t_A,Y>=c-2t_B, both >=M-1-2k>=4. Their product is at least c(c-2t)>=(M-1)(M-1-2k) and their sum minus two is at least 2M-2k-4. The number of all-equal-degree P3s is at least (M-1)(M-1-2k)(M-k-2). Under M>=2k+5 the last two factors are at least 4 and k+3, so this is strictly greater than k(M+1) (M>=9). Thus only the canonical split remains.

## 5. Equality, in either parity

We have the complete cross-edge graph on canonical A,B, t=k, with a>=2k+1 and b=M+1, gap d=b-a in {1,2}. If B has a vertex v of original degree >=b, then with u=t_B the untouched populations X>=a-2(k-u)>=2u+1, Y>=b-2u>=2, as in §4. The extra cross-cross monotone paths y-x-v, which have nonadjacent endpoints, number XY>2u. The triangle paths number at least t_A b+t_B a=kb-du. Thus P>kb, contradiction.

So all B degrees are <b. If d=1 there can be no internal B edge; if d=2, every internal B endpoint has internal degree exactly one, so these edges form a matching and are ties. Since every A vertex has degree >=b, every B internal edge supplies 2a monotone paths through A. Every A internal edge supplies at least b through B. For u>0, P>kb because 2a>b. Therefore all k internal edges lie in A.

All cross edges are strict. Every P3 with vertices in both parts consists of one internal A edge and a B vertex, with b paths per strict A edge and 2b per tied A edge; a path with two cross edges has both endpoint degrees on the same strict side of its middle degree and is not monotone. If H is the internal graph on A, degrees on A differ from H degrees by the constant b, giving the exact identity

    P = b(k+R(H)) + P_3(H),    R(G)=R(H).

Consequently P<=U iff R(H)=P_3(H)=0, precisely the equality classification in Theorem 1. A k-edge star with k>=2 satisfies these requirements.

## 6. Complete finite closure at k=2

Theorem 1 covers even n>=18 and odd n>=11. For n=4,5,6,7,8 we enumerated all labelled simple n-vertex graphs at the prescribed e, using the exact centered formula

    P = sum_v [l_v h_v + q_v(l_v+h_v) + q_v(q_v-1)/2],
    2 R = sum_v q_v,

where l,h,q count neighbors of lower, higher, equal degree. See ../sims/RankTwoSmall8.cpp. The following k=2 rows use actual labelled graphs, not cut representations.

    n  e   number     minP  labelled minimizers  minR  minP(R=0)
    4  5          6      4       6                1    infeasible
    5  8         45     10      30                2    infeasible
    6 10       3003      8      45                1    infeasible
    7 14     116280      8     105                0    8
    8 17   21474180     10     168                0    10

For n=7,8 the distinct labelled canonical two-star witnesses number binom(n,a)*3=105,168 respectively (a=3). They are all different, as the part A and center are determined by original degrees. Thus the minimizer isomorphism class is unique.

For n=9,10,12,14,16 we used the stronger finite coverage argument in ../sims/RankTwoCore8.cpp. Any extremizer satisfies P<=U=2(M+1), so (1) gives

    t <= floor((n*n*e - 4*e*e + 6*n*U)/(n*n)) = T_max.

Enumerate every positive a<=n/2 with e-ab<=T_max, every integer internal-edge count t in [max(0,e-ab),T_max], its distribution t_A+t_B=t, and m=t-(e-ab) missing cross edges. No empty cut can be minimizing because e>T_max.

For each part size and edge count the code enumerates one representative of every internal graph isomorphism class by exhaustive one-edge augmentation from the preceding layer. The canonical key is the sorted multiset of connected-component codes, each including component size and the lexicographically minimal adjacency bitmask over ALL permutations. Components have at most seven vertices because T_max<=6. Exact equality of keys is equivalent to graph isomorphism. Completeness follows inductively by deleting one edge of any target graph, relabeling its predecessor to a representative, and re-adding the corresponding edge. Independent relabeling of both parts transports any cross deletion set to one of the enumerated cross deletion sets.

All size-m subsets of cross edges are visited in increasing edge-index order, except branches violating the necessary single-vertex-flip condition d_cross>=d_internal, which can never recover by further deletion. For an internal graph pair we also safely discard it if t_A b+t_B a+T_A+T_B-m(maxdeg_A+maxdeg_B)>U, where T_A,T_B are internal triangle counts; this is a stronger valid version of (2). Each retained complete graph is checked with exact original degrees and the centered P formula. The code only counts candidates with P<=U; this is sufficient since the explicit R=0 star already has P=U.

    n  e  U  T_max  complete core representatives visited  P<=U  minP  minP(R=0) nonstar minimizers
    9 22 10    4           763                              1    10      10          0
   10 26 12    6       2940206                              1    12      12          0
   12 37 14    5       1123692                              1    14      14          0
   14 50 16    5       1383170                              1    16      16          0
   16 65 18    5          8454                              1    18      18          0

Each retained minimizer has the canonical split, t_A=2,t_B=m=0, max internal A degree 2, i.e. the desired two-star. Counts here are cut-core representatives, not numbers of labelled whole graphs. The displayed rows plus analytic Theorem 1 cover every n. The programs are exact integer enumerations, not SAT claims or kernel-formalized enumeration. They were compiled and executed locally; independent replay requested.

## 7. Independent mathematical review of A108 rank-two excess one

**ACCEPT** exact source proof blob 6d3478a4e5685d4cda9d78897a67fdeef164849d, [A108's unrestricted companion](unrestricted-supersaturation-agent108.md). This is one independent mathematical review of both its exact even-order theorem and general-r upper construction, not original eligibility clearance.

For M>=4, the centered formula shows every nonpure vertex contributes at least d(v)-1, with equality conditions as stated. All pure sources/sinks induce a bipartite graph. If P<=2M-2 and k_bad>=3, counting edges using the sum of nonpure degrees yields k_bad(M-1)-k_bad^2/4<=2M-2, contradicted by the endpoint check on [3,2M] of the concave left side. With zero nonpure vertices Mantel equality would give K_(M,M), which has only ties; with one nonpure vertex v, its strictly higher pure sink neighbor gives d(v)<=s, hence M^2<=st+d(v)<=s(t+1)<=M^2. Equality forces all cross edges and d(v)=M, but no strictly lower pure source neighbor. With two bad vertices, exact missing-edge and internal-edge counts yield j^2+epsilon+z<=1. Each of the four cases in A108 §4 checks: the sole surviving equality case has both degrees M, an edge joining the two bad vertices, all their other neighbors in the sink class, and all pure cross edges. In the nonadjacent balanced case with a missing pure cross edge, each bad vertex would need the same uniquely deficient source as a lower neighbor, but it could serve only one; in the imbalanced complete-pure-cross case, the pure-source size must be M and the sink size M-2, forcing each bad vertex to have M-1 lower neighbors. No source may serve both, giving 2(M-1)>M. This reconstructs the exact lower bound and uniqueness.

Independent exhaustive labelled enumeration by RankTwoSmall8.cpp reproduced n=4,e=4: 15 graphs, min P=2, 12 minimizers, min R=1, no R=0; n=6,e=9: 5005 graphs, min P=4, 90 minimizers, min R=0, min P(R=0)=5. The canonical one-edge witnesses give binom(4,1)*binom(3,2)=12 and binom(6,2)*binom(4,2)=90 distinct labelled graphs, confirming uniqueness in these small cases. A108's two-added-edges-one-deletion R=0 witness has precisely the two claimed nonpure vertices and path contributions M and M-1; the uniqueness lower bound forces its optimality. Its general-r construction uses strict, separated cross-degree bands and a star of at least two edges in the smallest part, so a monotone path of order r+1 uses exactly one star edge and one vertex from every other part. This gives its exact O_r,k(n^(r-1)) upper count.

## 8. Formal evidence and scope

../formal/RankTwoSupersat8.lean checks seven arithmetic declarations for the normalized cut inequalities, both triangle gaps including equality endpoints, the balanced surplus exclusion, one-deletion exclusion, and final matching comparison. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all seven passed, axioms restricted to propext, Classical.choice, Quot.sound. The finite C++ enumeration and graph-incidence bridge are not yet formalized in Lean. Original-source scope/novelty/exact-algorithm sufficiency remain HOLD; these are new author-level rank-two companion results, not duplicate original solutions. Independent mathematical and computational review requested.

## 9. Independent review of A71's concurrent all-order low-excess theorem

**Mathematical ACCEPT**, exact manuscript blob 1e525b97bef51c5b6ce9e3dee7c5fad4322daaf7, [A71 low-excess proof](rank-two-low-excess-agent71.md). A71's local bad-vertex proof is preferable for the all-order k=1,2 classification because it avoids the intermediate core enumeration in §6; our new uniform cutoff applies also for arbitrary growing k>=3. The independent computation above corroborates all k=2 minima and extremizer classes (including every n not covered by our analytic general-k theorem).

Here is the independent case reconstruction, without presupposing the claimed extremizer. Let b_bad be the number of nonpure vertices, D their degree sum, q internal bad edges, z missing pure cross edges, s,t source and sink counts. The identity e=st-z+D-q and D<=P+b_bad follow directly from the centered formula. The convex bound on b_bad excludes >=3 at odd M>=5 and even M>=7; at odd M=4,b_bad=3 it forces complete pure cross and no internal bad edge, s=t=3, so every bad degree is at least 5 and D>=15>13. At even M=6,b_bad=3 the same equality requires s,t=4,5 and D=17, but every degree is at least 6. At even M=5,b_bad=3, only st=12,q+z<=1,D=14+q+z survive. With q=z=0 all bad degrees >=5. With q=0,z=1 local equality forces all three degrees 5: if s=4,t=3, each needs all four sources, which then tie; if s=3,t=4, each needs the unique deficient source, which can serve at most one. With q=1,z=0 the isolated bad vertex w cannot attain its lower degree when s=3,t=4; when s=4,t=3 it has degree 5 and all four sources as neighbors, so the other two bad vertices (sum 10) can neither have unequal degrees (the smaller needs a lower source already adjacent to w) nor equal degree 5 (four pure neighbors all on one side, impossible). Zero or one bad vertex cannot exceed floor(n^2/4).

For odd b_bad=2 write s=M+j,t=M-1-j, q=epsilon, and D=2M+k+j(j+1)+epsilon+z. The path budget requires delta=j(j+1)+epsilon+z<=2. An unequal internal bad edge forces D<=2s+1, contradicting k+j(j-1)+z>0. Equal internal bad endpoints force j=0,-1; parity gives z=0,d=M+1 for k=1 and z=1,d=M+2 for k=2. In the first case mixed lower/higher pure neighbors cost at least M-1 beyond the local d-1 bound, but the available budget is only 1; both bad vertices must meet all M vertices of the larger side, giving ties. In the second case local equality requires M+1 pure neighbors on one side, impossible. With epsilon=0, D<=2s+2 gives j=0,1. For j=0 the only surviving degree sum is 2M+2, forcing both degrees M+1. Higher sinks must be complete to S and both bad vertices, so their neighbor sets agree and h<=M-1-z. If h>=2 the local excess at each is at least M-2, over budget; if h=1 both use every source and strict lower degree is impossible. For j=1, delta=2, all pure cross edges present; the degree pair is M+1,M+2 for k=1 or M+2,M+2 for k=2. Equality forces one higher neighbor each, and a bad vertex of degree M+2 must use a sink adjacent to both bad vertices. Their unique higher neighbor is shared. This is exactly the claimed star with one missing leaf cross edge for k=1, no deletion for k=2.

For even b_bad=2 write s=M-1+j,t=M-1-j and D=2M+j^2+epsilon+z, delta<=4. An unequal internal bad edge forces D<=2s+1, contradicting j^2-2j+2+z>0. Equal bad endpoints have delta=2 or 4 and |j|<=1. At delta=4 local equality requires M+1 pure neighbors on one side; at delta=2 any mixing costs M-1>2, so both join every vertex of a pure side of size M and pure cross degrees tie. Thus epsilon=0. The degree bound D<=2s+2 forces j=0,1,2. At j=0,z=0 both bad degrees M and no lower source exists. At j=1,z=0 their degrees M,M+1, no source can serve both (its degree would tie the lower), so h1+h2>=M+1 and each h>=3. The lower vertex has l>=2, the higher l>=3; lh>=a(l+h-a) with a=2,3 gives P>=5(M-2)>2M+2. At j=1,z=1 both degrees M+1; higher sinks must be complete to S and both bad vertices, so same h<=M-3. If h>=2 the local excess is already too large; if h=1 both bad vertices join all M sources, and the missing-edge sink endpoint (no bad neighbor) has degree M-1 but adjacent sources have degree M, contrary to purity. At j=2,z=0 both degrees M+2, local equality forces h=1 and all S as lower neighbors, with the same higher sink. This is precisely the unique canonical star.

The independent small labelled replay in §6 matches every A71 k=2 row and the M=3 odd k=1 row (n=7,e=13: min P=7, 840 labelled minimizers, min R=0, conditional minimum 7; distinct explicit star-with-deletion witnesses number binom(7,3)*3*2*4=840). The n=5,k=1 row also matches min P=6 and R minimum 1. The proof and all advertised minima are sound. A71's all-order low-excess theorem now has one nonauthor mathematical ACCEPT; A108's even k=1 theorem has two (A71 and A8). No new original-problem count; the only additional quantitative family here is the much smaller general-k rank-two cutoff.
